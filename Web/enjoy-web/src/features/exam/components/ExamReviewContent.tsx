import React, { useState } from 'react';
import type {
  ExamHistoryDetail,
  ListeningPayload,
  ReadingPayload,
  PartAnswer,
  ListeningPart1Data,
  ListeningPart2Data,
  ListeningPart3Data,
  ListeningPart4Data,
  ReadingPart1Item,
  ReadingPart2Data,
  ReadingPart3Item,
  ReadingPart4Data,
  ReadingPart5Group,
} from '../types';
import {
  MusicalNoteIcon,
  BookOpenIcon,
  ChevronLeftIcon,
  ChevronRightIcon,
  CheckCircleIcon,
  XCircleIcon,
  SpeakerWaveIcon,
} from '@heroicons/react/24/solid';

const norm = (s?: string) => (s ?? '').trim().toLowerCase();

// ─── Answer badge ────────────────────────────────────────────
const CorrectBadge: React.FC<{ label: string }> = ({ label }) => (
  <span className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg bg-emerald-100 text-emerald-700 text-sm font-bold border border-emerald-200">
    <CheckCircleIcon className="w-4 h-4" />
    {label}
  </span>
);

const WrongBadge: React.FC<{ userAnswer: string; correctAnswer: string }> = ({
  userAnswer,
  correctAnswer,
}) => (
  <span className="inline-flex items-center gap-2 text-sm font-bold">
    <span className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg bg-red-100 text-red-600 border border-red-200">
      <XCircleIcon className="w-4 h-4" />
      {userAnswer || '—'}
    </span>
    <span className="text-slate-400">→</span>
    <span className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg bg-emerald-50 text-emerald-700 border border-emerald-200">
      <CheckCircleIcon className="w-4 h-4" />
      {correctAnswer}
    </span>
  </span>
);

const AudioPlayer: React.FC<{ src: string; label: string }> = ({ src, label }) => (
  <div className="flex items-center gap-3 px-4 py-3 rounded-xl bg-sky-50 border border-sky-200 mb-4">
    <SpeakerWaveIcon className="w-5 h-5 text-sky-600 shrink-0" />
    <span className="text-sm font-semibold text-sky-700 shrink-0">{label}</span>
    <audio controls className="flex-1 h-9" preload="metadata">
      <source src={src} />
    </audio>
  </div>
);

// ─── Color map for Part 4 ────────────────────────────────────
const COLOR_MAP: Record<string, string> = {
  red: '#ef4444', yellow: '#eab308', blue: '#3b82f6',
  green: '#22c55e', pink: '#ec4899', purple: '#a855f7',
  orange: '#f97316', brown: '#92400e', grey: '#6b7280',
  gray: '#6b7280', white: '#ffffff', black: '#000000',
};

// ═════════════════════════════════════════════════════════════
// LISTENING REVIEW PARTS
// ═════════════════════════════════════════════════════════════

const ReviewListeningPart1: React.FC<{
  data: ListeningPart1Data;
  answers: PartAnswer[];
}> = ({ data, answers }) => {
  const nonExample = data.coordinates.filter((c) => !c.is_example);
  return (
    <div className="flex flex-col gap-6">
      <p className="text-xs font-bold text-text-muted uppercase tracking-widest">
        LISTEN AND WRITE A NAME. THERE IS ONE EXAMPLE.
      </p>
      <AudioPlayer src={data.audio_url} label="Nghe audio Part 1" />
      <div className="relative inline-block max-w-full self-center">
        <img src={data.img_url} alt="Part 1" className="max-w-full rounded-2xl shadow-lg border-4 border-white select-none" draggable={false} />
        {data.coordinates.map((coord, idx) => {
          const cssColor = coord.is_example ? '#58cc02' : undefined;
          const nonExIdx = nonExample.findIndex((c) => c.word === coord.word);
          const userAns = !coord.is_example ? answers[nonExIdx]?.answer ?? '' : '';
          const isCorrect = !coord.is_example && norm(userAns) === norm(coord.word);
          const borderColor = coord.is_example
            ? '#58cc02'
            : isCorrect
            ? '#22c55e'
            : '#ef4444';
          return (
            <div
              key={idx}
              className="absolute rounded-lg border-2 flex items-center justify-center"
              style={{
                left: `${coord.x * 100}%`,
                top: `${coord.y * 100}%`,
                width: `${coord.width * 100}%`,
                height: `${coord.height * 100}%`,
                borderColor,
                backgroundColor: coord.is_example
                  ? 'rgba(88,204,2,0.15)'
                  : isCorrect
                  ? 'rgba(34,197,94,0.15)'
                  : 'rgba(239,68,68,0.15)',
              }}
            >
              <span
                className="text-[10px] font-bold px-1 rounded"
                style={{ color: borderColor, backgroundColor: 'rgba(255,255,255,0.85)' }}
              >
                {coord.is_example ? coord.word : isCorrect ? coord.word : `${userAns || '—'} → ${coord.word}`}
              </span>
            </div>
          );
        })}
      </div>
      <div className="flex flex-col gap-2">
        {nonExample.map((coord, i) => {
          const ua = answers[i]?.answer ?? '';
          const correct = norm(ua) === norm(coord.word);
          return (
            <div key={i} className={`flex items-center gap-3 px-4 py-2.5 rounded-xl ${correct ? 'bg-emerald-50' : 'bg-red-50'}`}>
              <span className="text-xs font-bold text-slate-400 w-6 text-center">{i + 1}</span>
              {correct ? <CorrectBadge label={coord.word} /> : <WrongBadge userAnswer={ua} correctAnswer={coord.word} />}
            </div>
          );
        })}
      </div>
    </div>
  );
};

