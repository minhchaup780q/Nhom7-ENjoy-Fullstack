import React, { useEffect, useState } from 'react';
import { examApi } from '../services/examApi';
import { ExamReviewContent } from './ExamReviewContent';
import type {
  ExamHistoryItem,
  ExamHistoryDetail,
} from '../types';
import {
  XMarkIcon,
  ClockIcon,
  ArrowPathIcon,
  ChevronLeftIcon,
  ShieldCheckIcon,
  MusicalNoteIcon,
  BookOpenIcon,
} from '@heroicons/react/24/solid';

// ─── Component ───────────────────────────────────────────────
interface ExamHistoryModalProps {
  userId: number;
  isOpen: boolean;
  onClose: () => void;
}

export const ExamHistoryModal: React.FC<ExamHistoryModalProps> = ({
  userId,
  isOpen,
  onClose,
}) => {
  const [history, setHistory] = useState<ExamHistoryItem[]>([]);
  const [loading, setLoading] = useState(true);
  const [detail, setDetail] = useState<ExamHistoryDetail | null>(null);
  const [loadingDetail, setLoadingDetail] = useState(false);

  useEffect(() => {
    if (!isOpen) return;
    setLoading(true);
    setDetail(null);
    examApi
      .getExamHistory(userId)
      .then(setHistory)
      .catch(() => setHistory([]))
      .finally(() => setLoading(false));
  }, [isOpen, userId]);

  const handleViewDetail = async (historyId: number) => {
    setLoadingDetail(true);
    try {
      const d = await examApi.getHistoryDetail(historyId);
      setDetail(d);
    } catch {
      setDetail(null);
    } finally {
      setLoadingDetail(false);
    }
  };

  const handleBack = () => {
    setDetail(null);
  };

  if (!isOpen) return null;

  const formatDate = (dateStr: string) => {
    const d = new Date(dateStr);
    return d.toLocaleDateString('vi-VN', {
      day: '2-digit',
      month: '2-digit',
      year: 'numeric',
    });
  };

  const formatTime = (dateStr: string) => {
    const d = new Date(dateStr);
    return d.toLocaleTimeString('vi-VN', {
      hour: '2-digit',
      minute: '2-digit',
    });
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/50 backdrop-blur-xs">
      <div className={`bg-white rounded-3xl w-full max-h-[90vh] flex flex-col shadow-2xl border border-slate-200 overflow-hidden transition-all ${detail ? 'max-w-6xl' : 'max-w-3xl'}`}>
        {/* Header */}
        <div className="flex items-center justify-between px-6 py-4 border-b border-slate-100 shrink-0">
          <div className="flex items-center gap-3">
            {detail && (
              <button
                type="button"
                onClick={handleBack}
                className="p-1.5 rounded-lg hover:bg-slate-100 transition-colors cursor-pointer"
              >
                <ChevronLeftIcon className="w-5 h-5 text-slate-600" />
              </button>
            )}
            <div className="flex items-center gap-2.5">
              <div className="w-9 h-9 rounded-xl bg-sky-100 text-sky-600 flex items-center justify-center">
                <ClockIcon className="w-5 h-5" />
              </div>
              <h2 className="text-lg font-display font-extrabold text-slate-900">
                {detail ? detail.examTitle : 'Lịch sử làm bài'}
              </h2>
            </div>
          </div>
          <button
            type="button"
            onClick={onClose}
            className="p-2 rounded-xl hover:bg-slate-100 transition-colors cursor-pointer"
          >
            <XMarkIcon className="w-5 h-5 text-slate-500" />
          </button>
        </div>

        {/* Content */}
        <div className="flex-1 overflow-y-auto px-6 py-5">
          {loading ? (
            <div className="flex flex-col items-center justify-center py-16 gap-3 text-slate-400">
              <ArrowPathIcon className="w-8 h-8 animate-spin text-sky-500" />
              <span className="text-sm">Đang tải lịch sử...</span>
            </div>
          ) : detail ? (
            /* ── Detail View: Exam-like UI ── */
            <div className="space-y-5">
              {/* Summary card */}
              <div className="rounded-2xl bg-gradient-to-r from-sky-50 to-indigo-50 p-5 border border-sky-200/60">
                <div className="flex items-center justify-between flex-wrap gap-3 mb-3">
                  <div>
                    <span className="text-xs font-bold text-sky-700 uppercase tracking-wider">
                      Kết quả
                    </span>
                    <div className="flex items-baseline gap-2 mt-1">
                      <span className="text-3xl font-display font-black text-slate-900">
                        {detail.totalCorrect}
                      </span>
                      <span className="text-lg font-bold text-slate-400">
                        / {detail.totalQuestions}
                      </span>
                    </div>
                  </div>
                  <div className="flex items-center gap-2 text-xs text-slate-500">
                    <ClockIcon className="w-4 h-4" />
                    <span>
                      {formatDate(detail.completedAt)} lúc{' '}
                      {formatTime(detail.completedAt)}
                    </span>
                  </div>
                </div>
                {/* Shields row */}
                <div className="grid grid-cols-2 gap-3">
                  <div className="flex items-center gap-2 bg-white/90 rounded-xl px-3 py-2 border border-sky-100">
                    <MusicalNoteIcon className="w-4 h-4 text-emerald-600" />
                    <span className="text-xs font-bold text-slate-700">
                      Listening
                    </span>
                    <div className="flex gap-0.5 ml-auto">
                      {Array.from({ length: 5 }).map((_, i) => (
                        <ShieldCheckIcon
                          key={i}
                          className={`w-4 h-4 ${
                            i < detail.listeningShields
                              ? 'text-amber-500'
                              : 'text-slate-200'
                          }`}
                        />
                      ))}
                    </div>
                  </div>
                  <div className="flex items-center gap-2 bg-white/90 rounded-xl px-3 py-2 border border-sky-100">
                    <BookOpenIcon className="w-4 h-4 text-sky-600" />
                    <span className="text-xs font-bold text-slate-700">
                      Reading
                    </span>
                    <div className="flex gap-0.5 ml-auto">
                      {Array.from({ length: 5 }).map((_, i) => (
                        <ShieldCheckIcon
                          key={i}
                          className={`w-4 h-4 ${
                            i < detail.readingShields
                              ? 'text-amber-500'
                              : 'text-slate-200'
                          }`}
                        />
                      ))}
                    </div>
                  </div>
                </div>
              </div>

              {/* Full exam review UI */}
              {loadingDetail ? (
                <div className="flex items-center justify-center py-8">
                  <ArrowPathIcon className="w-6 h-6 animate-spin text-sky-500" />
                </div>
              ) : (
                <ExamReviewContent detail={detail} />
              )}
            </div>
          ) : history.length === 0 ? (
            <div className="flex flex-col items-center justify-center py-16 gap-3 text-center">
              <ClockIcon className="w-12 h-12 text-slate-200" />
              <p className="text-sm font-semibold text-slate-500">
                Chưa có lịch sử làm bài nào.
              </p>
            </div>
          ) : (
            /* ── History List ── */
            <div className="space-y-3">
              {history.map((item) => {
                return (
                  <div
                    key={item.id}
                    onClick={() => handleViewDetail(item.id)}
                    className="rounded-2xl border border-slate-200 p-4 hover:shadow-md hover:border-sky-300 transition-all cursor-pointer group bg-white"
                  >
                    <div className="flex items-center justify-between gap-3 mb-2">
                      <div className="flex items-center gap-2.5 min-w-0">
                        <span
                          className={`px-2 py-0.5 rounded-md text-[11px] font-semibold ${
                            item.examType === 'COLLINS'
                              ? 'bg-teal-100 text-teal-700'
                              : item.examType === 'CAMBRIDGE'
                              ? 'bg-sky-100 text-sky-700'
                              : 'bg-slate-100 text-slate-600'
                          }`}
                        >
                          {item.examType}
                        </span>
                        <h3 className="text-sm font-bold text-slate-800 truncate group-hover:text-sky-700 transition-colors">
                          {item.examTitle}
                        </h3>
                      </div>
                      <div className="flex items-center gap-1.5 text-xs text-slate-400 shrink-0">
                        <ClockIcon className="w-3.5 h-3.5" />
                        <span>
                          {formatDate(item.completedAt)}{' '}
                          {formatTime(item.completedAt)}
                        </span>
                      </div>
                    </div>

                    <div className="flex items-center justify-between gap-3">
                      <div className="flex items-center gap-4">
                        <div className="flex items-baseline gap-1">
                          <span className="text-lg font-display font-black text-slate-900">
                            {item.totalCorrect}
                          </span>
                          <span className="text-xs font-semibold text-slate-400">
                            /{item.totalQuestions}
                          </span>
                        </div>
                      </div>

                      <div className="flex items-center gap-3">
                        <div className="flex items-center gap-1">
                          <MusicalNoteIcon className="w-3.5 h-3.5 text-emerald-500" />
                          <div className="flex gap-0.5">
                            {Array.from({ length: 5 }).map((_, i) => (
                              <ShieldCheckIcon
                                key={i}
                                className={`w-3.5 h-3.5 ${
                                  i < item.listeningShields
                                    ? 'text-amber-500'
                                    : 'text-slate-200'
                                }`}
                              />
                            ))}
                          </div>
                        </div>
                        <div className="flex items-center gap-1">
                          <BookOpenIcon className="w-3.5 h-3.5 text-sky-500" />
                          <div className="flex gap-0.5">
                            {Array.from({ length: 5 }).map((_, i) => (
                              <ShieldCheckIcon
                                key={i}
                                className={`w-3.5 h-3.5 ${
                                  i < item.readingShields
                                    ? 'text-amber-500'
                                    : 'text-slate-200'
                                }`}
                              />
                            ))}
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>
      </div>
    </div>
  );
};
