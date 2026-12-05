import React, { useEffect, useState } from 'react';
import { CheckBadgeIcon, ArrowTrendingDownIcon, BookOpenIcon, ArrowPathIcon, ClipboardDocumentListIcon, CheckIcon, PlayIcon, Squares2X2Icon, MusicalNoteIcon, SparklesIcon } from '@heroicons/react/24/solid';
import { useNavigate, useSearchParams } from 'react-router-dom';
import { useAuthStore } from '../../auth/store/useAuthStore';
import { vocabStatsApi } from '../../exam/services/vocabStatsApi';
import type { VocabStatsResponse, TopicStat } from '../../exam/types';
import { VocabPracticeModal } from '../../stats/components/VocabPracticeModal';
import { analyzeChartDropOver15 } from '../utils/chartDropHelper';

// ──────────────────────────────────────────────
// Cấu trúc ngữ pháp mẫu
// ──────────────────────────────────────────────
const GRAMMAR_DATA = [
  { name: 'Have got', status: 'Mastered' as const },
  { name: 'To be', status: 'Mastered' as const },
  { name: 'There is / There are', status: 'Developing' as const },
  { name: 'Present simple', status: 'Weak' as const },
  { name: 'Can / Can\'t', status: 'Developing' as const },
];

export const PracticePage: React.FC = () => {
  const { user } = useAuthStore();
  const navigate = useNavigate();
  const [searchParams] = useSearchParams();
  const simulateDrop = searchParams.get('simulateDrop') === 'true';

  const [vocabStats, setVocabStats] = useState<VocabStatsResponse | null>(null);
  const [loading, setLoading] = useState(true);
  const [statsError, setStatsError] = useState(false);
  const [selectedPracticeTopic, setSelectedPracticeTopic] = useState<string | null>(null);

  const fetchStats = (retryCount = 0) => {
    if (!user?.id) {
      setLoading(false);
      return;
    }
    setLoading(true);
    setStatsError(false);
    vocabStatsApi
      .getVocabStats(Number(user.id))
      .then((data) => {
        setVocabStats(data);
        setLoading(false);
      })
      .catch(() => {
        // Khi learning-service vừa khởi động lại, Eureka/Gateway có thể mất vài giây để đồng bộ
        if (retryCount < 3) {
          setTimeout(() => fetchStats(retryCount + 1), 3000);
          return;
        }
        setStatsError(true);
        setVocabStats({ noExamHistory: true, topics: [] });
        setLoading(false);
      });
  };

  useEffect(() => {
    fetchStats();
  }, [user?.id]);

  const chartDropInfo = analyzeChartDropOver15(vocabStats?.examHistories, simulateDrop);
  const totalWeak = vocabStats?.topics.reduce((s, t) => s + t.weakCount, 0) ?? 0;
  const totalCorrect = vocabStats?.topics.reduce((s, t) => s + t.correctCount, 0) ?? 0;
  const grammarWeak = GRAMMAR_DATA.filter((g) => g.status !== 'Mastered').length;
  const grammarCorrect = GRAMMAR_DATA.filter((g) => g.status === 'Mastered').length;

  return (
    <div className="w-full flex-1 max-w-[1360px] mx-auto p-4 sm:p-8 flex flex-col gap-7 select-none">
      {/* KHU VỰC LUYỆN TẬP CHUYÊN SÂU TOPIC & GRAMMAR (CHỈ TÍNH TOÁN & HIỂN THỊ KHI BIỂU ĐỒ GIẢM TRÊN 15%) */}
      {chartDropInfo.hasDroppedOver15 && (
        <div className="flex flex-col gap-7 animate-fadeIn">
          {/* 1. KNOWLEDGE MASTERY BANNER & LEGEND */}
          <div className="bg-white rounded-2xl border border-slate-200/90 p-5 shadow-xs flex flex-col sm:flex-row items-start sm:items-center justify-between gap-4">
            <div className="flex flex-col">
              <div className="flex items-center gap-2">
                <CheckBadgeIcon className="w-[22px] h-[22px] text-sky-600" />
                <h2 className="font-display font-bold text-lg text-slate-900">
                  Knowledge mastery
                </h2>
              </div>
              <p className="text-xs text-slate-500 mt-0.5">
                So sánh bài kiểm tra đầu vào và bài thi thử gần nhất của bạn.
              </p>
            </div>

            {/* Status Legend */}
            <div className="flex flex-wrap items-center gap-5 text-xs text-slate-600 bg-slate-50 px-4 py-2.5 rounded-xl border border-slate-200/80">
              <div className="flex items-center gap-2">
                <span className="w-2.5 h-2.5 rounded-full bg-emerald-500 ring-2 ring-emerald-200" />
                <span>
                  <strong className="font-semibold text-slate-800">Mastered:</strong> từ 75 điểm
                </span>
              </div>
              <div className="flex items-center gap-2">
                <span className="w-2.5 h-2.5 rounded-full bg-amber-500 ring-2 ring-amber-200" />
                <span>
                  <strong className="font-semibold text-slate-800">Developing:</strong> cần cố thêm
                </span>
              </div>
              <div className="flex items-center gap-2">
                <span className="w-2.5 h-2.5 rounded-full bg-rose-500 ring-2 ring-rose-200" />
                <span>
                  <strong className="font-semibold text-slate-800">Weak:</strong> cần cải thiện gấp
                </span>
              </div>
            </div>
          </div>

          {/* Cảnh báo suy giảm năng lực > 15% */}
          <div className="bg-gradient-to-r from-rose-50 to-amber-50 border border-rose-200 rounded-2xl p-5 shadow-xs flex flex-col sm:flex-row items-start sm:items-center justify-between gap-4">
            <div className="flex items-center gap-3.5">
              <div className="w-11 h-11 rounded-xl bg-rose-100 text-rose-600 flex items-center justify-center shrink-0">
                <ArrowTrendingDownIcon className="w-[24px] h-[24px]" />
              </div>
              <div>
                <div className="flex items-center gap-2">
                  <span className="px-2.5 py-0.5 rounded-full bg-rose-100 text-rose-700 font-bold text-[11px] uppercase tracking-wider">
                    Biểu đồ giảm {Math.abs(chartDropInfo.maxDropPercent)}%
                  </span>
                  <span className="text-xs text-rose-800 font-semibold">
                    Đã kích hoạt Luyện tập chuyên sâu Topic & Grammar
                  </span>
                </div>
                <p className="text-xs text-slate-600 mt-1">
                  {chartDropInfo.detailMessage} Hệ thống đã mở khu vực đi sâu vào từng từ vựng và cấu trúc ngữ pháp để giúp bạn cải thiện triệt để điểm yếu!
                </p>
              </div>
            </div>
          </div>

          {/* 2. TWO-COLUMN INTERACTIVE TABLE / CARD LAYOUT */}
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-7 items-start">
            {/* COLUMN 1: TOPIC (TỪ VỰNG THEO CHỦ ĐỀ) */}
            <div className="lg:col-span-7 bg-white rounded-2xl border border-slate-200/90 shadow-xs flex flex-col overflow-hidden">
          {/* Card Header */}
          <div className="p-5 border-b border-slate-100 flex items-center justify-between">
            <div className="flex items-center gap-2.5">
              <BookOpenIcon className="w-[20px] h-[20px] text-sky-600" />
              <h3 className="font-display font-bold text-slate-900 text-base">
                Topic ({vocabStats?.topics.length || 0} nội dung)
              </h3>
            </div>
            <span className="text-xs font-semibold text-sky-600 bg-sky-50 px-2.5 py-1 rounded-full border border-sky-100">
              Từ vựng theo chủ đề
            </span>
          </div>

          {/* Table Container */}
          {loading ? (
            <div className="flex flex-col items-center justify-center py-16 gap-3 text-slate-400 text-xs">
              <ArrowPathIcon className="w-[28px] h-[28px] animate-spin text-sky-600" />
              <span>Đang tải dữ liệu tiến trình từ vựng...</span>
            </div>
          ) : vocabStats?.noExamHistory ? (
            <div className="flex flex-col items-center justify-center py-16 gap-3 px-6 text-center">
              <div className="w-12 h-12 rounded-2xl bg-sky-50 text-sky-600 flex items-center justify-center">
                <ClipboardDocumentListIcon className="w-[28px] h-[28px]" />
              </div>
              <p className="text-sm font-semibold text-slate-700">
                Chưa có dữ liệu bài thi
              </p>
              <p className="text-xs text-slate-500 max-w-sm">
                Hãy làm bài kiểm tra hoặc bài thi thử để theo dõi độ thành thạo từ vựng theo chủ đề!
              </p>
            </div>
          ) : (
            <div className="overflow-x-auto">
              <table className="w-full text-left border-collapse">
                <thead>
                  <tr className="bg-slate-50/80 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                    <th className="py-3 px-5">Tên</th>
                    <th className="py-3 px-3 text-center">Cần cải thiện</th>
                    <th className="py-3 px-3 text-center">Đã cải thiện</th>
                    <th className="py-3 px-3 text-center">Status</th>
                    <th className="py-3 px-5 text-right">Action</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-slate-100 text-sm">
                  {vocabStats?.topics.map((topic: TopicStat) => (
                    <tr
                      key={topic.topicName}
                      className="hover:bg-slate-50/60 transition-colors"
                    >
                      <td className="py-3.5 px-5 font-semibold text-slate-800">
                        {topic.topicName}
                      </td>
                      <td className="py-3.5 px-3 text-center font-bold text-rose-600">
                        {topic.weakCount > 0 ? topic.weakCount : '0'}
                      </td>
                      <td
                        className={`py-3.5 px-3 text-center font-medium ${
                          topic.correctCount > 0
                            ? 'text-emerald-600 font-bold'
                            : 'text-slate-400'
                        }`}
                      >
                        {topic.correctCount}
                      </td>
                      <td className="py-3.5 px-3 text-center">
                        {topic.status === 'Mastered' ? (
                          <span className="inline-flex items-center px-2 py-0.5 rounded-full text-[11px] font-semibold bg-emerald-50 text-emerald-700 border border-emerald-200">
                            Mastered
                          </span>
                        ) : topic.status === 'Developing' ? (
                          <span className="inline-flex items-center px-2 py-0.5 rounded-full text-[11px] font-semibold bg-amber-50 text-amber-700 border border-amber-200">
                            Developing
                          </span>
                        ) : (
                          <span className="inline-flex items-center px-2 py-0.5 rounded-full text-[11px] font-semibold bg-rose-50 text-rose-600 border border-rose-200">
                            Weak
                          </span>
                        )}
                      </td>
                      <td className="py-3.5 px-5 text-right">
                        {topic.status !== 'Mastered' ? (
                          <button
                            id={`practice-btn-${topic.topicName.replace(/\s+/g, '-').toLowerCase()}`}
                            onClick={() => setSelectedPracticeTopic(topic.topicName)}
                            className="px-3 py-1.5 text-xs font-semibold rounded-lg bg-sky-600 text-white hover:bg-sky-700 transition shadow-xs active:scale-95 cursor-pointer"
                          >
                            Luyện tập
                          </button>
                        ) : (
                          <span className="inline-flex items-center justify-center w-7 h-7 rounded-full bg-emerald-100 text-emerald-700">
                            <CheckIcon className="w-[16px] h-[16px]" />
                          </span>
                        )}
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}

          {/* Bottom Bar */}
          <div className="p-4 bg-slate-50 border-t border-slate-200 flex flex-col sm:flex-row items-center justify-between gap-3 mt-auto">
            <div className="flex items-center gap-3 text-xs text-slate-600 font-medium">
              <span className="flex items-center gap-1.5 text-rose-600 font-semibold">
                <span className="w-2 h-2 rounded-full bg-rose-500" />
                Cần cải thiện: {totalWeak} từ
              </span>
              <span className="text-slate-300">•</span>
              <span className="flex items-center gap-1.5 text-slate-500">
                <span className="w-2 h-2 rounded-full bg-slate-300" />
                Đã cải thiện: {totalCorrect} từ
              </span>
            </div>

            {totalWeak > 0 ? (
              <button
                id="practice-all-topics-btn"
                onClick={() => setSelectedPracticeTopic('Tất cả các chủ đề')}
                className="w-full sm:w-auto px-4 py-2 rounded-xl bg-sky-600 hover:bg-sky-700 text-white text-xs font-bold transition shadow-xs flex items-center justify-center gap-1.5 active:scale-95 cursor-pointer"
              >
                <PlayIcon className="w-[16px] h-[16px]" />
                <span>Luyện tập tất cả</span>
              </button>
            ) : (
              <button
                disabled
                className="w-full sm:w-auto px-4 py-2 rounded-xl bg-slate-200 text-slate-400 text-xs font-bold cursor-not-allowed flex items-center justify-center gap-1.5"
              >
                <PlayIcon className="w-[16px] h-[16px]" />
                <span>Luyện tập tất cả</span>
              </button>
            )}
          </div>
        </div>

        {/* COLUMN 2: GRAMMAR (CẤU TRÚC NGỮ PHÁP) */}
        <div className="lg:col-span-5 bg-white rounded-2xl border border-slate-200/90 shadow-xs flex flex-col overflow-hidden">
          {/* Card Header */}
          <div className="p-5 border-b border-slate-100 flex items-center justify-between">
            <div className="flex items-center gap-2.5">
              <Squares2X2Icon className="w-[20px] h-[20px] text-sky-600" />
              <h3 className="font-display font-bold text-slate-900 text-base">
                Grammar ({GRAMMAR_DATA.length} nội dung)
              </h3>
            </div>
            <span className="text-xs font-semibold text-sky-700 bg-sky-50 px-2.5 py-1 rounded-full border border-sky-100">
              Cấu trúc ngữ pháp
            </span>
          </div>

          {/* Table Container */}
          <div className="overflow-x-auto">
            <table className="w-full text-left border-collapse">
              <thead>
                <tr className="bg-slate-50/80 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                  <th className="py-3 px-5">Tên</th>
                  <th className="py-3 px-4 text-center">Status</th>
                  <th className="py-3 px-5 text-right">Action</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-100 text-sm">
                {GRAMMAR_DATA.map((g) => (
                  <tr
                    key={g.name}
                    className="hover:bg-slate-50/60 transition-colors"
                  >
                    <td className="py-3.5 px-5 font-semibold text-slate-800">
                      {g.name}
                    </td>
                    <td className="py-3.5 px-4 text-center">
                      {g.status === 'Mastered' ? (
                        <span className="inline-flex items-center px-2 py-0.5 rounded-full text-[11px] font-semibold bg-emerald-50 text-emerald-700 border border-emerald-200">
                          Mastered
                        </span>
                      ) : g.status === 'Developing' ? (
                        <span className="inline-flex items-center px-2 py-0.5 rounded-full text-[11px] font-semibold bg-amber-50 text-amber-700 border border-amber-200">
                          Developing
                        </span>
                      ) : (
                        <span className="inline-flex items-center px-2 py-0.5 rounded-full text-[11px] font-semibold bg-rose-50 text-rose-600 border border-rose-200">
                          Weak
                        </span>
                      )}
                    </td>
                    <td className="py-3.5 px-5 text-right">
                      {g.status !== 'Mastered' ? (
                        <button
                          onClick={() => setSelectedPracticeTopic(`Ngữ pháp: ${g.name}`)}
                          className="px-3 py-1.5 text-xs font-semibold rounded-lg bg-sky-600 text-white hover:bg-sky-700 transition shadow-xs active:scale-95 cursor-pointer"
                        >
                          Luyện tập
                        </button>
                      ) : (
                        <span className="inline-flex items-center justify-center w-7 h-7 rounded-full bg-emerald-100 text-emerald-700">
                          <CheckIcon className="w-[16px] h-[16px]" />
                        </span>
                      )}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>

          {/* Bottom Bar */}
          <div className="p-4 bg-slate-50 border-t border-slate-200 flex flex-col sm:flex-row items-center justify-between gap-3 mt-auto">
            <div className="flex items-center gap-3 text-xs text-slate-600 font-medium">
              <span className="flex items-center gap-1.5 text-rose-600 font-semibold">
                <span className="w-2 h-2 rounded-full bg-rose-500" />
                Cần cải thiện: {grammarWeak} cấu trúc
              </span>
              <span className="text-slate-300">•</span>
              <span className="flex items-center gap-1.5 text-emerald-600 font-semibold">
                <span className="w-2 h-2 rounded-full bg-emerald-500" />
                Đã thành thạo: {grammarCorrect} cấu trúc
              </span>
            </div>

            <button
              onClick={() => setSelectedPracticeTopic('Tất cả các cấu trúc ngữ pháp')}
              className="w-full sm:w-auto px-4 py-2 rounded-xl bg-sky-600 hover:bg-sky-700 text-white text-xs font-bold transition shadow-xs flex items-center justify-center gap-1.5 active:scale-95 cursor-pointer"
            >
              <PlayIcon className="w-[16px] h-[16px]" />
              <span>Luyện tập tất cả</span>
            </button>
          </div>
        </div>
      </div>
    </div>
  )}

      {/* 3. BOTTOM BANNER - AI PERSONALIZATION (CHỈ HIỆN KHI CÓ LỖI SAI TỪ BÀI THI) */}
      {vocabStats?.topics?.some((t) => t.weakCount > 0) ? (
        <div className="flex flex-col gap-5">
          {/* PHẦN 1: VÒNG ĐỌC - GOM HẾT TOÀN BỘ TỪ VỰNG, KHÔNG CHIA THEO TOPIC */}
          <div className="relative overflow-hidden rounded-3xl bg-gradient-to-br from-emerald-50/80 via-white to-sky-50/70 p-6 sm:p-7 shadow-xs border border-emerald-200/90">
            <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-5">
              <div className="flex items-start gap-4 min-w-0">
                <div className="w-12 h-12 rounded-2xl bg-gradient-to-br from-emerald-500 to-sky-600 text-white flex items-center justify-center shrink-0 shadow-sm shadow-emerald-500/20">
                  <BookOpenIcon className="w-6 h-6" />
                </div>

                <div className="space-y-1.5 min-w-0">
                  <div className="flex items-center gap-2 flex-wrap">
                    <span className="px-2.5 py-0.5 rounded-full bg-emerald-100 border border-emerald-200 text-emerald-700 font-extrabold text-[10px] tracking-wider uppercase">
                      VÒNG ĐỌC · PART 4
                    </span>
                    <span className="text-xs text-slate-500 font-semibold">
                      Luyện tập cá nhân hoá theo lỗi sai bài thi
                    </span>
                  </div>

                  <h3 className="font-display font-extrabold text-xl sm:text-2xl text-slate-900 tracking-tight">
                    Đọc đục lỗ tổng hợp
                  </h3>

                  <div className="flex items-center gap-2 flex-wrap pt-0.5">
                    <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-xl bg-white border border-slate-200/90 text-xs font-semibold text-slate-700 shadow-2xs">
                      <span>Tổng hợp toàn bộ từ cần cải thiện</span>
                      <span className="px-1.5 py-0.5 rounded-md bg-rose-50 text-rose-600 border border-rose-200/80 text-[11px] font-bold">
                        {totalWeak} từ
                      </span>
                    </span>
                  </div>
                </div>
              </div>

              <button
                type="button"
                onClick={() => navigate('/practice/personalization?round=READING&topic=ALL')}
                className="w-full lg:w-auto shrink-0 px-6 py-3.5 rounded-2xl bg-emerald-600 hover:bg-emerald-700 text-white font-display font-extrabold text-sm tracking-wide shadow-sm active:scale-95 transition-all flex items-center justify-center gap-2 cursor-pointer"
              >
                <PlayIcon className="w-4 h-4 shrink-0" />
                <span>BẮT ĐẦU VÒNG ĐỌC</span>
              </button>
            </div>
          </div>

          {/* PHẦN 2: VÒNG NGHE - GIỮ NGUYÊN CHIA THEO TỪNG TOPIC NHƯ HIỆN TẠI */}
          <div className="relative overflow-hidden rounded-3xl bg-gradient-to-br from-sky-50/90 via-white to-indigo-50/70 p-6 sm:p-7 shadow-xs border border-sky-200/90 space-y-5">
            {/* Hàng trên: Tiêu đề + Mô tả + Nút Bắt đầu */}
            <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-5">
              <div className="flex items-start gap-4 min-w-0">
                <div className="w-12 h-12 rounded-2xl bg-gradient-to-br from-sky-500 to-indigo-600 text-white flex items-center justify-center shrink-0 shadow-sm shadow-sky-500/20">
                  <MusicalNoteIcon className="w-6 h-6" />
                </div>

                <div className="space-y-1.5 min-w-0">
                  <div className="flex items-center gap-2 flex-wrap">
                    <span className="px-2.5 py-0.5 rounded-full bg-sky-100 border border-sky-200 text-sky-700 font-extrabold text-[10px] tracking-wider uppercase">
                      VÒNG NGHE · AI PERSONALIZATION
                    </span>
                    <span className="text-xs text-slate-500 font-semibold">
                      Lộ trình thích ứng thông minh
                    </span>
                  </div>

                  <h3 className="font-display font-extrabold text-xl sm:text-2xl text-slate-900 tracking-tight">
                    Nghe hội thoại AI theo lỗi sai bài thi
                  </h3>

                  <div className="flex items-center gap-2 flex-wrap pt-0.5">
                    <span className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-lg bg-white border border-slate-200/90 text-xs font-semibold text-slate-600">
                      <MusicalNoteIcon className="w-3.5 h-3.5 text-indigo-600 shrink-0" />
                      <span>Nghe hội thoại AI theo từng chủ đề</span>
                    </span>
                  </div>
                </div>
              </div>

              <button
                type="button"
                onClick={() => navigate('/practice/personalization?round=LISTENING&topic=ALL')}
                className="w-full lg:w-auto shrink-0 px-6 py-3.5 rounded-2xl bg-sky-600 hover:bg-sky-700 text-white font-display font-extrabold text-sm tracking-wide shadow-sm active:scale-95 transition-all flex items-center justify-center gap-2 cursor-pointer"
              >
                <PlayIcon className="w-4 h-4 shrink-0" />
                <span>BẮT ĐẦU NGAY</span>
              </button>
            </div>

            {/* Hàng dưới: Các chủ đề cần cải thiện dạng chip dễ nhìn */}
            <div className="pt-4 border-t border-sky-100 space-y-2.5">
              <p className="text-xs font-bold text-slate-500 uppercase tracking-wider">
                Chủ đề cần cải thiện ({vocabStats.topics.filter((t) => t.weakCount > 0).length})
              </p>
              <div className="flex flex-wrap gap-2">
                {vocabStats.topics
                  .filter((t) => t.weakCount > 0)
                  .map((t) => (
                    <button
                      key={t.topicName}
                      type="button"
                      onClick={(e) => {
                        e.stopPropagation();
                        navigate(
                          `/practice/personalization?round=LISTENING&topic=${encodeURIComponent(t.topicName)}`
                        );
                      }}
                      className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-white border border-slate-200/90 hover:border-sky-400 hover:bg-sky-50 text-xs font-semibold text-slate-700 transition-all cursor-pointer shadow-2xs"
                    >
                      <span>{t.topicName}</span>
                      <span className="px-1.5 py-0.5 rounded-md bg-rose-50 text-rose-600 border border-rose-200/80 text-[11px] font-bold">
                        {t.weakCount}
                      </span>
                    </button>
                  ))}
              </div>
            </div>
          </div>
        </div>
      ) : loading ? (
        <div className="flex flex-col items-center justify-center py-10 gap-2 text-slate-400 text-sm">
          <ArrowPathIcon className="w-6 h-6 animate-spin text-sky-600" />
          <span>Đang tải nội dung luyện tập cá nhân hoá...</span>
        </div>
      ) : statsError ? (
        <div className="flex flex-col items-center justify-center py-8 gap-3 text-center">
          <p className="text-sm text-rose-500 font-semibold">
            Không thể kết nối tới learning-service (có thể dịch vụ đang khởi động).
          </p>
          <button
            type="button"
            onClick={() => fetchStats(0)}
            className="px-4 py-2 rounded-xl bg-sky-600 hover:bg-sky-700 text-white text-xs font-bold cursor-pointer"
          >
            Thử lại
          </button>
        </div>
      ) : (
        <p className="text-center text-sm text-slate-400 py-8">
          Bạn chưa có nội dung nào cần luyện tập.
        </p>
      )}

      {/* Modal Luyện tập từ vựng */}
      {selectedPracticeTopic && user?.id && (
        <VocabPracticeModal
          userId={Number(user.id)}
          topicName={selectedPracticeTopic}
          onClose={() => setSelectedPracticeTopic(null)}
          onTopicUpdated={fetchStats}
        />
      )}
    </div>
  );
};

export default PracticePage;
