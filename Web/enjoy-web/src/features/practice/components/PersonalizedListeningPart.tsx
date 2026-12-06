import React, { useState, useEffect, useRef } from 'react';
import { BASE_URL } from '../../../services/apiClient';
import type { ListeningExerciseData } from '../services/personalizedPracticeService';
import {
  SpeakerWaveIcon,
  PauseIcon,
  PlayIcon,
  ArrowPathIcon,
  CheckCircleIcon,
  XCircleIcon,
  ArrowRightIcon,
  EyeIcon,
  EyeSlashIcon,
  UserIcon,
} from '@heroicons/react/24/solid';

interface Props {
  data: ListeningExerciseData;
  currentPage: number;
  totalPages: number;
  onPageComplete: () => void;
  onRegenerate?: () => void;
  isRegenerating?: boolean;
}

export const PersonalizedListeningPart: React.FC<Props> = ({
  data,
  currentPage,
  totalPages,
  onPageComplete,
  onRegenerate,
  isRegenerating = false,
}) => {
  const [isPlaying, setIsPlaying] = useState<boolean>(false);
  const [showTranscript, setShowTranscript] = useState<boolean>(true);
  const [showTranslation, setShowTranslation] = useState<boolean>(false);
  const [userAnswers, setUserAnswers] = useState<Record<number, string>>({});
  const [isSubmitted, setIsSubmitted] = useState<boolean>(false);
  const [currentSpeakingIndex, setCurrentSpeakingIndex] = useState<number | null>(null);
  const [isLoadingAudio, setIsLoadingAudio] = useState<boolean>(false);

  const audioRef = useRef<HTMLAudioElement | null>(null);
  const audioCacheRef = useRef<Map<string, string>>(new Map());
  const playbackSessionRef = useRef<number>(0);
  const timeoutRef = useRef<number | null>(null);

  const stopAllPlayback = () => {
    playbackSessionRef.current += 1;
    if (timeoutRef.current !== null) {
      window.clearTimeout(timeoutRef.current);
      timeoutRef.current = null;
    }
    if (audioRef.current) {
      audioRef.current.pause();
      audioRef.current.currentTime = 0;
      audioRef.current = null;
    }
    if (window.speechSynthesis) {
      window.speechSynthesis.cancel();
    }
    setIsPlaying(false);
    setIsLoadingAudio(false);
    setCurrentSpeakingIndex(null);
  };

  // Fallback về Web Speech API nếu speech-assessment-service chưa chạy hoặc mất mạng
  const speakLineWithBrowserFallback = (lineIdx: number, sessionId: number) => {
    if (sessionId !== playbackSessionRef.current || !window.speechSynthesis) {
      stopAllPlayback();
      return;
    }
    const line = data.dialogue[lineIdx];
    const utterance = new SpeechSynthesisUtterance(`${line.speaker} says: ${line.text}`);
    utterance.lang = 'en-US';
    utterance.rate = 0.88;

    utterance.onend = () => {
      if (sessionId !== playbackSessionRef.current) return;
      timeoutRef.current = window.setTimeout(() => {
        speakLineAt(lineIdx + 1, sessionId);
      }, 350);
    };

    utterance.onerror = () => {
      if (sessionId === playbackSessionRef.current) {
        stopAllPlayback();
      }
    };

    window.speechSynthesis.speak(utterance);
  };

  // Gọi edge-tts từ speech-assessment-service cho giọng Tom/Lucy tự nhiên, có cache & fallback
  const speakLineAt = async (lineIdx: number, sessionId: number) => {
    if (sessionId !== playbackSessionRef.current) return;

    if (lineIdx >= data.dialogue.length) {
      stopAllPlayback();
      return;
    }

    setCurrentSpeakingIndex(lineIdx);
    const line = data.dialogue[lineIdx];
    const cacheKey = `${line.speaker}::${line.text}`;

    try {
      let audioUrl = audioCacheRef.current.get(cacheKey);
      if (!audioUrl) {
        setIsLoadingAudio(true);
        const res = await fetch(`${BASE_URL.replace(/\/$/, '')}/api/v1/speech/tts`, {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            text: line.text,
            speaker: line.speaker,
            rate: '-10%',
          }),
        });
        if (!res.ok) {
          throw new Error(`TTS HTTP ${res.status}`);
        }
        const blob = await res.blob();
        audioUrl = URL.createObjectURL(blob);
        audioCacheRef.current.set(cacheKey, audioUrl);
      }

      if (sessionId !== playbackSessionRef.current) return;
      setIsLoadingAudio(false);

      const audio = new Audio(audioUrl);
      audioRef.current = audio;
      audio.onended = () => {
        if (sessionId !== playbackSessionRef.current) return;
        timeoutRef.current = window.setTimeout(() => {
          speakLineAt(lineIdx + 1, sessionId);
        }, 350);
      };
      audio.onerror = () => {
        if (sessionId === playbackSessionRef.current) {
          speakLineWithBrowserFallback(lineIdx, sessionId);
        }
      };

      await audio.play();
    } catch (err) {
      console.warn('[PersonalizedListening] edge-tts unavailable, fallback to browser TTS:', err);
      setIsLoadingAudio(false);
      speakLineWithBrowserFallback(lineIdx, sessionId);
    }
  };

  const handlePlayAudio = () => {
    if (isPlaying) {
      stopAllPlayback();
      return;
    }

    stopAllPlayback();
    const nextSession = playbackSessionRef.current;
    setIsPlaying(true);
    speakLineAt(0, nextSession);
  };

  useEffect(() => {
    return () => {
      stopAllPlayback();
      audioCacheRef.current.forEach((url) => URL.revokeObjectURL(url));
      audioCacheRef.current.clear();
    };
  }, []);

  const handleSelectOption = (questionId: number, option: string) => {
    if (isSubmitted) return;
    setUserAnswers((prev) => ({ ...prev, [questionId]: option }));
  };

  const handleCheckAnswers = () => {
    setIsSubmitted(true);
  };

  const handleRetry = () => {
    setUserAnswers({});
    setIsSubmitted(false);
    setShowTranslation(false);
  };

  const isAllAnswered = data.questions.length > 0 && data.questions.every((q) => !!userAnswers[q.id]);

  // Hàm chuẩn hoá đáp án: bỏ tiền tố A/B/C/D và mạo từ a/an/the để đảm bảo khớp 100%
  const normalizeAns = (str: string) =>
    (str || '')
      .replace(/^[a-d]\.\s*/i, '')
      .replace(/^(a|an|the)\s+/i, '')
      .trim()
      .toLowerCase();

  const isAnswerMatch = (ans1: string, ans2: string) =>
    normalizeAns(ans1) === normalizeAns(ans2);

  const scoreCount = data.questions.filter(
    (q) => isAnswerMatch(userAnswers[q.id] || '', q.correctAnswer)
  ).length;
  const isCorrectAll = data.questions.length > 0 && scoreCount === data.questions.length;

  return (
    <div className="flex flex-col gap-5 w-full max-w-5xl mx-auto">
      <p className="text-sm text-slate-600 font-medium">
        Bấm nghe đoạn hội thoại giữa <strong>Tom</strong> và <strong>Lucy</strong>, sau đó chọn đáp án đúng bên dưới.
      </p>

      {/* ── Bảng Audio Player & Đoạn hội thoại ── */}
      <div className="bg-gradient-to-br from-violet-50 to-indigo-50 border-2 border-violet-200 rounded-3xl p-5 shadow-sm flex flex-col gap-4">
        <div className="flex items-center justify-between gap-3 flex-wrap">
          <button
            onClick={handlePlayAudio}
            className={`flex items-center gap-2.5 px-5 py-2.5 rounded-2xl font-display font-extrabold text-sm shadow-md transition-all cursor-pointer ${
              isPlaying
                ? 'bg-amber-500 hover:bg-amber-600 text-white animate-pulse'
                : 'bg-violet-600 hover:bg-violet-700 text-white active:scale-95'
            }`}
          >
            {isPlaying ? (
              <>
                <PauseIcon className="w-5 h-5" />
                <span>{isLoadingAudio ? 'Đang tải giọng đọc...' : 'Đang phát...'}</span>
              </>
            ) : (
              <>
                <PlayIcon className="w-5 h-5" />
                <span>Nghe hội thoại</span>
              </>
            )}
          </button>

          <div className="flex items-center gap-2 flex-wrap">
            {onRegenerate && (
              <button
                type="button"
                disabled={isRegenerating}
                onClick={onRegenerate}
                className="flex items-center gap-1.5 px-3.5 py-2 rounded-xl bg-white hover:bg-gray-50 border border-violet-200 text-xs font-bold text-slate-600 hover:text-violet-700 transition-colors cursor-pointer disabled:opacity-50"
              >
                <ArrowPathIcon className={`w-4 h-4 ${isRegenerating ? 'animate-spin' : ''}`} />
                <span>Đổi câu khác</span>
              </button>
            )}
            {data.dialogue.some((d) => !!d.vietnamese) && (
              <button
                type="button"
                onClick={() => setShowTranslation((prev) => !prev)}
                className="px-3.5 py-2 rounded-xl bg-white hover:bg-gray-50 border border-violet-200 text-xs font-bold text-slate-600 hover:text-violet-700 transition-colors cursor-pointer"
              >
                {showTranslation ? 'Ẩn dịch' : 'Xem dịch'}
              </button>
            )}
            <button
              onClick={() => setShowTranscript(!showTranscript)}
              className="flex items-center gap-1.5 px-3.5 py-2 rounded-xl bg-white hover:bg-gray-50 border border-violet-200 text-xs font-bold text-violet-700 transition-colors cursor-pointer"
            >
              {showTranscript ? <EyeSlashIcon className="w-4 h-4" /> : <EyeIcon className="w-4 h-4" />}
              <span>{showTranscript ? 'Ẩn lời thoại' : 'Hiện lời thoại'}</span>
            </button>
          </div>
        </div>

        {/* Bong bóng chat hội thoại đối đáp qua lại */}
        {showTranscript && (
          <div className="bg-white/90 backdrop-blur rounded-2xl p-4 border border-violet-100 flex flex-col gap-3 max-h-[420px] overflow-y-auto shadow-inner">

            {data.dialogue.map((line, idx) => {
              const isTom = line.speaker.toLowerCase().includes('tom') || idx % 2 === 0;
              const isSpeakingNow = currentSpeakingIndex === idx;

              return (
                <div
                  key={idx}
                  className={`flex items-start gap-3 transition-all duration-300 ${isTom ? 'justify-start' : 'justify-end'}`}
                >
                  {isTom && (
                    <div
                      className={`w-9 h-9 rounded-2xl font-bold flex items-center justify-center text-xs shrink-0 shadow-sm transition-all ${
                        isSpeakingNow ? 'bg-amber-500 text-white scale-110 shadow-md' : 'bg-violet-600 text-white'
                      }`}
                    >
                      <UserIcon className="w-5 h-5" />
                    </div>
                  )}

                  <div
                    className={`max-w-[82%] rounded-2xl px-4 py-3 text-sm md:text-base font-medium transition-all ${
                      isSpeakingNow
                        ? 'bg-amber-100 text-amber-950 ring-2 ring-amber-400 shadow-md scale-[1.01]'
                        : isTom
                        ? 'bg-violet-50 text-violet-950 rounded-tl-sm border border-violet-100'
                        : 'bg-emerald-50 text-emerald-950 rounded-tr-sm border border-emerald-100'
                    }`}
                  >
                    <div className="flex items-center justify-between gap-3 mb-1">
                      <span className="text-[11px] font-extrabold tracking-wide uppercase opacity-75">
                        {line.speaker}
                      </span>
                      {isSpeakingNow && (
                        <span className="inline-flex items-center gap-1 text-[10px] font-bold text-amber-700 bg-amber-200/60 px-2 py-0.5 rounded-full animate-pulse">
                          <SpeakerWaveIcon className="w-3 h-3" /> Đang nói
                        </span>
                      )}
                    </div>
                    <span className="leading-relaxed block">{line.text}</span>
                    {showTranslation && line.vietnamese && (
                      <span className="block text-xs opacity-70 italic mt-1 leading-snug">
                        {line.vietnamese}
                      </span>
                    )}
                  </div>

                  {!isTom && (
                    <div
                      className={`w-9 h-9 rounded-2xl font-bold flex items-center justify-center text-xs shrink-0 shadow-sm transition-all ${
                        isSpeakingNow ? 'bg-amber-500 text-white scale-110 shadow-md' : 'bg-emerald-600 text-white'
                      }`}
                    >
                      <UserIcon className="w-5 h-5" />
                    </div>
                  )}
                </div>
              );
            })}
          </div>
        )}
      </div>

      {/* ── Danh sách câu hỏi trắc nghiệm ABCD ── */}
      <div className="flex flex-col gap-6">
        <h3 className="font-display font-extrabold text-base md:text-lg text-gray-800 flex items-center gap-2">
          <span>Câu hỏi trắc nghiệm</span>
          <span className="text-xs font-semibold text-text-muted">({data.questions.length} câu)</span>
        </h3>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
          {data.questions.map((q, qIdx) => {
            const currentSelected = userAnswers[q.id];
            const isCorrect = isSubmitted && isAnswerMatch(currentSelected || '', q.correctAnswer);

            return (
              <div
                key={q.id}
                className="bg-white rounded-3xl border-2 border-gray-200 p-5 shadow-sm flex flex-col gap-4"
              >
                <div className="flex items-start justify-between gap-2">
                  <span className="font-display font-extrabold text-sm md:text-base text-gray-800">
                    {qIdx + 1}. {q.question}
                  </span>
                  {isSubmitted && (
                    <span>
                      {isCorrect ? (
                        <CheckCircleIcon className="w-6 h-6 text-emerald-600 shrink-0" />
                      ) : (
                        <XCircleIcon className="w-6 h-6 text-red-500 shrink-0" />
                      )}
                    </span>
                  )}
                </div>

                {/* 4 lựa chọn A, B, C, D */}
                <div className="grid grid-cols-1 gap-2.5">
                  {q.options.map((opt, optIdx) => {
                    const optPrefix = String.fromCharCode(65 + optIdx); // A, B, C, D
                    const isOptionSelected = currentSelected === opt;
                    const isOptionAnswer = isAnswerMatch(opt, q.correctAnswer);

                    let btnStyle = 'border-gray-200 bg-white hover:border-violet-300 hover:bg-violet-50/50 text-gray-700';

                    if (isSubmitted) {
                      if (isOptionAnswer) {
                        btnStyle = 'border-emerald-500 bg-emerald-50 text-emerald-900 font-bold';
                      } else if (isOptionSelected && !isCorrect) {
                        btnStyle = 'border-red-400 bg-red-50 text-red-800 line-through';
                      } else {
                        btnStyle = 'border-gray-100 bg-gray-50 text-gray-400 opacity-60';
                      }
                    } else if (isOptionSelected) {
                      btnStyle = 'border-violet-500 bg-violet-100 text-violet-900 font-bold shadow-sm';
                    }

                    return (
                      <button
                        key={opt}
                        disabled={isSubmitted}
                        onClick={() => handleSelectOption(q.id, opt)}
                        className={`flex items-center gap-3 px-4 py-3 rounded-2xl border-2 transition-all cursor-pointer text-left ${btnStyle}`}
                      >
                        <span className="w-6 h-6 rounded-lg bg-white/80 border border-current font-black text-xs flex items-center justify-center shrink-0">
                          {optPrefix}
                        </span>
                        <span className="text-sm font-semibold flex-1">{opt}</span>
                      </button>
                    );
                  })}
                </div>

                {/* Giải thích khi submit */}
                {isSubmitted && q.explanation && (
                  <div className="p-3 bg-gray-50 rounded-xl text-xs text-text-muted mt-1 border border-gray-100">
                    <span className="font-bold text-gray-700 mr-1">Giải thích:</span>
                    {q.explanation}
                  </div>
                )}
              </div>
            );
          })}
        </div>

        {/* Nút nộp bài kiểm tra */}
        <div className="pt-4 flex items-center justify-between gap-4 flex-wrap">
          {!isSubmitted ? (
            <button
              disabled={!isAllAnswered}
              onClick={handleCheckAnswers}
              className={`px-6 py-3 rounded-2xl font-display font-extrabold text-sm uppercase tracking-wider transition-all cursor-pointer shadow-md ${
                isAllAnswered
                  ? 'bg-violet-600 hover:bg-violet-700 text-white active:scale-95'
                  : 'bg-gray-200 text-gray-400 cursor-not-allowed'
              }`}
            >
              Kiểm tra câu trả lời
            </button>
          ) : (
            <div className="flex items-center justify-between w-full gap-4 flex-wrap">
              <div className="flex items-center gap-2.5 flex-wrap text-sm font-extrabold">
                <span
                  className={`px-3.5 py-1.5 rounded-xl border ${
                    isCorrectAll
                      ? 'bg-emerald-50 text-emerald-800 border-emerald-200'
                      : 'bg-rose-50 text-rose-700 border-rose-200'
                  }`}
                >
                  Điểm số: {scoreCount} / {data.questions.length} câu đúng
                </span>
                {!isCorrectAll && (
                  <span className="text-xs font-bold text-rose-600">
                    Bé cần làm đúng hết tất cả câu hỏi để tiếp tục nhé!
                  </span>
                )}
              </div>

              <div className="flex items-center gap-3">
                <button
                  onClick={handleRetry}
                  className="flex items-center gap-1.5 px-4 py-2 border-2 border-gray-200 hover:bg-gray-50 text-gray-700 font-extrabold rounded-2xl text-xs transition-colors cursor-pointer"
                >
                  <ArrowPathIcon className="w-4 h-4 text-gray-500" />
                  Làm lại
                </button>
                {isCorrectAll && (
                  <button
                    onClick={onPageComplete}
                    className="flex items-center gap-2 px-6 py-2.5 bg-emerald-600 hover:bg-emerald-700 text-white font-extrabold rounded-2xl text-xs uppercase tracking-wider shadow-md transition-all active:scale-95 cursor-pointer"
                  >
                    <span>{currentPage + 1 < totalPages ? 'Tiếp tục' : 'Hoàn thành'}</span>
                    <ArrowRightIcon className="w-4 h-4" />
                  </button>
                )}
              </div>
            </div>
          )}
        </div>
      </div>
    </div>
  );
};
