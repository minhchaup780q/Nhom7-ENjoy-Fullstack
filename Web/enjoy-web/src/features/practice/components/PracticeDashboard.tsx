import React, { useState, useEffect, useCallback } from 'react';
import { Button3D } from '../../../components/ui/Button3D';
import { Mascot } from '../../../components/ui/Mascot';
import { BASE_URL } from '../../../services/apiClient';
import { mistakeApi, type MistakeItem, type MistakeStats, type MistakeStatus } from '../../learning/services/mistakeApi';
import { chatbotApi } from '../../learning/services/chatbotApi';
import { MistakePracticePlayer } from './MistakePracticePlayer';

const isImageUrl = (val?: string | null): boolean => {
  if (!val) return false;
  const s = val.trim().toLowerCase();
  return (
    s.startsWith('http://') ||
    s.startsWith('https://') ||
    s.startsWith('/') ||
    s.startsWith('data:image') ||
    s.includes('.webp') ||
    s.includes('.png') ||
    s.includes('.jpg') ||
    s.includes('.jpeg') ||
    s.includes('.svg') ||
    s.includes('s3.') ||
    s.includes('amazonaws.com') ||
    s.includes('unsplash.com')
  );
};

const getAssetUrl = (url?: string | null) => {
  if (!url) return '';
  const trimmed = url.trim();
  if (trimmed.startsWith('http://') || trimmed.startsWith('https://') || trimmed.startsWith('data:')) {
    return trimmed;
  }
  return `${BASE_URL.replace(/\/$/, '')}/${trimmed.replace(/^\//, '')}`;
};

const RoadmapWordList: React.FC<{ items: MistakeItem[]; emptyMessage: string }> = ({
  items,
  emptyMessage,
}) => (
  <div className="space-y-2 max-h-[500px] overflow-y-auto pr-1">
    {items.length === 0 ? (
      <p className="text-xs text-slate-400 text-center py-8">{emptyMessage}</p>
    ) : (
      items.map((item) => (
        <div key={item.id} className="p-2 bg-slate-50 rounded-xl border border-slate-200">
          <div className="flex items-center gap-3">
            {item.imageUrl && (
              <div className="w-10 h-10 rounded-lg overflow-hidden border border-slate-200 bg-white shrink-0">
                <img
                  src={getAssetUrl(item.imageUrl)}
                  alt={item.contentText || item.keyword || 'Từ vựng'}
                  className="w-full h-full object-cover"
                />
              </div>
            )}
            <p className="text-xs font-bold text-slate-800 truncate">
              {item.contentText || item.keyword}
            </p>
          </div>
        </div>
      ))
    )}
  </div>
);

const PAGE_SIZE = 6;

