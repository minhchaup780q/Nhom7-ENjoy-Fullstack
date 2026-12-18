import { useEffect, useRef, useState } from 'react';
import { ArrowPathIcon, CheckIcon, SpeakerWaveIcon, TrophyIcon, XMarkIcon } from '@heroicons/react/24/outline';
import { wordKey } from './examples';
import type { NotebookWord } from './useNotebook';
import { FlipCard } from './FlipCard';
import './review.css';

interface ReviewProps {
  words: NotebookWord[];
  first?: NotebookWord;
  busy: boolean;
  error: string;
  speak: (text: string) => void;
  speechError: boolean;
  update: (item: NotebookWord) => Promise<boolean>;
  close: () => void;
}

function shuffled(words: NotebookWord[]) {
  const deck = [...words];
  for (let i = deck.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [deck[i], deck[j]] = [deck[j], deck[i]];
  }
  return deck;
}

const action = 'inline-flex justify-center items-center gap-2 rounded-xl px-4 py-3 text-sm font-bold cursor-pointer disabled:opacity-50';
const primary = action + ' bg-sky-600 hover:bg-sky-700 text-white';
const secondary = action + ' bg-slate-100 hover:bg-slate-200 text-slate-700';
const normalize = (s: string) => wordKey(s).replace(/[‘’]/g, "'");

