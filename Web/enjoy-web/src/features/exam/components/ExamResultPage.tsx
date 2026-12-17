import React from 'react';
import { useNavigate } from 'react-router-dom';
import { useExamStore } from '../store/useExamStore';
import { ShieldCheckIcon, ArrowPathIcon, SparklesIcon, LockClosedIcon } from '@heroicons/react/24/solid';

const Shield: React.FC<{ filled: boolean }> = ({ filled }) => (
  <ShieldCheckIcon className={`w-7 h-7 ${filled ? 'text-primary' : 'text-gray-200'}`} />
);

const ShieldRow: React.FC<{ count: number; max?: number }> = ({ count, max = 5 }) => (
  <div className="flex gap-1">
    {Array.from({ length: max }).map((_, i) => (
      <Shield key={i} filled={i < count} />
    ))}
  </div>
);

export const ExamResultPage: React.FC = () => {
  const navigate = useNavigate();
  const { result, currentExam, reset } = useExamStore();
  if (!result) return null;

  const pct = Math.round((result.totalCorrect / result.totalQuestions) * 100);

  const getMessage = () => {
    if (pct >= 90) return 'Xuất sắc! Bạn đã làm rất tốt!';
    if (pct >= 70) return 'Tốt lắm! Kết quả ấn tượng!';
    if (pct >= 50) return 'Cố gắng tốt! Tiếp tục luyện tập nhé!';
    return 'Đừng nản lòng! Luyện tập thêm là bạn sẽ tiến bộ!';
  };

  const wrongVocabByTopic = result.wrongVocabByTopic;
  const hasWrongVocab = wrongVocabByTopic && Object.keys(wrongVocabByTopic).length > 0;

  return (
    <div className="flex-1 flex flex-col items-center justify-start py-10 px-4 max-w-2xl mx-auto w-full gap-5">

      {/* ── Hero ── */}
      <div className="w-full rounded-3xl bg-gradient-to-br from-primary/10 via-sky-50 to-white border border-primary/15 p-8 text-center shadow-sm">
        <p className="text-xs font-bold uppercase tracking-widest text-primary/60 mb-1">{currentExam?.title}</p>
        <h1 className="text-2xl font-display font-extrabold text-slate-900 mb-5">Kết Quả Bài Thi</h1>
        <div className="flex items-baseline justify-center gap-2 mb-2">
          <span className="text-6xl font-display font-black text-primary leading-none">{result.totalCorrect}</span>
          <span className="text-2xl font-bold text-slate-400">/ {result.totalQuestions}</span>
        </div>
        <div className="inline-flex items-center gap-2 mt-3 px-4 py-1.5 rounded-full bg-white border border-slate-200 shadow-xs">
          <span className="text-sm font-black text-slate-700">{pct}%</span>
          <span className="w-px h-3.5 bg-slate-200" />
          <span className="text-sm font-medium text-slate-500">{getMessage()}</span>
        </div>
      </div>

      {/* ── Shields ── */}
      <div className="grid grid-cols-2 gap-4 w-full">
        <div className="bg-white border border-slate-100 rounded-2xl p-5 shadow-sm">
          <p className="text-xs font-bold text-slate-400 uppercase tracking-wider mb-1">Phần Nghe</p>
          <p className="text-2xl font-display font-extrabold text-slate-900 mb-3">
            {result.listeningCorrect}<span className="text-base font-semibold text-slate-400"> / {result.listeningTotal}</span>
          </p>
          <ShieldRow count={result.listeningShields} />
          <p className="text-xs text-slate-400 mt-2">{result.listeningShields} / 5 khiên</p>
        </div>

        <div className="bg-white border border-slate-100 rounded-2xl p-5 shadow-sm">
          <p className="text-xs font-bold text-slate-400 uppercase tracking-wider mb-1">Đọc &amp; Viết</p>
          <p className="text-2xl font-display font-extrabold text-slate-900 mb-3">
            {result.readingCorrect}<span className="text-base font-semibold text-slate-400"> / {result.readingTotal}</span>
          </p>
          <ShieldRow count={result.readingShields} />
          <p className="text-xs text-slate-400 mt-2">{result.readingShields} / 5 khiên</p>
        </div>
      </div>

      {/* ── Chi tiết từng Part ── */}
      <div className="grid grid-cols-2 gap-4 w-full">
        <div className="bg-white border border-slate-100 rounded-2xl p-5 shadow-sm">
          <p className="text-xs font-bold text-slate-400 uppercase tracking-wider mb-3">Chi tiết Nghe</p>
          {[
            { label: 'Part 1', c: result.listeningPartScores.part1Correct, t: result.listeningPartScores.part1Total },
            { label: 'Part 2', c: result.listeningPartScores.part2Correct, t: result.listeningPartScores.part2Total },
            { label: 'Part 3', c: result.listeningPartScores.part3Correct, t: result.listeningPartScores.part3Total },
            { label: 'Part 4', c: result.listeningPartScores.part4Correct, t: result.listeningPartScores.part4Total },
          ].map(({ label, c, t }) => (
            <div key={label} className="flex items-center justify-between py-1.5 border-b border-slate-100 last:border-0">
              <span className="text-sm text-slate-500">{label}</span>
              <span className={`text-sm font-bold ${c === t ? 'text-emerald-600' : 'text-slate-700'}`}>{c}/{t}</span>
            </div>
          ))}
        </div>

        <div className="bg-white border border-slate-100 rounded-2xl p-5 shadow-sm">
          <p className="text-xs font-bold text-slate-400 uppercase tracking-wider mb-3">Chi tiết Đọc</p>
          {[
            { label: 'Part 1', c: result.readingPartScores.part1Correct, t: result.readingPartScores.part1Total },
            { label: 'Part 2', c: result.readingPartScores.part2Correct, t: result.readingPartScores.part2Total },
            { label: 'Part 3', c: result.readingPartScores.part3Correct, t: result.readingPartScores.part3Total },
            { label: 'Part 4', c: result.readingPartScores.part4Correct, t: result.readingPartScores.part4Total },
            { label: 'Part 5', c: result.readingPartScores.part5Correct || 0, t: result.readingPartScores.part5Total || 0 },
          ].map(({ label, c, t }) => (
            <div key={label} className="flex items-center justify-between py-1.5 border-b border-slate-100 last:border-0">
              <span className="text-sm text-slate-500">{label}</span>
              <span className={`text-sm font-bold ${c === t ? 'text-emerald-600' : 'text-slate-700'}`}>{c}/{t}</span>
            </div>
          ))}
        </div>
      </div>

      {/* ── Từ vựng cần ôn ── */}
      {hasWrongVocab && (
        <div className="w-full bg-amber-50 border border-amber-200 rounded-2xl p-5 shadow-sm">
          <p className="text-sm font-bold text-amber-800 mb-4">
            {result.totalCorrect * 5 < result.totalQuestions
              ? 'Điểm dưới 20%. Hãy ôn lại toàn bộ từ vựng dưới đây ở cả vòng Đọc và Nghe.'
              : 'Từ vựng cần ôn lại'}
          </p>
          <div className="flex flex-col gap-3">
            {Object.entries(wrongVocabByTopic!).map(([topic, words]) => (
              <div key={topic}>
                <p className="text-xs font-bold text-amber-600 uppercase tracking-wide mb-1.5">{topic}</p>
                <div className="flex flex-wrap gap-1.5">
                  {words.map((word, i) => (
                    <span key={i} className="px-2.5 py-1 bg-white border border-amber-200 text-amber-800 text-xs font-semibold rounded-full shadow-xs">
                      {word}
                    </span>
                  ))}
                </div>
              </div>
            ))}
          </div>
          <p className="text-xs text-amber-600 mt-3">
            Xem chi tiết tiến trình ôn tập tại trang <strong>Thống kê</strong>.
          </p>
        </div>
      )}

      {/* ── Actions ── */}
      <div className="flex flex-col gap-3 w-full">
        {hasWrongVocab && (
          <div className="p-3.5 bg-slate-50 border border-slate-200 rounded-2xl flex items-start gap-2.5 text-xs text-slate-600 font-medium">
            <LockClosedIcon className="w-4 h-4 text-slate-400 shrink-0 mt-0.5" />
            <span>Hoàn thành bài luyện tập cá nhân hoá để mở khóa các bài thi tiếp theo.</span>
          </div>
        )}
        <div className="flex flex-col sm:flex-row gap-3 w-full">
          {hasWrongVocab && (
            <button
              onClick={() => { reset(); navigate('/practice/personalization?topic=ALL'); }}
              className="flex-1 py-3.5 px-6 rounded-2xl bg-primary hover:bg-primary/90 text-white font-bold shadow-sm transition-all flex items-center justify-center gap-2 cursor-pointer"
            >
              <SparklesIcon className="w-4 h-4 text-amber-300" />
              <span>Luyện tập cá nhân hoá</span>
            </button>
          )}
          <button
            onClick={() => { reset(); navigate('/exams'); }}
            className="flex-1 py-3.5 px-6 rounded-2xl border-2 border-slate-200 text-slate-700 font-bold hover:bg-slate-50 transition-colors flex items-center justify-center gap-2 cursor-pointer"
          >
            <ArrowPathIcon className="w-4 h-4" />
            <span>{hasWrongVocab ? 'Danh sách đề thi' : 'Xem đề thi khác'}</span>
          </button>
        </div>
      </div>

    </div>
  );
};