export const PracticeDashboard: React.FC = () => {
  const [mistakes, setMistakes] = useState<MistakeItem[]>([]);
  const [stats, setStats] = useState<MistakeStats | null>(null);
  const [loading, setLoading] = useState(true);

  // Main View Tab: 'list' (Danh sách câu hỏi) | 'roadmap' (Lộ trình nhắc nhở 1-3-7 ngày)
  const [mainViewTab, setMainViewTab] = useState<'list' | 'roadmap'>('list');
  const [roadmapMistakes, setRoadmapMistakes] = useState<MistakeItem[]>([]);
  const [roadmapLoading, setRoadmapLoading] = useState(false);
  const [roadmapFetchedAt, setRoadmapFetchedAt] = useState(0);

  // Pagination states (0-indexed)
  const [currentPage, setCurrentPage] = useState(0);
  const [totalPages, setTotalPages] = useState(1);
  const [totalElements, setTotalElements] = useState(0);

  // Filters - Mặc định tự sort theo 'NEEDS_REVIEW' (Cần ôn tập)
  const [statusFilter, setStatusFilter] = useState<MistakeStatus>('NEEDS_REVIEW');
  const [roundFilter, setRoundFilter] = useState<number | 'ALL'>(2);

  // Active Practice Session
  const [practiceQueue, setPracticeQueue] = useState<MistakeItem[] | null>(null);

  // Selected Mistake for AI Explanation Modal
  const [aiModalItem, setAiModalItem] = useState<MistakeItem | null>(null);
  const [aiLoading, setAiLoading] = useState(false);
  const [aiExplanation, setAiExplanation] = useState<string>('');

  const fetchRoadmapData = useCallback(async () => {
    setRoadmapLoading(true);
    try {
      const res = await mistakeApi.getRoadmapMistakes();
      const data = (res as any)?.data !== undefined ? (res as any).data : res;
      setRoadmapMistakes(Array.isArray(data) ? data : []);
      setRoadmapFetchedAt(Date.now());
    } catch (err) {
      console.error('Lỗi khi tải lộ trình ôn tập:', err);
    } finally {
      setRoadmapLoading(false);
    }
  }, []);

  const handleOpenAiModal = async (item: MistakeItem) => {
    setAiModalItem(item);
    if (item.aiExplanationCache && item.aiExplanationCache.trim().length > 0) {
      setAiExplanation(item.aiExplanationCache);
      setAiLoading(false);
    } else {
      setAiLoading(true);
      setAiExplanation('');
      try {
        const explanation = await chatbotApi.explainMistake(item);
        setAiExplanation(explanation);
        mistakeApi.updateAiExplanation(item.id, explanation).catch(() => {});
      } catch (err) {
        console.error('Lỗi khi gọi AI phân tích:', err);
        setAiExplanation('Trợ lý AI đang bận một chút. Bé hãy xem lại từ vựng và đáp án đúng nhé!');
      } finally {
        setAiLoading(false);
      }
    }
  };

  // Tải dữ liệu theo trang hiện tại
  const fetchMistakesData = useCallback(
    async (
      pageToFetch: number = currentPage,
      statusToFetch: MistakeStatus = statusFilter,
      roundToFetch: number | 'ALL' = roundFilter
    ) => {
      setLoading(true);
      try {
        const [pageRes, statsRes] = await Promise.all([
          mistakeApi.getUserMistakesPaged({
            status: statusToFetch,
            roundType: roundToFetch === 'ALL' ? undefined : roundToFetch,
            page: pageToFetch,
            size: PAGE_SIZE,
          }),
          mistakeApi.getMistakeStats(),
        ]);

        if (pageRes) {
          setMistakes(pageRes.content || []);
          setCurrentPage(pageRes.pageNumber || 0);
          setTotalPages(Math.max(1, pageRes.totalPages || 1));
          setTotalElements(pageRes.totalElements || 0);
        }

        if (statsRes) {
          setStats(statsRes);
        }
      } catch (err) {
        console.error('Lỗi khi tải danh sách câu hỏi cần ôn:', err);
      } finally {
        setLoading(false);
      }
    },
    [currentPage, statusFilter, roundFilter]
  );

  useEffect(() => {
    fetchMistakesData(0, statusFilter, roundFilter);
  }, [statusFilter, roundFilter, fetchMistakesData]);

  useEffect(() => {
    if (mainViewTab === 'roadmap') {
      fetchRoadmapData();
    }
  }, [mainViewTab, fetchRoadmapData]);

  const handlePageChange = (newPage: number) => {
    if (newPage >= 0 && newPage < totalPages && newPage !== currentPage) {
      fetchMistakesData(newPage, statusFilter, roundFilter);
    }
  };

  const handleStatusChange = (newStatus: MistakeStatus) => {
    setStatusFilter(newStatus);
    setCurrentPage(0);
  };

  const handleRoundChange = (newRound: number | 'ALL') => {
    setRoundFilter(newRound);
    setCurrentPage(0);
  };

  const startPracticeAllNeedsReview = async () => {
    try {
      const res = await mistakeApi.getUserMistakesPaged({
        status: 'NEEDS_REVIEW',
        roundType: roundFilter === 'ALL' ? undefined : roundFilter,
        page: 0,
        size: 50,
      });
      const list = res.content || [];
      if (list.length > 0) {
        setPracticeQueue(list);
      } else {
        alert('Hiện tại không có câu hỏi nào cần ôn tập hôm nay!');
      }
    } catch (err) {
      console.error('Lỗi khi bắt đầu ôn tập hàng loạt:', err);
    }
  };

  const startPracticeSingleItem = (item: MistakeItem) => {
    setPracticeQueue([item]);
  };

  const needsReviewTotal = stats?.needsReviewCount ?? totalElements;
  const masteredTotal = stats?.masteredCount ?? 0;
  const grandTotal = stats?.totalMistakes ?? (needsReviewTotal + masteredTotal);

  return (
    <div className="flex-1 p-4 md:p-8 flex flex-col max-w-6xl mx-auto w-full select-none gap-6">
      {/* If Practice Player is active */}
      {practiceQueue && (
        <MistakePracticePlayer
          mistakes={practiceQueue}
          onClose={() => {
            setPracticeQueue(null);
            fetchMistakesData(currentPage, statusFilter, roundFilter);
            fetchRoadmapData();
          }}
          onFinished={() => {
            fetchMistakesData(currentPage, statusFilter, roundFilter);
            fetchRoadmapData();
          }}
        />
      )}

      {/* Header Banner - Clean Minimal Card */}
      <div className="bg-white border-2 border-slate-200 rounded-3xl p-6 md:p-7 shadow-2xs flex flex-col md:flex-row items-center justify-between gap-6">
        <div className="space-y-2 text-center md:text-left">
          <div className="inline-flex items-center gap-1.5 px-3 py-1 bg-slate-100 rounded-full text-xs font-display font-black text-slate-700 uppercase tracking-wider border border-slate-200">
            LỘ TRÌNH ÔN TẬP CÁ NHÂN HÓA
          </div>
          <h1 className="text-2xl md:text-3xl font-display font-black text-slate-800 tracking-tight">
            Trung Tâm Luyện Tập & Khắc Phục Lỗi Sai
          </h1>
          <p className="text-xs md:text-sm text-slate-500 font-medium max-w-xl leading-relaxed">
            Hệ thống tự động ghi nhận những câu hỏi bé từng làm sai để giúp bé ôn tập đúng trọng tâm và nâng cao điểm số.
          </p>
        </div>

        <div className="shrink-0 flex items-center justify-center">
          <Mascot
            expression={needsReviewTotal === 0 ? 'happy' : 'thinking'}
            speechBubbleText={
              needsReviewTotal === 0
                ? 'Tuyệt đỉnh! Bé đã hoàn thành tất cả các câu cần ôn hôm nay!'
                : `Bé có ${needsReviewTotal} câu cần ôn hôm nay nè!`
            }
            size={85}
          />
        </div>
      </div>

      {/* Overview Stat Cards */}
      <div className="grid grid-cols-2 md:grid-cols-3 gap-4">
        <div className="bg-white border border-slate-200 rounded-2xl p-4.5 shadow-2xs">
          <p className="text-xs font-bold text-slate-400 uppercase tracking-wider">Cần Ôn Hôm Nay</p>
          <p className="text-2xl md:text-3xl font-display font-black text-slate-800 mt-1">
            {needsReviewTotal}
          </p>
        </div>

        <div className="bg-white border border-slate-200 rounded-2xl p-4.5 shadow-2xs">
          <p className="text-xs font-bold text-slate-400 uppercase tracking-wider">Đã Thành Thạo</p>
          <p className="text-2xl md:text-3xl font-display font-black text-slate-800 mt-1">
            {masteredTotal}
          </p>
        </div>

        <div className="bg-white border border-slate-200 rounded-2xl p-4.5 shadow-2xs col-span-2 md:col-span-1">
          <p className="text-xs font-bold text-slate-400 uppercase tracking-wider">Tỷ Lệ Khắc Phục</p>
          <p className="text-2xl md:text-3xl font-display font-black text-sky-600 mt-1">
            {grandTotal > 0 ? `${Math.round((masteredTotal / grandTotal) * 100)}%` : '100%'}
          </p>
        </div>
      </div>

      {/* Top View Selector: Segmented Pill Controls */}
      <div className="bg-slate-100/80 p-1.5 rounded-2xl inline-flex self-start border border-slate-200 gap-1.5 flex-wrap">
        <button
          onClick={() => {
            handleStatusChange('NEEDS_REVIEW');
            setMainViewTab('list');
          }}
          className={`px-5 py-2.5 rounded-xl font-display text-xs font-black transition-all flex items-center gap-2 cursor-pointer border ${
            mainViewTab === 'list'
              ? 'bg-white text-slate-900 border-slate-300 shadow-xs'
              : 'bg-transparent text-slate-600 border-transparent hover:bg-white/60'
          }`}
        >
          <span>CẦN ÔN HÔM NAY</span>
          {needsReviewTotal > 0 && (
            <span className="px-2 py-0.5 rounded-full text-[10px] font-mono font-bold bg-amber-50 text-amber-700 border border-amber-200">
              {needsReviewTotal}
            </span>
          )}
        </button>

        <button
          onClick={() => setMainViewTab('roadmap')}
          className={`px-5 py-2.5 rounded-xl font-display text-xs font-black transition-all flex items-center gap-2 cursor-pointer border ${
            mainViewTab === 'roadmap'
              ? 'bg-white text-slate-900 border-slate-300 shadow-xs'
              : 'bg-transparent text-slate-600 border-transparent hover:bg-white/60'
          }`}
        >
          <span>LỘ TRÌNH ÔN TẬP (1 - 3 - 7 NGÀY)</span>
        </button>
      </div>

      {/* ========================================================================= */}
      {/* VIEW 1: DANH SÁCH BÀI TẬP (GRID + FILTERS + PAGINATION)                   */}
      {/* ========================================================================= */}
      {mainViewTab === 'list' && (
        <div className="space-y-5">
          {/* Action & Filter Bar */}
          <div className="bg-white border border-slate-200 rounded-2xl p-4 flex flex-col sm:flex-row items-center justify-between gap-4 shadow-2xs">
            {/* Skill Filter & Practice All Button */}
            <div className="flex items-center gap-2.5 w-full sm:w-auto justify-end">
              <div className="flex items-center gap-1.5 bg-slate-50 border border-slate-200 rounded-xl px-3 py-1.5">
                <span className="text-[11px] font-bold text-slate-400 uppercase">Kỹ năng:</span>
                <select
                  value={roundFilter}
                  onChange={(e) =>
                    handleRoundChange(e.target.value === 'ALL' ? 'ALL' : Number(e.target.value))
                  }
                  className="bg-transparent text-xs font-bold text-slate-700 outline-none cursor-pointer"
                >
                  <option value="2">Vòng 2: Nối từ vựng</option>
                  <option value="3">Vòng 3: Luyện nói</option>
                  <option value="4">Vòng 4: Sắp xếp chữ cái</option>
                  <option value="5">Vòng 5: Kéo thả toạ độ</option>
                  <option value="6">Vòng 6: Ngữ pháp trắc nghiệm</option>
                  <option value="7">Vòng 7: Điền từ vào chỗ trống</option>
                  <option value="8">Vòng 8: Sắp xếp câu</option>
                  <option value="9">Vòng 9: Luyện nói câu</option>
                  <option value="10">Vòng 10: Hội thoại</option>
                </select>
              </div>

              <Button3D
                variant="blue"
                size="sm"
                disabled={totalElements === 0}
                onClick={startPracticeAllNeedsReview}
                className="text-[11px]"
              >
                ÔN TẬP TẤT CẢ ({totalElements})
              </Button3D>
            </div>
          </div>

          {/* Mistake Cards List */}
          {loading ? (
            <div className="p-16 text-center text-sm font-bold text-slate-400 flex items-center justify-center gap-2">
              Đang tải dữ liệu luyện tập...
            </div>
          ) : mistakes.length === 0 ? (
            <div className="bg-white border border-slate-200 rounded-2xl p-12 text-center space-y-3 shadow-2xs">
              <h3 className="text-base font-display font-black text-slate-800 uppercase">
                Không có câu hỏi nào cần ôn tập hôm nay
              </h3>
              <p className="text-xs font-medium text-slate-500 max-w-md mx-auto">
                {statusFilter === 'NEEDS_REVIEW'
                  ? 'Bé đã hoàn thành các câu đến hạn hôm nay! Các câu đang chờ sẽ được nhắc theo lịch ở tab Lộ trình ôn tập.'
                  : 'Bé chưa có câu hỏi nào đạt trạng thái Đã thành thạo trong danh mục này.'}
              </p>
            </div>
          ) : (
            <div className="space-y-6">
              <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                {mistakes.map((item) => {
                  return (
                    <div
                      key={item.id}
                      className="bg-white border border-slate-200 rounded-2xl p-4.5 shadow-2xs flex flex-col justify-between gap-3.5 hover:border-slate-400 transition-all"
                    >
                      <div className="space-y-3">
                        {/* Middle: Image & Details */}
                        <div className="flex items-center gap-3 pt-0.5">
                          <div className="flex items-center gap-3 min-w-0">
                            {item.imageUrl && (
                              <div className="w-12 h-12 rounded-xl overflow-hidden border border-slate-200 bg-slate-50 shrink-0 p-0.5 flex items-center justify-center">
                                <img
                                  src={getAssetUrl(item.imageUrl)}
                                  alt="thumbnail"
                                  className="w-full h-full object-contain"
                                  onError={(e) => {
                                    (e.target as HTMLImageElement).src =
                                      'https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=400';
                                  }}
                                />
                              </div>
                            )}
                            <div className="min-w-0">
                              <h4 className="text-base font-display font-black text-slate-800 truncate">
                                {item.contentText || item.keyword}
                              </h4>
                              {item.translation && (
                                <p className="text-xs font-semibold text-slate-500 truncate mt-0.5">
                                  ({item.translation})
                                </p>
                              )}
                            </div>
                          </div>

                        </div>

                      </div>

                      {/* Card Action Buttons */}
                      <div className="flex items-center gap-2 pt-1">
                        <Button3D
                          variant="blue"
                          size="sm"
                          fullWidth
                          onClick={() => startPracticeSingleItem(item)}
                          className="text-[11px]"
                        >
                          Luyện tập câu này
                        </Button3D>

                        <button
                          onClick={() => handleOpenAiModal(item)}
                          className="px-3 py-2 bg-slate-100 hover:bg-slate-200 text-slate-700 rounded-xl border border-slate-200 font-bold text-xs transition-colors cursor-pointer"
                        >
                          Hỏi AI
                        </button>
                      </div>
                    </div>
                  );
                })}
              </div>

              {/* ==================== PHÂN TRANG (PAGINATION BAR) ==================== */}
              {totalPages > 1 && (
                <div className="bg-white border border-slate-200 rounded-2xl p-3.5 flex flex-col sm:flex-row items-center justify-between gap-4 shadow-2xs">
                  <div className="text-xs font-semibold text-slate-500">
                    Trang <strong className="text-slate-800">{currentPage + 1}</strong> /{' '}
                    <strong className="text-slate-800">{totalPages}</strong> ({totalElements} câu hỏi)
                  </div>

                  <div className="flex items-center gap-2">
                    <button
                      onClick={() => handlePageChange(currentPage - 1)}
                      disabled={currentPage === 0 || loading}
                      className="px-3.5 py-1.5 rounded-xl border border-slate-200 bg-white hover:bg-slate-50 disabled:opacity-40 disabled:pointer-events-none font-display font-black text-xs text-slate-700 transition-all cursor-pointer"
                    >
                      Trước
                    </button>

                    {/* Numbered Page Buttons */}
                    <div className="flex items-center gap-1">
                      {Array.from({ length: totalPages }, (_, i) => i).map((pageIdx) => {
                        if (
                          totalPages > 6 &&
                          pageIdx !== 0 &&
                          pageIdx !== totalPages - 1 &&
                          Math.abs(pageIdx - currentPage) > 1
                        ) {
                          if (pageIdx === 1 || pageIdx === totalPages - 2) {
                            return (
                              <span key={pageIdx} className="px-1 text-xs text-slate-400">
                                ...
                              </span>
                            );
                          }
                          return null;
                        }

                        const isCurrent = pageIdx === currentPage;
                        return (
                          <button
                            key={pageIdx}
                            onClick={() => handlePageChange(pageIdx)}
                            disabled={loading}
                            className={`w-7 h-7 rounded-lg font-display font-black text-xs transition-all cursor-pointer border ${
                              isCurrent
                                ? 'bg-slate-900 text-white border-slate-900 shadow-xs'
                                : 'bg-white border-slate-200 text-slate-700 hover:bg-slate-100'
                            }`}
                          >
                            {pageIdx + 1}
                          </button>
                        );
                      })}
                    </div>

                    <button
                      onClick={() => handlePageChange(currentPage + 1)}
                      disabled={currentPage >= totalPages - 1 || loading}
                      className="px-3.5 py-1.5 rounded-xl border border-slate-200 bg-white hover:bg-slate-50 disabled:opacity-40 disabled:pointer-events-none font-display font-black text-xs text-slate-700 transition-all cursor-pointer"
                    >
                      Sau
                    </button>
                  </div>
                </div>
              )}
            </div>
          )}
        </div>
      )}

      {/* ========================================================================= */}
      {/* VIEW 2: LỘ TRÌNH ÔN TẬP (1 - 3 - 7 NGÀY) SPACED REPETITION (CHỈ ĐỂ XEM)    */}
      {/* ========================================================================= */}
      {mainViewTab === 'roadmap' &&
        (() => {
          const now = roadmapFetchedAt;
          const isMastered = (item: MistakeItem) => item.status === 'MASTERED';
          const isDue = (item: MistakeItem) =>
            !item.nextReviewAt || Date.parse(item.nextReviewAt) <= now;
          const dueTodayItems = roadmapMistakes.filter((m) => {
            return !isMastered(m) && isDue(m);
          });

          const waiting1DayItems = roadmapMistakes.filter((m) => {
            return !isMastered(m) && !isDue(m) && m.correctStreakDays === 1;
          });

          const waiting3DaysItems = roadmapMistakes.filter((m) => {
            return !isMastered(m) && !isDue(m) && m.correctStreakDays === 2;
          });

          const waiting7DaysItems = roadmapMistakes.filter((m) => {
            return !isMastered(m) && !isDue(m) && m.correctStreakDays === 3;
          });

          const masteredItems = roadmapMistakes.filter((m) => {
            return isMastered(m);
          });

          return (
            <div className="space-y-6 animate-fadeIn">
              {roadmapLoading ? (
                <div className="p-16 text-center text-sm font-bold text-slate-400 flex items-center justify-center gap-2">
                  Đang tải lộ trình ôn tập...
                </div>
              ) : (
                <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-4 items-start">
                  {/* 1. HÔM NAY CẦN ÔN */}
                  <div className="bg-white border border-slate-200 rounded-2xl p-4 shadow-2xs flex flex-col space-y-3">
                    <div className="flex items-center justify-between border-b border-slate-100 pb-2">
                      <div>
                        <h4 className="text-xs font-display font-black text-slate-800 uppercase">
                          1. Cần ôn hôm nay
                        </h4>
                      </div>
                      <span className="px-2 py-0.5 bg-rose-50 text-rose-700 border border-rose-200 rounded-full text-xs font-bold font-mono">
                        {dueTodayItems.length}
                      </span>
                    </div>

                    <RoadmapWordList
                      items={dueTodayItems}
                      emptyMessage="Không có câu nào ở mốc này"
                    />
                  </div>

                  {/* 2. NHẮC SAU 1 NGÀY */}
                  <div className="bg-white border border-slate-200 rounded-2xl p-4 shadow-2xs flex flex-col space-y-3">
                    <div className="flex items-center justify-between border-b border-slate-100 pb-2">
                      <div>
                        <h4 className="text-xs font-display font-black text-slate-800 uppercase">
                          2. Nhắc sau 1 ngày
                        </h4>
                      </div>
                      <span className="px-2 py-0.5 bg-blue-50 text-blue-700 border border-blue-200 rounded-full text-xs font-bold font-mono">
                        {waiting1DayItems.length}
                      </span>
                    </div>

                    <RoadmapWordList
                      items={waiting1DayItems}
                      emptyMessage="Chưa có câu nào ở mốc này"
                    />
                  </div>

                  {/* 3. NHẮC SAU 3 NGÀY */}
                  <div className="bg-white border border-slate-200 rounded-2xl p-4 shadow-2xs flex flex-col space-y-3">
                    <div className="flex items-center justify-between border-b border-slate-100 pb-2">
                      <div>
                        <h4 className="text-xs font-display font-black text-slate-800 uppercase">
                          3. Nhắc sau 3 ngày
                        </h4>
                      </div>
                      <span className="px-2 py-0.5 bg-indigo-50 text-indigo-700 border border-indigo-200 rounded-full text-xs font-bold font-mono">
                        {waiting3DaysItems.length}
                      </span>
                    </div>

                    <RoadmapWordList
                      items={waiting3DaysItems}
                      emptyMessage="Chưa có câu nào ở mốc này"
                    />
                  </div>

                  {/* 4. NHẮC SAU 7 NGÀY */}
                  <div className="bg-white border border-slate-200 rounded-2xl p-4 shadow-2xs flex flex-col space-y-3">
                    <div className="flex items-center justify-between border-b border-slate-100 pb-2">
                      <div>
                        <h4 className="text-xs font-display font-black text-slate-800 uppercase">
                          4. Nhắc sau 7 ngày
                        </h4>
                      </div>
                      <span className="px-2 py-0.5 bg-violet-50 text-violet-700 border border-violet-200 rounded-full text-xs font-bold font-mono">
                        {waiting7DaysItems.length}
                      </span>
                    </div>

                    <RoadmapWordList
                      items={waiting7DaysItems}
                      emptyMessage="Chưa có câu nào ở mốc này"
                    />
                  </div>

                  {/* 5. ĐÃ THÀNH THẠO */}
                  <div className="bg-white border border-slate-200 rounded-2xl p-4 shadow-2xs flex flex-col space-y-3">
                    <div className="flex items-center justify-between border-b border-slate-100 pb-2">
                      <div>
                        <h4 className="text-xs font-display font-black text-slate-800 uppercase">
                          5. Đã thành thạo
                        </h4>
                      </div>
                      <span className="px-2 py-0.5 bg-emerald-50 text-emerald-700 border border-emerald-200 rounded-full text-xs font-bold font-mono">
                        {masteredItems.length}
                      </span>
                    </div>

                    <RoadmapWordList
                      items={masteredItems}
                      emptyMessage="Chưa có câu nào đạt thành thạo"
                    />
                  </div>
                </div>
              )}
            </div>
          );
        })()}

      {/* AI Explanation Modal */}
      {aiModalItem && (
        <div className="fixed inset-0 z-50 bg-slate-900/60 backdrop-blur-xs flex items-center justify-center p-4 animate-in fade-in">
          <div className="bg-white border-2 border-slate-200 rounded-3xl p-6 max-w-lg w-full space-y-4 animate-in zoom-in-95 shadow-2xl">
            <div className="flex items-center justify-between border-b border-slate-200 pb-3">
              <h3 className="text-base font-display font-black text-slate-800 uppercase">
                AI Phân Tích Lỗi Sai
              </h3>
              <button
                onClick={() => setAiModalItem(null)}
                className="p-1 hover:bg-slate-100 rounded-lg text-slate-400 hover:text-slate-700 cursor-pointer text-xs font-bold"
              >
                Đóng
              </button>
            </div>

            <div className="space-y-3">
              <div className="bg-slate-50 p-3.5 rounded-2xl border border-slate-200 text-xs space-y-2">
                <div className="flex items-center gap-3">
                  {aiModalItem.imageUrl && (
                    <div className="w-14 h-14 rounded-xl border border-slate-200 overflow-hidden shrink-0 bg-white p-1">
                      <img
                        src={getAssetUrl(aiModalItem.imageUrl)}
                        alt="Question"
                        className="w-full h-full object-contain"
                        onError={(e) => {
                          (e.target as HTMLImageElement).src =
                            'https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=400';
                        }}
                      />
                    </div>
                  )}
                  <div className="flex-1 space-y-0.5">
                    <p className="font-bold text-slate-800">
                      Từ / Câu chuẩn:{' '}
                      <strong className="text-sky-600">
                        {aiModalItem.contentText || aiModalItem.keyword}
                      </strong>
                    </p>
                    {aiModalItem.translation && (
                      <p className="text-slate-500 text-[11px]">Nghĩa: {aiModalItem.translation}</p>
                    )}
                  </div>
                </div>

                <div className="flex items-center gap-2 text-rose-600 font-semibold pt-2 border-t border-slate-200">
                  <span className="shrink-0 text-slate-500 font-medium">Lần trước bé chọn/đọc:</span>
                  {isImageUrl(aiModalItem.wrongAnswerSubmitted) ? (
                    <div className="w-8 h-8 rounded-lg border border-rose-200 overflow-hidden shrink-0 bg-white p-0.5 inline-flex items-center justify-center">
                      <img
                        src={getAssetUrl(aiModalItem.wrongAnswerSubmitted)}
                        alt="Đã chọn sai"
                        className="w-full h-full object-cover rounded-md"
                        onError={(e) => {
                          (e.target as HTMLImageElement).src =
                            'https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=400';
                        }}
                      />
                    </div>
                  ) : (
                    <strong className="line-through bg-rose-50 px-2 py-0.5 rounded border border-rose-200">
                      {aiModalItem.wrongAnswerSubmitted || 'Chưa đúng'}
                    </strong>
                  )}
                </div>
              </div>

              <div className="bg-slate-50 border border-slate-200 rounded-2xl p-4 text-xs font-medium text-slate-700 leading-relaxed min-h-[90px] flex items-center">
                {aiLoading ? (
                  <div className="w-full flex flex-col items-center justify-center gap-2 py-3 text-slate-600">
                    <p className="text-xs font-bold text-slate-700">
                      Trợ lý AI đang phân tích bài học cho bé...
                    </p>
                  </div>
                ) : (
                  <div className="space-y-1.5 w-full">
                    <p className="font-bold text-slate-800 uppercase text-[11px]">
                      Lời khuyên từ Trợ lý AI:
                    </p>
                    <p className="text-slate-700 leading-relaxed whitespace-pre-line text-xs">
                      {aiExplanation || 'Bé hãy chú ý từ vựng và luyện tập lại thật kỹ nhé!'}
                    </p>
                  </div>
                )}
              </div>
            </div>

            <Button3D variant="blue" fullWidth size="md" onClick={() => setAiModalItem(null)}>
              ĐÃ HIỂU RỒI!
            </Button3D>
          </div>
        </div>
      )}
    </div>
  );
};
