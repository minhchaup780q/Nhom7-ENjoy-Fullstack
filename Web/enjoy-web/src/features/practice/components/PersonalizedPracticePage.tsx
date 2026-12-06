import React, { useState, useEffect, useRef } from 'react';
import { useNavigate, useSearchParams } from 'react-router-dom';
import { useAuthStore } from '../../auth/store/useAuthStore';
import {
  personalizedPracticeService,
  type ReadingExerciseData,
  type ListeningExerciseData,
} from '../services/personalizedPracticeService';
import type { TopicWeakWordDetail } from '../../exam/types';
import { PersonalizedReadingPart } from './PersonalizedReadingPart';
import { PersonalizedListeningPart } from './PersonalizedListeningPart';
import { vocabStatsApi } from '../../exam/services/vocabStatsApi';
import { ArrowLeftIcon, CheckBadgeIcon } from '@heroicons/react/24/solid';

type PracticeRound = 'READING' | 'LISTENING';
type PracticeMode = 'READING' | 'LISTENING' | 'BOTH';

export const PersonalizedPracticePage: React.FC = () => {
  const { user } = useAuthStore();
  const navigate = useNavigate();
  const [searchParams] = useSearchParams();
  const roundParam = searchParams.get('round')?.toUpperCase();
  const practiceMode: PracticeMode =
    roundParam === 'READING' ? 'READING' : roundParam === 'LISTENING' ? 'LISTENING' : 'BOTH';
  const topicParam = practiceMode === 'READING' ? 'ALL' : (searchParams.get('topic') || 'ALL');

  const resolveUserId = (): number | null => {
    if (user?.id) return Number(user.id);
    const token = localStorage.getItem('enjoy_access_token');
    if (!token) return null;
    try {
      const payloadBase64 = token.split('.')[1];
      if (!payloadBase64) return null;
      const base64 = payloadBase64.replace(/-/g, '+').replace(/_/g, '/');
      const payloadJson = JSON.parse(decodeURIComponent(escape(atob(base64))));
      const decodedId = payloadJson.userId || payloadJson.id || payloadJson.sub;
      return decodedId && !Number.isNaN(Number(decodedId)) ? Number(decodedId) : null;
    } catch {
      return null;
    }
  };

  const [loading, setLoading] = useState<boolean>(true);
  const [generatingAi, setGeneratingAi] = useState<boolean>(false);
  const [round, setRound] = useState<PracticeRound>(practiceMode === 'LISTENING' ? 'LISTENING' : 'READING');

  // Toàn bộ từ yếu của topic
  const [weakWords, setWeakWords] = useState<TopicWeakWordDetail[]>([]);
  // Chia thành các trang 2 đến 4 từ
  const [wordPages, setWordPages] = useState<TopicWeakWordDetail[][]>([]);
  const [currentPageIndex, setCurrentPageIndex] = useState<number>(0);

  // Cache dữ liệu bài tập đã sinh bởi AI
  const [readingExercises, setReadingExercises] = useState<Record<number, ReadingExerciseData>>({});
  const [listeningExercises, setListeningExercises] = useState<Record<number, ListeningExerciseData>>({});
  const [aiError, setAiError] = useState<string | null>(null);
  const [retrySeed, setRetrySeed] = useState<number>(0);

  // Deduplicate in-flight AI requests (ngăn React StrictMode gọi 2 lần làm nhảy nội dung)
  const inFlightReadingRef = useRef<Map<string, Promise<ReadingExerciseData>>>(new Map());
  const inFlightListeningRef = useRef<Map<string, Promise<ListeningExerciseData>>>(new Map());
  const forceRegenRef = useRef<boolean>(false);

  // Tải danh sách từ yếu khi mount hoặc đổi chế độ / topic
  useEffect(() => {
    const targetUserId = resolveUserId();
    if (!targetUserId) {
      setLoading(false);
      return;
    }
    setLoading(true);
    setReadingExercises({});
    setListeningExercises({});
    setRound(practiceMode === 'LISTENING' ? 'LISTENING' : 'READING');

    const activeRoundFilter =
      practiceMode === 'READING' ? 'READING' : practiceMode === 'LISTENING' ? 'LISTENING' : undefined;

    personalizedPracticeService
      .loadWeakWords(targetUserId, topicParam, activeRoundFilter)
      .then((words) => {
        setWeakWords(words);
        const pages =
          practiceMode === 'READING'
            ? personalizedPracticeService.chunkAllWordsIntoPages(words)
            : personalizedPracticeService.chunkWordsIntoPages(words);
        setWordPages(pages);
        setCurrentPageIndex(0);
      })
      .finally(() => setLoading(false));
  }, [user?.id, topicParam, practiceMode]);

  // Sinh bài tập AI cho trang hiện tại khi chuyển trang hoặc đổi vòng (chỉ gọi 1 lần duy nhất cho mỗi trang)
  useEffect(() => {
    if (wordPages.length === 0 || currentPageIndex >= wordPages.length) return;
    if (round === 'READING' && readingExercises[currentPageIndex]) return;
    if (round === 'LISTENING' && listeningExercises[currentPageIndex]) return;

    const currentWords = wordPages[currentPageIndex];
    const requestKey = `${practiceMode}:${topicParam}:${round}:${currentPageIndex}:${retrySeed}`;
    const shouldForce = forceRegenRef.current;
    const targetUserId = resolveUserId();
    let cancelled = false;

    const generateCurrentPage = async () => {
      setGeneratingAi(true);
      setAiError(null);
      try {
        if (round === 'READING') {
          let promise = inFlightReadingRef.current.get(requestKey);
          if (!promise) {
            const targetTopic =
              practiceMode === 'READING'
                ? 'Everyday Life'
                : topicParam === 'ALL'
                ? currentWords[0]?.topic || 'Everyday Life'
                : topicParam;
            promise = personalizedPracticeService
              .generateReadingExercise(currentPageIndex, targetTopic, currentWords, {
                userId: targetUserId,
                forceRegenerate: shouldForce,
              })
              .finally(() => {
                inFlightReadingRef.current.delete(requestKey);
                forceRegenRef.current = false;
              });
            inFlightReadingRef.current.set(requestKey, promise);
          }
          const ex = await promise;
          if (!cancelled) {
            setReadingExercises((prev) => (prev[currentPageIndex] ? prev : { ...prev, [currentPageIndex]: ex }));
          }
        } else if (round === 'LISTENING') {
          let promise = inFlightListeningRef.current.get(requestKey);
          if (!promise) {
            const targetTopic =
              topicParam === 'ALL' ? currentWords[0]?.topic || 'Everyday Life' : topicParam;
            promise = personalizedPracticeService
              .generateListeningExercise(currentPageIndex, targetTopic, currentWords, {
                userId: targetUserId,
                forceRegenerate: shouldForce,
              })
              .finally(() => {
                inFlightListeningRef.current.delete(requestKey);
                forceRegenRef.current = false;
              });
            inFlightListeningRef.current.set(requestKey, promise);
          }
          const ex = await promise;
          if (!cancelled) {
            setListeningExercises((prev) => (prev[currentPageIndex] ? prev : { ...prev, [currentPageIndex]: ex }));
          }
        }
      } catch (err) {
        console.error('Lỗi khi sinh bài tập AI:', err);
        if (!cancelled) {
          setAiError(err instanceof Error ? err.message : 'Không thể tạo bài tập từ AI. Vui lòng thử lại.');
        }
      } finally {
        if (!cancelled) {
          setGeneratingAi(false);
        }
      }
    };

    generateCurrentPage();
    return () => {
      cancelled = true;
    };
  }, [round, currentPageIndex, wordPages, topicParam, practiceMode, retrySeed]);

  // Đánh dấu hoàn thành các từ vừa luyện xong ở trang hiện tại cho đúng vòng riêng biệt
  const markPageWordsCompleted = async (roundType: 'READING' | 'LISTENING') => {
    const targetUserId = resolveUserId();
    const pageWords = wordPages[currentPageIndex] || [];
    if (!targetUserId || pageWords.length === 0) {
      console.warn('[PersonalizedPractice] Bỏ qua cập nhật hoàn thành vì thiếu userId hoặc pageWords rỗng.');
      return;
    }

    const results = await Promise.all(
      pageWords.map((w) =>
        vocabStatsApi
          .completeWord(targetUserId, w.word, w.topic, roundType)
          .then((res) => ({ word: w.word, ok: true, res }))
          .catch((err) => {
            console.error(`[PersonalizedPractice] ❌ Lỗi cập nhật hoàn thành từ "${w.word}" (${roundType}):`, err);
            return { word: w.word, ok: false };
          })
      )
    );
    console.info(`[PersonalizedPractice] ✅ Đã cập nhật hoàn thành ${roundType}:`, results);
  };

  // Đổi câu luyện tập khác (ép AI tạo mới và cập nhật lại DB cache)
  const handleRegenerateExercise = () => {
    forceRegenRef.current = true;
    if (round === 'READING') {
      setReadingExercises((prev) => {
        const next = { ...prev };
        delete next[currentPageIndex];
        return next;
      });
    } else if (round === 'LISTENING') {
      setListeningExercises((prev) => {
        const next = { ...prev };
        delete next[currentPageIndex];
        return next;
      });
    }
    setRetrySeed((s) => s + 1);
  };

  // Xử lý khi hoàn thành 1 trang Đọc (chỉ giảm từ của Vòng Đọc, không ảnh hưởng Vòng Nghe)
  const handleReadingPageComplete = async () => {
    await markPageWordsCompleted('READING');
    if (currentPageIndex + 1 < wordPages.length) {
      setCurrentPageIndex((prev) => prev + 1);
    } else if (practiceMode === 'BOTH') {
      setRound('LISTENING');
      setCurrentPageIndex(0);
    } else {
      navigate('/practice');
    }
  };

  // Xử lý khi hoàn thành 1 trang Nghe (chỉ giảm từ của Vòng Nghe, không ảnh hưởng Vòng Đọc)
  const handleListeningPageComplete = async () => {
    await markPageWordsCompleted('LISTENING');
    if (currentPageIndex + 1 < wordPages.length) {
      setCurrentPageIndex((prev) => prev + 1);
    } else {
      navigate('/practice');
    }
  };

  const availableTopics = Array.from(new Set(weakWords.map((w) => w.topic).filter(Boolean)));
  const currentPageTopic =
    practiceMode === 'READING'
      ? 'Tổng hợp tất cả từ vựng'
      : wordPages[currentPageIndex]?.[0]?.topic || (topicParam === 'ALL' ? 'Tất cả các chủ đề' : topicParam);
  const currentTopicDisplay =
    practiceMode === 'READING' || topicParam === 'ALL' ? 'Tất cả các chủ đề' : topicParam;

  if (loading) {
    return (
      <div className="min-h-screen bg-surface flex flex-col items-center justify-center gap-3">
        <div className="w-10 h-10 border-4 border-sky-600 border-t-transparent rounded-full animate-spin" />
        <p className="text-sm font-extrabold text-slate-700">Đang chuẩn bị danh sách từ vựng bài thi...</p>
      </div>
    );
  }

  // Nếu không có từ yếu nào
  if (weakWords.length === 0) {
    return (
      <div className="min-h-screen bg-surface p-6 md:p-10 flex flex-col items-center justify-center text-center">
        <div className="w-20 h-20 bg-emerald-100 text-emerald-600 rounded-3xl flex items-center justify-center mb-4 shadow-sm">
          <CheckBadgeIcon className="w-12 h-12" />
        </div>
        <h2 className="text-2xl font-display font-extrabold text-slate-800 mb-2">
          Không có từ vựng cần cải thiện!
        </h2>
        <p className="text-sm text-slate-500 max-w-md mx-auto mb-6">
          Bé đã hoàn thành xuất sắc hoặc chưa có lỗi sai nào trong chủ đề <strong>{currentTopicDisplay}</strong>. Hãy thử sức thêm với các bài thi thử nhé!
        </p>
        <button
          onClick={() => navigate('/practice')}
          className="px-6 py-3 bg-sky-600 hover:bg-sky-700 text-white font-extrabold rounded-2xl shadow-md transition-all cursor-pointer"
        >
          Quay lại trang Luyện tập
        </button>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-surface pb-20">
      {/* ── Top Header Navigation ── */}
      <div className="bg-white border-b-2 border-slate-200 sticky top-0 z-30 shadow-xs px-6 py-4">
        <div className="max-w-6xl mx-auto flex items-center justify-between gap-4 flex-wrap">
          <div className="flex items-center gap-4">
            <button
              onClick={() => navigate('/practice')}
              className="p-2.5 rounded-2xl border-2 border-slate-200 hover:bg-slate-100 text-slate-600 transition-colors cursor-pointer"
              title="Quay lại danh sách luyện tập"
            >
              <ArrowLeftIcon className="w-5 h-5 stroke-[2.5]" />
            </button>
            <div>
              <p className="text-[11px] font-bold uppercase text-sky-600 tracking-wider">
                {currentPageTopic}
              </p>
              <h1 className="text-lg md:text-xl font-display font-extrabold text-slate-900">
                {round === 'READING' && 'Vòng Đọc · Điền từ'}
                {round === 'LISTENING' && 'Vòng Nghe · Hội thoại'}
              </h1>
            </div>
          </div>

          {wordPages.length > 0 && (
            <span className="px-3.5 py-1.5 rounded-xl bg-slate-100 text-slate-700 text-xs font-extrabold">
              Trang {currentPageIndex + 1} / {wordPages.length}
            </span>
          )}
        </div>
      </div>

      {/* ── Topic Filter Chips (chỉ hiển thị cho Vòng Nghe / chế độ đầy đủ, Vòng Đọc gom toàn bộ) ── */}
      {practiceMode !== 'READING' && availableTopics.length > 1 && (
        <div className="bg-white/80 backdrop-blur border-b border-slate-100 px-6 py-2">
          <div className="max-w-6xl mx-auto flex items-center gap-2 overflow-x-auto py-1">
            <span className="text-[11px] font-bold text-slate-500 shrink-0">Chủ đề bài thi:</span>
            <button
              onClick={() =>
                navigate(
                  practiceMode === 'LISTENING'
                    ? '/practice/personalization?round=LISTENING&topic=ALL'
                    : '/practice/personalization?topic=ALL'
                )
              }
              className={`px-3 py-1 rounded-full text-xs font-bold transition-all cursor-pointer ${
                topicParam === 'ALL'
                  ? 'bg-sky-600 text-white shadow-xs'
                  : 'bg-slate-100 hover:bg-slate-200 text-slate-700'
              }`}
            >
              Tất cả ({weakWords.length} từ)
            </button>
            {availableTopics.map((top) => {
              const count = weakWords.filter((w) => w.topic === top).length;
              return (
                <button
                  key={top}
                  onClick={() =>
                    navigate(
                      practiceMode === 'LISTENING'
                        ? `/practice/personalization?round=LISTENING&topic=${encodeURIComponent(top)}`
                        : `/practice/personalization?topic=${encodeURIComponent(top)}`
                    )
                  }
                  className={`px-3 py-1 rounded-full text-xs font-bold transition-all cursor-pointer ${
                    topicParam === top
                      ? 'bg-sky-600 text-white shadow-xs'
                      : 'bg-slate-100 hover:bg-slate-200 text-slate-700'
                  }`}
                >
                  {top} ({count} từ)
                </button>
              );
            })}
          </div>
        </div>
      )}

      {/* ── Main Content Container ── */}
      <div className="max-w-6xl mx-auto px-6 py-8">
        {generatingAi ? (
          <div className="flex flex-col items-center justify-center py-20 gap-4">
            <div className="w-12 h-12 border-4 border-sky-600 border-t-transparent rounded-full animate-spin" />
            <div className="text-center">
              <p className="font-display font-extrabold text-slate-800 text-lg">
                {round === 'LISTENING'
                  ? 'Trợ lý AI đang tạo hội thoại nghe cho bé...'
                  : 'Trợ lý AI đang tạo bài tập đọc cho bé...'}
              </p>
              <p className="text-xs text-slate-500 mt-1">
                Đang tạo ngữ cảnh tiếng Anh tự nhiên phù hợp với độ tuổi Starters
              </p>
            </div>
          </div>
        ) : aiError ? (
          <div className="max-w-lg mx-auto bg-white rounded-3xl border-2 border-rose-200 p-8 text-center flex flex-col items-center gap-4 shadow-sm">
            <p className="font-display font-extrabold text-rose-600 text-base">
              {aiError}
            </p>
            <p className="text-xs text-slate-500">
              Hệ thống không dùng dữ liệu giả để đảm bảo bé được học đúng nội dung do AI tạo. Vui lòng thử lại.
            </p>
            <button
              type="button"
              onClick={() => setRetrySeed((s) => s + 1)}
              className="px-6 py-2.5 rounded-2xl bg-sky-600 hover:bg-sky-700 text-white font-display font-extrabold text-xs uppercase tracking-wider shadow-sm cursor-pointer transition"
            >
              Thử tạo lại
            </button>
          </div>
        ) : (
          <>
            {/* VÒNG 1: ĐỌC ĐIỀN TỪ */}
            {round === 'READING' && readingExercises[currentPageIndex] && (
              <PersonalizedReadingPart
                data={readingExercises[currentPageIndex]}
                currentPage={currentPageIndex}
                totalPages={wordPages.length}
                onPageComplete={handleReadingPageComplete}
                onRegenerate={handleRegenerateExercise}
                isRegenerating={generatingAi}
              />
            )}

            {/* VÒNG 2: NGHE HỘI THOẠI */}
            {round === 'LISTENING' && listeningExercises[currentPageIndex] && (
              <PersonalizedListeningPart
                data={listeningExercises[currentPageIndex]}
                currentPage={currentPageIndex}
                totalPages={wordPages.length}
                onPageComplete={handleListeningPageComplete}
                onRegenerate={handleRegenerateExercise}
                isRegenerating={generatingAi}
              />
            )}
          </>
        )}
      </div>
    </div>
  );
};
export default PersonalizedPracticePage;