const ReviewListeningPart2: React.FC<{
  data: ListeningPart2Data;
  answers: PartAnswer[];
}> = ({ data, answers }) => {
  const examples = data.questions.filter((q) => q.is_example);
  const actual = data.questions.filter((q) => !q.is_example);
  return (
    <div className="flex flex-col md:flex-row gap-6">
      <div className="md:w-5/12 flex flex-col gap-4">
        <p className="text-xs font-bold text-text-muted uppercase tracking-widest">
          LISTEN AND WRITE. THERE IS ONE EXAMPLE.
        </p>
        <AudioPlayer src={data.audio_url} label="Nghe audio Part 2" />
        {data.img_url && <img src={data.img_url} alt="Part 2" className="w-full rounded-2xl shadow border border-border" />}
        {examples.map((ex, i) => (
          <div key={i} className="bg-gray-50 border border-border rounded-2xl p-4">
            <p className="text-xs font-bold text-text-muted mb-2">Example:</p>
            <p className="text-sm text-text-main">{ex.question.replace('[keyword]', ex.keyword)}</p>
            <span className="text-sm font-bold text-[#58cc02]">{ex.keyword}</span>
          </div>
        ))}
      </div>
      <div className="flex-1 flex flex-col gap-3">
        {actual.map((q, idx) => {
          const ua = answers[idx]?.answer ?? '';
          const correct = norm(ua) === norm(q.keyword);
          return (
            <div key={idx} className={`border rounded-2xl p-4 shadow-sm ${correct ? 'bg-emerald-50/50 border-emerald-200' : 'bg-red-50/50 border-red-200'}`}>
              <div className="flex items-start gap-3">
                <span className="text-primary font-bold text-sm mt-0.5">{idx + 1}.</span>
                <div className="flex-1">
                  <p className="text-sm text-text-main mb-2">{q.question}</p>
                  {q.answer_format && (
                    <p className="text-sm text-slate-500 mb-2 italic">{q.answer_format}</p>
                  )}
                  {correct ? <CorrectBadge label={q.keyword} /> : <WrongBadge userAnswer={ua} correctAnswer={q.keyword} />}
                </div>
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
};

const ReviewListeningPart3: React.FC<{
  data: ListeningPart3Data;
  answers: PartAnswer[];
}> = ({ data, answers }) => {
  const examples = data.questions.filter((q) => q.is_example);
  const actual = data.questions.filter((q) => !q.is_example);
  const labels = ['A', 'B', 'C'];
  return (
    <div className="flex flex-col gap-6">
      <p className="text-xs font-bold text-text-muted uppercase tracking-widest">
        LISTEN AND TICK THE BOX. THERE IS ONE EXAMPLE.
      </p>
      <AudioPlayer src={data.audio_url} label="Nghe audio Part 3" />
      {examples.map((ex, i) => (
        <div key={i} className="bg-gray-50 border border-border rounded-2xl p-4">
          <p className="text-xs font-bold text-text-muted mb-2">Example:</p>
          <p className="text-sm text-text-main mb-3">{ex.question}</p>
          <div className="flex gap-3">
            {ex.img_urls.map((url, j) => (
              <div key={j} className={`relative rounded-xl overflow-hidden border-2 ${labels[j] === ex.answer ? 'border-[#58cc02] ring-2 ring-[#58cc02]/30' : 'border-transparent'}`}>
                <img src={url} alt={labels[j]} className="w-24 h-24 object-cover" />
                <span className="absolute top-1 left-1 text-xs font-bold bg-white/90 px-1.5 rounded">{labels[j]}</span>
              </div>
            ))}
          </div>
        </div>
      ))}
      <div className="flex flex-col gap-4">
        {actual.map((q, idx) => {
          const ua = answers[idx]?.answer ?? '';
          const correct = norm(ua) === norm(q.answer);
          return (
            <div key={idx} className={`border rounded-2xl p-4 shadow-sm ${correct ? 'bg-emerald-50/50 border-emerald-200' : 'bg-red-50/50 border-red-200'}`}>
              <div className="flex items-start gap-3 mb-3">
                <span className="text-primary font-bold text-sm mt-0.5">{idx + 1}.</span>
                <p className="text-sm text-text-main">{q.question}</p>
              </div>
              <div className="flex gap-3 ml-6">
                {q.img_urls.map((url, j) => {
                  const label = labels[j];
                  const isUserAnswer = norm(ua) === norm(label);
                  const isCorrectAnswer = norm(q.answer) === norm(label);
                  let borderClass = 'border-transparent';
                  if (isCorrectAnswer && isUserAnswer) borderClass = 'border-emerald-500 ring-2 ring-emerald-500/30';
                  else if (isCorrectAnswer) borderClass = 'border-emerald-500 ring-2 ring-emerald-500/30';
                  else if (isUserAnswer) borderClass = 'border-red-500 ring-2 ring-red-500/30';
                  return (
                    <div key={j} className={`relative rounded-xl overflow-hidden border-3 ${borderClass}`}>
                      <img src={url} alt={label} className="w-24 h-24 object-cover" />
                      <span className="absolute top-1 left-1 text-xs font-bold bg-white/90 px-1.5 rounded">{label}</span>
                      {isCorrectAnswer && (
                        <CheckCircleIcon className="absolute top-1 right-1 w-5 h-5 text-emerald-500 drop-shadow" />
                      )}
                      {isUserAnswer && !isCorrectAnswer && (
                        <XCircleIcon className="absolute top-1 right-1 w-5 h-5 text-red-500 drop-shadow" />
                      )}
                    </div>
                  );
                })}
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
};

const ReviewListeningPart4: React.FC<{
  data: ListeningPart4Data;
  answers: PartAnswer[];
}> = ({ data, answers }) => {
  const nonExample = data.coordinates.filter((c) => !c.is_example);
  return (
    <div className="flex flex-col gap-6">
      <p className="text-xs font-bold text-text-muted uppercase tracking-widest">
        LISTEN AND COLOUR. THERE IS ONE EXAMPLE.
      </p>
      <AudioPlayer src={data.audio_url} label="Nghe audio Part 4" />
      {/* Color palette reference */}
      <div className="flex flex-wrap gap-3">
        {data.coordinates.map((coord, idx) => {
          const cssColor = COLOR_MAP[coord.word.toLowerCase()] || '#ccc';
          return (
            <div key={idx} className={`flex flex-col items-center gap-1 ${coord.is_example ? 'opacity-50' : ''}`}>
              <div className="w-10 h-10 rounded-xl border-2 border-white shadow-md" style={{ backgroundColor: cssColor }} />
              <span className="text-xs font-semibold text-text-muted">{coord.word}</span>
            </div>
          );
        })}
      </div>
      {/* Image with zones */}
      <div className="relative inline-block max-w-full self-center">
        <img src={data.img_url} alt="Part 4" className="max-w-full rounded-2xl shadow-lg border-4 border-white select-none" draggable={false} />
        {data.coordinates.map((coord, idx) => {
          const nonExIdx = nonExample.findIndex((c) => c.word === coord.word);
          const correctCss = COLOR_MAP[coord.word.toLowerCase()] || '#ccc';
          if (coord.is_example) {
            return (
              <div key={idx} className="absolute rounded-lg border-2 border-[#58cc02] pointer-events-none" style={{
                left: `${coord.x * 100}%`, top: `${coord.y * 100}%`,
                width: `${coord.width * 100}%`, height: `${coord.height * 100}%`,
                backgroundColor: correctCss, opacity: 0.7,
              }} />
            );
          }
          const userAns = answers[nonExIdx]?.answer ?? '';
          const isCorrect = norm(userAns) === norm(coord.word);
          const userCss = userAns ? (COLOR_MAP[userAns.toLowerCase()] || '#ccc') : undefined;
          return (
            <div key={idx} className="absolute rounded-lg border-2" style={{
              left: `${coord.x * 100}%`, top: `${coord.y * 100}%`,
              width: `${coord.width * 100}%`, height: `${coord.height * 100}%`,
              borderColor: isCorrect ? '#22c55e' : '#ef4444',
              backgroundColor: isCorrect ? `${correctCss}99` : `${userCss || '#ffffff'}66`,
            }}>
              {!isCorrect && (
                <div className="absolute -bottom-5 left-1/2 -translate-x-1/2 text-[9px] font-bold whitespace-nowrap bg-white/90 px-1 rounded shadow">
                  <span className="text-red-500">{userAns || '—'}</span>
                  <span className="text-slate-400 mx-0.5">→</span>
                  <span className="text-emerald-600">{coord.word}</span>
                </div>
              )}
            </div>
          );
        })}
      </div>
      <div className="flex flex-col gap-2">
        {nonExample.map((coord, i) => {
          const ua = answers[i]?.answer ?? '';
          const correct = norm(ua) === norm(coord.word);
          return (
            <div key={i} className={`flex items-center gap-3 px-4 py-2.5 rounded-xl ${correct ? 'bg-emerald-50' : 'bg-red-50'}`}>
              <span className="text-xs font-bold text-slate-400 w-6 text-center">{i + 1}</span>
              <div className="w-6 h-6 rounded-lg border" style={{ backgroundColor: COLOR_MAP[coord.word.toLowerCase()] || '#ccc' }} />
              {correct ? <CorrectBadge label={coord.word} /> : <WrongBadge userAnswer={ua} correctAnswer={coord.word} />}
            </div>
          );
        })}
      </div>
    </div>
  );
};

// ═════════════════════════════════════════════════════════════
// READING REVIEW PARTS
// ═════════════════════════════════════════════════════════════

const ReviewReadingPart1: React.FC<{
  data: ReadingPart1Item[];
  answers: PartAnswer[];
}> = ({ data, answers }) => {
  const examples = data.filter((q) => q.is_example);
  const actual = data.filter((q) => !q.is_example);
  return (
    <div className="flex flex-col md:flex-row gap-6">
      <div className="md:w-5/12 flex flex-col gap-4">
        <p className="text-xs font-bold text-text-muted uppercase tracking-widest">
          LOOK AND READ. TICK THE BOX. THERE ARE TWO EXAMPLES.
        </p>
        {examples.map((ex, i) => (
          <div key={i} className="bg-gray-50 border border-border rounded-2xl p-4">
            <p className="text-xs font-bold text-text-muted mb-2">Example {i + 1}:</p>
            <div className="flex gap-3 items-start">
              <img src={ex.img_url} alt="" className="w-16 h-16 object-cover rounded-xl flex-shrink-0" />
              <div className="flex-1">
                <p className="text-sm text-text-main mb-2">{ex.question}</p>
                <div className="flex gap-3">
                  {(['right', 'wrong'] as const).map((opt) => (
                    <span key={opt} className={`flex items-center gap-1.5 text-xs font-semibold px-2 py-1 rounded-lg ${ex.status === opt ? 'bg-[#58cc02]/20 text-[#58cc02]' : 'text-text-muted'}`}>
                      <div className={`w-4 h-4 rounded-full border-2 flex items-center justify-center ${ex.status === opt ? 'border-[#58cc02] bg-[#58cc02]' : 'border-gray-300'}`}>
                        {ex.status === opt && <div className="w-1.5 h-1.5 rounded-full bg-white" />}
                      </div>
                      {opt === 'right' ? 'A. Right' : 'B. Wrong'}
                    </span>
                  ))}
                </div>
              </div>
            </div>
          </div>
        ))}
      </div>
      <div className="flex-1 flex flex-col gap-4">
        {actual.map((q, idx) => {
          const ua = answers[idx]?.answer ?? '';
          const correct = norm(ua) === norm(q.status);
          return (
            <div key={idx} className={`border rounded-2xl p-4 shadow-sm ${correct ? 'bg-emerald-50/50 border-emerald-200' : 'bg-red-50/50 border-red-200'}`}>
              <div className="flex gap-3 items-start">
                <span className="text-primary font-bold text-sm mt-0.5">{idx + 1}.</span>
                <img src={q.img_url} alt="" className="w-16 h-16 object-cover rounded-xl flex-shrink-0" />
                <div className="flex-1">
                  <p className="text-sm text-text-main mb-3">{q.question}</p>
                  <div className="flex gap-3">
                    {(['right', 'wrong'] as const).map((opt) => {
                      const isUser = norm(ua) === norm(opt);
                      const isCorrectOpt = norm(q.status) === norm(opt);
                      let cls = 'border-border text-text-muted';
                      if (isCorrectOpt && isUser) cls = 'border-emerald-500 bg-emerald-100 text-emerald-700';
                      else if (isCorrectOpt) cls = 'border-emerald-500 bg-emerald-50 text-emerald-600';
                      else if (isUser) cls = 'border-red-400 bg-red-100 text-red-600';
                      return (
                        <span key={opt} className={`flex items-center gap-1.5 text-xs font-semibold px-3 py-2 rounded-xl border-2 ${cls}`}>
                          <div className={`w-4 h-4 rounded-full border-2 flex items-center justify-center ${
                            isCorrectOpt ? 'border-emerald-500 bg-emerald-500' : isUser ? 'border-red-400 bg-red-400' : 'border-gray-300'
                          }`}>
                            {(isUser || isCorrectOpt) && <div className="w-1.5 h-1.5 rounded-full bg-white" />}
                          </div>
                          {opt === 'right' ? 'A. Right' : 'B. Wrong'}
                          {isCorrectOpt && <CheckCircleIcon className="w-4 h-4 text-emerald-500 ml-1" />}
                          {isUser && !isCorrectOpt && <XCircleIcon className="w-4 h-4 text-red-400 ml-1" />}
                        </span>
                      );
                    })}
                  </div>
                </div>
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
};

const ReviewReadingPart2: React.FC<{
  data: ReadingPart2Data;
  answers: PartAnswer[];
}> = ({ data, answers }) => {
  const examples = data.questions.filter((q) => q.is_example);
  const actual = data.questions.filter((q) => !q.is_example);
  return (
    <div className="flex flex-col md:flex-row gap-6">
      <div className="md:w-5/12 flex flex-col gap-4">
        <p className="text-xs font-bold text-text-muted uppercase tracking-widest">
          LOOK AND READ. WRITE YES OR NO.
        </p>
        {data.img_url && <img src={data.img_url} alt="Reading Part 2" className="w-full rounded-2xl shadow border border-border" />}
        {examples.length > 0 && (
          <div className="bg-gray-50 border border-border rounded-2xl p-4">
            <p className="text-xs font-bold text-text-muted mb-2">Examples:</p>
            {examples.map((ex, i) => (
              <div key={i} className="flex items-center gap-2 text-sm mb-1.5">
                <span className="text-text-muted flex-1">{ex.question}</span>
                <span className="font-bold text-[#58cc02] min-w-[30px]">{ex.status}</span>
              </div>
            ))}
          </div>
        )}
      </div>
      <div className="flex-1 flex flex-col gap-3">
        {actual.map((q, idx) => {
          const ua = answers[idx]?.answer ?? '';
          const correct = norm(ua) === norm(q.status);
          return (
            <div key={idx} className={`border rounded-2xl p-4 shadow-sm ${correct ? 'bg-emerald-50/50 border-emerald-200' : 'bg-red-50/50 border-red-200'}`}>
              <div className="flex items-center gap-3">
                <span className="text-primary font-bold text-sm">{idx + 1}.</span>
                <p className="text-sm text-text-main flex-1">{q.question}</p>
                {correct ? <CorrectBadge label={ua} /> : <WrongBadge userAnswer={ua} correctAnswer={q.status} />}
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
};

const ReviewReadingPart3: React.FC<{
  data: ReadingPart3Item[];
  answers: PartAnswer[];
}> = ({ data, answers }) => {
  const example = data.find((q) => q.is_example);
  const actual = data.filter((q) => !q.is_example);
  return (
    <div className="flex flex-col md:flex-row gap-6">
      <div className="md:w-5/12 flex flex-col gap-4">
        <p className="text-xs font-bold text-text-muted uppercase tracking-widest">
          LOOK AT THE PICTURES. LOOK AT THE LETTERS. ARRANGE THE LETTERS TO MAKE A WORD.
        </p>
        {example && (
          <div className="bg-gray-50 border border-border rounded-2xl p-4">
            <p className="text-xs font-bold text-text-muted mb-3">Example:</p>
            <div className="flex items-center gap-3">
              <img src={example.img_url} alt={example.word} className="w-20 h-20 object-cover rounded-xl flex-shrink-0" />
              <div className="border-b-2 border-[#58cc02] text-[#58cc02] font-bold text-sm pb-1">{example.word}</div>
            </div>
          </div>
        )}
      </div>
      <div className="flex-1 flex flex-col gap-3">
        {actual.map((q, idx) => {
          const ua = answers[idx]?.answer ?? '';
          const correct = norm(ua) === norm(q.word);
          return (
            <div key={idx} className={`border rounded-2xl p-4 shadow-sm ${correct ? 'bg-emerald-50/50 border-emerald-200' : 'bg-red-50/50 border-red-200'}`}>
              <div className="flex items-center gap-3">
                <span className="text-primary font-bold text-sm">{idx + 1}.</span>
                <img src={q.img_url} alt="" className="w-16 h-16 object-cover rounded-xl flex-shrink-0" />
                <div className="flex-1">
                  {correct ? <CorrectBadge label={q.word} /> : <WrongBadge userAnswer={ua} correctAnswer={q.word} />}
                </div>
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
};

const ReviewReadingPart4: React.FC<{
  data: ReadingPart4Data;
  answers: PartAnswer[];
}> = ({ data, answers }) => {
  const correctMap = new Map(data.answers.map((a) => [a.position, a.word]));
  const userMap = new Map(answers.map((a) => [a.position!, a.answer]));

  const renderText = () => {
    const parts = data.text.split(/(\(\d+\))/g);
    return parts.map((part, i) => {
      const match = part.match(/^\((\d+)\)$/);
      if (match) {
        const pos = parseInt(match[1]);
        const correctWord = correctMap.get(pos) || '';
        const userWord = userMap.get(pos) || '';
        const isCorrect = norm(userWord) === norm(correctWord);
        return (
          <span key={i} className="inline-flex items-baseline gap-1 mx-1">
            <span className="text-primary font-bold text-sm">({pos})</span>
            <span className={`inline-block border-b-2 px-1 text-sm font-bold min-w-[80px] ${
              isCorrect ? 'border-emerald-500 text-emerald-700 bg-emerald-50' : 'border-red-400 text-red-600 bg-red-50'
            }`}>
              {userWord || '—'}
            </span>
            {!isCorrect && (
              <span className="text-emerald-600 font-bold text-xs bg-emerald-50 px-1 rounded">→ {correctWord}</span>
            )}
          </span>
        );
      }
      return <span key={i}>{part}</span>;
    });
  };

  return (
    <div className="flex flex-col md:flex-row gap-6">
      <div className="md:w-5/12 flex flex-col gap-4">
        <p className="text-xs font-bold text-text-muted uppercase tracking-widest">
          READ THIS. CHOOSE A WORD FROM THE BOX. WRITE THE CORRECT WORD NEXT TO NUMBERS 1–5.
        </p>
        <div className="bg-surface rounded-2xl border border-border p-4">
          <p className="text-xs font-bold text-text-muted mb-3">Word Bank:</p>
          <div className="grid grid-cols-2 gap-3">
            {data.options.map((opt, i) => (
              <div key={i} className="flex flex-col items-center gap-1.5 p-2 rounded-xl border border-border bg-white">
                <img src={opt.img_url} alt={opt.word} className="w-full aspect-square object-cover rounded-lg" />
                <span className="text-sm font-bold text-text-main">{opt.word}</span>
              </div>
            ))}
          </div>
        </div>
      </div>
      <div className="flex-1">
        <div className="bg-white border border-border rounded-2xl p-6 shadow-sm">
          <p className="text-sm leading-loose text-text-main">{renderText()}</p>
        </div>
      </div>
    </div>
  );
};

const ReviewReadingPart5: React.FC<{
  data: ReadingPart5Group[];
  answers: PartAnswer[];
}> = ({ data, answers }) => {
  let questionCounter = 0;
  return (
    <div>
      <p className="text-xs font-bold text-text-muted uppercase tracking-widest mb-6">
        LOOK AT THE PICTURES AND READ THE QUESTIONS. WRITE ONE-WORD ANSWERS.
      </p>
      <div className="flex flex-col gap-8">
        {data.map((group, gi) => {
          const examples = group.questions.filter((q) => q.is_example);
          const actual = group.questions.filter((q) => !q.is_example);
          return (
            <div key={gi} className="flex flex-col md:flex-row gap-5">
              <div className="md:w-5/12 flex flex-col gap-3">
                <img src={group.img_url} alt={`Group ${gi + 1}`} className="w-full rounded-2xl shadow border border-border" />
                {gi === 0 && examples.length > 0 && (
                  <div className="bg-gray-50 border border-border rounded-xl p-3">
                    <p className="text-xs font-bold text-text-muted mb-2">Examples:</p>
                    {examples.map((ex, i) => (
                      <div key={i} className="text-sm mb-2">
                        <div className="text-text-muted mb-1">{ex.question}</div>
                        <span className="font-bold text-[#58cc02]">{ex.keyword}</span>
                      </div>
                    ))}
                  </div>
                )}
              </div>
              <div className="flex-1 flex flex-col gap-3">
                {actual.map((q, qi) => {
                  const realQIdx = group.questions.indexOf(q);
                  questionCounter++;
                  const userAns = answers.find(
                    (a) => a.groupIndex === gi && a.questionIndex === realQIdx
                  );
                  const ua = userAns?.answer ?? '';
                  const correctWord = q.keyword ?? '';
                  const isCorrect = norm(ua) === norm(correctWord);
                  return (
                    <div key={qi} className={`border rounded-2xl p-4 shadow-sm ${isCorrect ? 'bg-emerald-50/50 border-emerald-200' : 'bg-red-50/50 border-red-200'}`}>
                      <div className="flex items-start gap-3">
                        <span className="text-primary font-bold text-sm min-w-[24px] mt-1">{questionCounter}.</span>
                        <div className="flex-1">
                          <p className="text-sm text-text-main mb-2">{q.question}</p>
                          {q.answer_format ? (
                            <div className="flex items-end flex-wrap text-sm font-semibold text-gray-700">
                              {q.answer_format.split('[keyword]').map((part, i, arr) => (
                                <React.Fragment key={i}>
                                  <span className="leading-7">{part}</span>
                                  {i < arr.length - 1 && (
                                    isCorrect
                                      ? <span className="mx-1 px-2 border-b-2 border-emerald-500 text-emerald-700 font-bold">{ua}</span>
                                      : <span className="mx-1">
                                          <span className="px-2 border-b-2 border-red-400 text-red-600 font-bold line-through">{ua || '—'}</span>
                                          <span className="ml-1 px-2 border-b-2 border-emerald-500 text-emerald-700 font-bold">{correctWord}</span>
                                        </span>
                                  )}
                                </React.Fragment>
                              ))}
                            </div>
                          ) : (
                            isCorrect ? <CorrectBadge label={ua} /> : <WrongBadge userAnswer={ua} correctAnswer={correctWord} />
                          )}
                        </div>
                      </div>
                    </div>
                  );
                })}
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
};

// ═════════════════════════════════════════════════════════════
// MAIN REVIEW CONTENT COMPONENT
// ═════════════════════════════════════════════════════════════

interface ExamReviewContentProps {
  detail: ExamHistoryDetail;
}

type SectionTab = 'listening' | 'reading';

export const ExamReviewContent: React.FC<ExamReviewContentProps> = ({ detail }) => {
  const [tab, setTab] = useState<SectionTab>('listening');
  const [listeningPart, setListeningPart] = useState(0);
  const [readingPart, setReadingPart] = useState(0);

  const lis = detail.listeningPayload;
  const read = detail.readingPayload;
  const userAns = detail.answersPayload;

  const listeningParts = [
    { label: 'Part 1', node: <ReviewListeningPart1 data={lis.part1} answers={userAns.listening.part1 || []} /> },
    { label: 'Part 2', node: <ReviewListeningPart2 data={lis.part2} answers={userAns.listening.part2 || []} /> },
    { label: 'Part 3', node: <ReviewListeningPart3 data={lis.part3} answers={userAns.listening.part3 || []} /> },
    { label: 'Part 4', node: <ReviewListeningPart4 data={lis.part4} answers={userAns.listening.part4 || []} /> },
  ];

  const readingParts = [
    { label: 'Part 1', node: <ReviewReadingPart1 data={read.part1} answers={userAns.reading.part1 || []} /> },
    { label: 'Part 2', node: <ReviewReadingPart2 data={read.part2} answers={userAns.reading.part2 || []} /> },
    { label: 'Part 3', node: <ReviewReadingPart3 data={read.part3} answers={userAns.reading.part3 || []} /> },
    { label: 'Part 4', node: <ReviewReadingPart4 data={read.part4} answers={userAns.reading.part4 || []} /> },
    { label: 'Part 5', node: <ReviewReadingPart5 data={read.part5} answers={userAns.reading.part5 || []} /> },
  ];

  const currentParts = tab === 'listening' ? listeningParts : readingParts;
  const currentIdx = tab === 'listening' ? listeningPart : readingPart;
  const setCurrentIdx = tab === 'listening' ? setListeningPart : setReadingPart;
  const maxIdx = currentParts.length - 1;

  return (
    <div className="flex flex-col gap-4">
      {/* Section tabs */}
      <div className="flex gap-2">
        <button
          onClick={() => setTab('listening')}
          className={`flex items-center gap-2 px-4 py-2.5 rounded-xl text-sm font-bold transition-all ${
            tab === 'listening'
              ? 'bg-emerald-600 text-white shadow-md shadow-emerald-600/30'
              : 'bg-slate-100 text-slate-600 hover:bg-slate-200'
          }`}
        >
          <MusicalNoteIcon className="w-4 h-4" />
          Listening
        </button>
        <button
          onClick={() => setTab('reading')}
          className={`flex items-center gap-2 px-4 py-2.5 rounded-xl text-sm font-bold transition-all ${
            tab === 'reading'
              ? 'bg-sky-600 text-white shadow-md shadow-sky-600/30'
              : 'bg-slate-100 text-slate-600 hover:bg-slate-200'
          }`}
        >
          <BookOpenIcon className="w-4 h-4" />
          Reading
        </button>
      </div>

      {/* Part navigation pills */}
      <div className="flex gap-1.5">
        {currentParts.map((p, i) => (
          <button
            key={i}
            onClick={() => setCurrentIdx(i)}
            className={`px-3 py-1.5 rounded-lg text-xs font-bold transition-all ${
              currentIdx === i
                ? tab === 'listening'
                  ? 'bg-emerald-100 text-emerald-700 ring-1 ring-emerald-300'
                  : 'bg-sky-100 text-sky-700 ring-1 ring-sky-300'
                : 'bg-slate-50 text-slate-500 hover:bg-slate-100'
            }`}
          >
            {p.label}
          </button>
        ))}
      </div>

      {/* Part content */}
      <div className="mt-2">
        {currentParts[currentIdx].node}
      </div>

      {/* Bottom navigation */}
      <div className="flex items-center justify-between pt-4 border-t border-slate-100">
        <button
          onClick={() => setCurrentIdx(Math.max(0, currentIdx - 1))}
          disabled={currentIdx === 0}
          className="flex items-center gap-1 px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-slate-100 transition-colors disabled:opacity-30 disabled:pointer-events-none"
        >
          <ChevronLeftIcon className="w-4 h-4" />
          Part trước
        </button>
        <span className="text-xs text-slate-400 font-semibold">
          {currentIdx + 1} / {currentParts.length}
        </span>
        <button
          onClick={() => setCurrentIdx(Math.min(maxIdx, currentIdx + 1))}
          disabled={currentIdx === maxIdx}
          className="flex items-center gap-1 px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-slate-100 transition-colors disabled:opacity-30 disabled:pointer-events-none"
        >
          Part sau
          <ChevronRightIcon className="w-4 h-4" />
        </button>
      </div>
    </div>
  );
};