export function ReviewCards({ words, first, busy, error, speak, speechError, update, close }: ReviewProps) {
  const dialog = useRef<HTMLDialogElement>(null);
  const [deck, setDeck] = useState(() =>
    first ? [first, ...shuffled(words.filter(item => item.id !== first.id))] : shuffled(words)
  );
  const [index, setIndex] = useState(0);
  const [missed, setMissed] = useState<NotebookWord[]>([]);
  const [spelling, setSpelling] = useState(false);
  const [answer, setAnswer] = useState('');
  const [revealed, setRevealed] = useState(false);
  const current = deck[index];
  const correct = current && normalize(answer) === normalize(current.word);
  const input = useRef<HTMLInputElement>(null);

  useEffect(() => {
    const modal = dialog.current!;
    modal.showModal();
    return () => {
      modal.close();
      window.speechSynthesis?.cancel();
    };
  }, []);

  useEffect(() => {
    if (spelling && !revealed) input.current?.focus();
  }, [index, spelling, revealed]);

  function resetCard() {
    window.speechSynthesis?.cancel();
    setAnswer('');
    setRevealed(false);
  }

  function restart(items: NotebookWord[]) {
    resetCard();
    setDeck(shuffled(items));
    setIndex(0);
    setMissed([]);
  }

  async function grade(needsReview: boolean) {
    if (busy || !revealed) return;
    const next = { ...current, needsReview };
    if (current.needsReview !== needsReview && !(await update(next))) return;
    if (needsReview) setMissed(prev => [...prev, next]);
    setDeck(prev => prev.map((word, i) => i === index ? next : word));
    resetCard();
    setIndex(i => i + 1);
  }

  function cardContent(showAnswer: boolean) {
    return (
      <div className="text-center p-5 sm:p-7 flex flex-col justify-center items-center min-h-60 gap-4">
        <button type="button" className="p-3 rounded-full text-sky-700 bg-white ring-1 ring-sky-100 shadow-sm cursor-pointer hover:bg-sky-100" aria-label="Nghe từ" onClick={() => speak(current.word)}>
          <SpeakerWaveIcon className="size-6" />
        </button>
        {spelling && !showAnswer ? (
          <form className="w-full space-y-4" onSubmit={e => { e.preventDefault(); if (answer.trim()) setRevealed(true); }}>
            <label className="block text-sm font-semibold text-slate-600">Nghe và viết lại từ tiếng Anh
              <input ref={input} className="block w-full rounded-xl bg-white border border-slate-200 mt-3 px-3 py-3 text-center text-lg focus:ring-2 focus:ring-sky-300 outline-none" autoComplete="off" spellCheck={false} autoCapitalize="none" maxLength={100} value={answer} onChange={e => setAnswer(e.target.value)} />
            </label>
            <button disabled={!answer.trim()} className={primary}>Kiểm tra</button>
          </form>
        ) : (
          <div className="w-full break-words space-y-3" aria-live="polite">
            {spelling && <p className={`text-sm font-bold ${correct ? 'text-emerald-700' : 'text-amber-700'}`}>
              {correct ? 'Chính xác!' : answer.trim() ? 'Bạn đã viết “' + answer.trim() + '”' : 'Cùng ôn lại từ này nhé!'}
            </p>}
            <p lang="en" className="text-3xl sm:text-4xl font-display font-extrabold text-sky-800">{current.word}</p>
            {showAnswer ? <>
              <p className="font-bold text-lg">{current.translation || 'Chưa có nghĩa tiếng Việt'}</p>
              {current.example && (
                <button type="button" onClick={() => speak(current.example)} lang="en" className="text-sm text-slate-600 hover:text-sky-700 cursor-pointer">
                  {current.example} <SpeakerWaveIcon className="inline size-4 text-sky-600" />
                </button>
              )}
            </> : <p className="text-slate-500 text-sm">Từ này có nghĩa là gì?</p>}
          </div>
        )}
      </div>
    );
  }

  return (
    <dialog ref={dialog} aria-label="Ôn tập sổ tay" onCancel={e => { e.preventDefault(); if (!busy) close(); }}
      className="m-auto w-[min(34rem,94vw)] max-h-[92dvh] rounded-3xl p-5 sm:p-7 text-slate-800 shadow-xl backdrop:bg-slate-900/45">
      <header className="flex items-center justify-between gap-3 mb-3">
        <h2 className="font-display font-extrabold text-lg">Ôn tập sổ tay</h2>
        <span className="ml-auto font-bold text-sm text-sky-700" aria-live="polite">
          {current ? `Thẻ ${index + 1} / ${deck.length}` : 'Hoàn thành'}
        </span>
        <button type="button" aria-label="Đóng ôn tập" className="p-2 rounded-full hover:bg-slate-100 cursor-pointer" disabled={busy} onClick={close}>
          <XMarkIcon className="size-5" />
        </button>
      </header>
      <progress className="block w-full h-2 rounded-full overflow-hidden accent-sky-500" value={index} max={deck.length} aria-label="Số thẻ đã ôn" />
      {current ? (
        <div className="mt-5 space-y-4">
          <div className="grid grid-cols-2 rounded-xl bg-slate-100 p-1">
            {['Lật thẻ', 'Nghe và viết'].map((label, i) => (
              <button key={label} type="button" aria-pressed={spelling === !!i} disabled={busy || revealed}
                className="rounded-lg py-2 font-bold text-sm text-slate-500 aria-pressed:text-sky-700 aria-pressed:bg-white aria-pressed:shadow-xs enabled:cursor-pointer"
                onClick={() => { resetCard(); setSpelling(!!i); }}>{label}</button>
            ))}
          </div>
          {spelling ? (
            <div className="rounded-2xl border border-sky-100 bg-linear-to-b from-sky-50 to-white">
              {cardContent(revealed)}
            </div>
          ) : (
            <FlipCard key={index} front={cardContent(false)} back={cardContent(true)}
              revealed={revealed} disabled={busy} onFlip={setRevealed} />
          )}
          {speechError && <p role="alert" className="text-amber-700 text-sm">Không phát được âm thanh. Hãy dùng chế độ Lật thẻ.</p>}
          {error && <p role="alert" className="text-rose-700 text-sm">{error}</p>}
          {!revealed && !spelling ? (
            <p className="flex h-11 items-center justify-center gap-2 text-sm font-medium text-slate-500">
              <span aria-hidden="true">↔</span> Kéo ngang hoặc chạm để lật thẻ
            </p>
          ) : !revealed ? (
            <button className={secondary + ' w-full'} onClick={() => { setAnswer(''); setRevealed(true); }}>
              Chưa nhớ, xem đáp án
            </button>
          ) : spelling ? (
            <button className={primary + ' w-full'} disabled={busy} onClick={() => void grade(!correct)}>
              {correct ? 'Đã nhớ' : 'Cần ôn lại'} · {index + 1 === deck.length ? 'Xem kết quả' : 'Thẻ tiếp theo'}
            </button>
          ) : (
            <div className="grid grid-cols-2 gap-3">
              <button className={action + ' bg-amber-50 hover:bg-amber-100 text-amber-800'} disabled={busy} onClick={() => void grade(true)}>
                <ArrowPathIcon className="size-4" /> Chưa nhớ
              </button>
              <button className={action + ' bg-emerald-600 hover:bg-emerald-700 text-white'} disabled={busy} onClick={() => void grade(false)}>
                <CheckIcon className="size-5" /> Đã nhớ
              </button>
            </div>
          )}
        </div>
      ) : (
        <section className="pt-7 space-y-4 text-center">
          <TrophyIcon className="size-14 mx-auto text-amber-500" />
          <h3 className="font-display text-2xl font-extrabold">Bạn đã nhớ {deck.length - missed.length}/{deck.length} từ</h3>
          <div className="flex flex-wrap gap-2 justify-center">
            {missed.length > 0 && <button className={primary} onClick={() => restart(missed)}>Ôn lại {missed.length} từ chưa nhớ</button>}
            <button className={secondary} onClick={() => restart(deck)}>Ôn lại cả lượt</button>
            <button className={secondary} onClick={close}>Về sổ tay</button>
          </div>
        </section>
      )}
    </dialog>
  );
}
