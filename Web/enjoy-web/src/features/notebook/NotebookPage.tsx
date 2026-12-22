import { useEffect, useRef, useState } from 'react';
import { Link, useSearchParams } from 'react-router-dom';
import { BookmarkIcon, HeartIcon } from '@heroicons/react/24/solid';
import { BookOpenIcon, EllipsisHorizontalIcon, MagnifyingGlassIcon, PlusIcon, TrashIcon, XMarkIcon } from '@heroicons/react/24/outline';
import { exampleFor, wordKey } from './examples';
import { useNotebook, type NotebookWord } from './useNotebook';
import { WordTags } from './WordTags';
import { ReviewCards } from './ReviewCards';

const filters = [
  { id: 'all', label: 'Tất cả' },
  { id: 'favorite', label: 'Yêu thích' },
  { id: 'needsReview', label: 'Chưa nhớ' },
] as const;
const blank: NotebookWord = { word: '', translation: '', example: '', favorite: false, needsReview: false };
const primary = 'inline-flex items-center justify-center gap-1.5 rounded-xl px-4 py-2.5 text-sm font-bold bg-sky-600 text-white hover:bg-sky-700 disabled:opacity-50 cursor-pointer';
const field = 'w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 focus:outline-none focus:ring-2 focus:ring-sky-300 font-normal';
const icon = 'p-2 text-slate-500 rounded-xl hover:bg-slate-100 cursor-pointer';
const searchable = (s: string) => wordKey(s).normalize('NFD').replace(/\p{M}/gu, '').replace(/đ/g, 'd');

export function NotebookPage() {
  const { entries, loading, busy, error, reload, update, loadFailed } = useNotebook();
  const [params, setParams] = useSearchParams();
  const filter = filters.find(f => f.id === params.get('filter'))?.id ?? 'all';
  const [query, setQuery] = useState('');
  const [review, setReview] = useState<{ words: NotebookWord[]; first?: NotebookWord } | null>(null);
  const [draft, setDraft] = useState<NotebookWord>(blank);
  const [deleting, setDeleting] = useState(false);
  const [speechError, setSpeechError] = useState(false);
  const dialog = useRef<HTMLDialogElement>(null);
  const inFilter = (item: NotebookWord, id: typeof filter) => id === 'all' || item[id];
  const results = entries.filter(e => inFilter(e, filter) && searchable(e.word + ' ' + e.translation).includes(searchable(query)));
  const duplicate = !draft.id && entries.some(e => wordKey(e.word) === wordKey(draft.word));

  useEffect(() => () => window.speechSynthesis?.cancel(), []);
  function speak(text: string) {
    setSpeechError(false);
    if (!window.speechSynthesis || !window.SpeechSynthesisUtterance) return setSpeechError(true);
    window.speechSynthesis.cancel();
    const utterance = new SpeechSynthesisUtterance(text);
    utterance.lang = 'en-US';
    utterance.rate = 0.85;
    utterance.onerror = e => { if (!['canceled', 'interrupted'].includes(e.error)) setSpeechError(true); };
    window.speechSynthesis.speak(utterance);
  }

  function startReview(first?: NotebookWord) {
    setSpeechError(false);
    setReview({ words: results, first });
  }

  function edit(item: NotebookWord) {
    setDraft(item);
    setDeleting(false);
    dialog.current?.showModal();
  }

  return (
    <section className="w-full max-w-6xl mx-auto p-4 sm:p-8 space-y-5 text-slate-800">
      <header className="flex flex-wrap gap-3 items-center justify-between">
        <div className="flex gap-3 items-center">
          <span className="p-3 rounded-2xl bg-sky-100 text-sky-700"><BookOpenIcon className="size-6" /></span>
          <h1 className="font-display font-extrabold text-xl sm:text-2xl">Sổ tay từ vựng</h1>
        </div>
        <div className="flex gap-2">
          <button className="inline-flex gap-1.5 items-center rounded-xl border border-slate-200 bg-white px-4 py-2.5 text-sm font-bold text-sky-700 hover:bg-sky-50 cursor-pointer disabled:opacity-50" disabled={busy || loading || loadFailed} onClick={() => edit(blank)}>
            <PlusIcon className="size-4" /> Thêm từ
          </button>
          {results.length > 0 && (
            <button className={primary} disabled={busy} onClick={() => startReview()}>
              <BookOpenIcon className="size-4" /> Ôn tập ({results.length})
            </button>
          )}
        </div>
      </header>
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex flex-wrap gap-1 rounded-2xl bg-slate-100 p-1">
          {filters.map(({ id, label }) => (
            <button key={id} aria-pressed={id === filter} onClick={() => setParams(id === 'all' ? {} : { filter: id }, { replace: true })}
              className="py-2 px-2 sm:px-3 text-xs sm:text-sm font-bold rounded-xl text-slate-600 aria-pressed:text-sky-700 aria-pressed:bg-white aria-pressed:shadow-sm cursor-pointer">
              {label} <span className="text-xs opacity-75">{entries.filter(e => inFilter(e, id)).length}</span>
            </button>
          ))}
        </div>
        <label className="relative w-full sm:w-72">
          <MagnifyingGlassIcon className="size-5 absolute left-3 top-2.5 text-slate-400" />
          <input type="search" className={field + ' pl-10 text-sm'} value={query} onChange={e => setQuery(e.target.value)} placeholder="Tìm từ hoặc nghĩa tiếng Việt" aria-label="Tìm từ hoặc nghĩa tiếng Việt" />
        </label>
      </div>
      {error && <p role="alert" className="text-rose-700 text-sm">{error} <button onClick={reload} className="underline">Tải lại</button></p>}
      {speechError && <p role="alert" className="text-amber-700 text-sm">Trình duyệt chưa phát được âm thanh. Hãy kiểm tra giọng đọc tiếng Anh.</p>}
      {loading ? <p role="status">Đang mở sổ tay…</p> : !results.length && !error ? (
        <section className="rounded-3xl border border-dashed border-sky-200 bg-sky-50/60 p-10 text-center">
          <BookOpenIcon className="size-10 text-sky-500 mx-auto mb-3" />
          {entries.length ? <p>Không có từ phù hợp với bộ lọc.</p> : <>
            <h2 className="font-display text-lg font-bold">Lưu từ đầu tiên của bạn</h2>
            <p className="my-3 text-sm text-slate-600">Thêm từ ở đây hoặc chọn Yêu thích, Chưa nhớ khi học thẻ từ.</p>
            <Link to="/learn" className="text-sky-700 font-bold text-sm hover:underline">Vào bài học →</Link>
          </>}
        </section>
      ) : (
        <div className="grid grid-cols-2 gap-3 sm:gap-4 md:grid-cols-3 xl:grid-cols-4">
          {results.map(item => (
            <article key={item.id} className="group relative rounded-2xl border border-slate-200 bg-white shadow-xs transition hover:border-sky-300 hover:shadow-md motion-safe:hover:-translate-y-0.5">
              <button type="button" disabled={busy} onClick={() => startReview(item)}
                aria-label={'Ôn tập từ ' + item.word} aria-haspopup="dialog"
                className="relative flex min-h-36 sm:min-h-44 h-full w-full items-center justify-center rounded-2xl bg-linear-to-b from-sky-50/60 to-white px-3 py-11 cursor-pointer focus-visible:outline-2 focus-visible:outline-sky-500">
                <span className="absolute top-3 left-3 flex items-center gap-1.5">
                  {item.favorite && <HeartIcon className="size-4 text-rose-500" title="Yêu thích" />}
                  {item.needsReview && <BookmarkIcon className="size-4 text-amber-500" title="Chưa nhớ" />}
                </span>
                <span lang="en" className="min-w-0 break-words font-display text-xl sm:text-2xl font-extrabold text-slate-800 group-hover:text-sky-700">{item.word}</span>
                <span aria-hidden="true" className="absolute bottom-4 h-1 w-7 rounded-full bg-sky-200 transition-all group-hover:w-10 group-hover:bg-sky-400" />
              </button>
              <button type="button" disabled={busy} onClick={() => edit(item)} aria-haspopup="dialog"
                aria-label={'Tùy chọn cho ' + item.word} title="Chỉnh sửa, đổi nhãn hoặc xóa"
                className="absolute top-0.5 right-0.5 p-2.5 rounded-xl text-slate-500 hover:text-sky-700 hover:bg-sky-100 cursor-pointer">
                <EllipsisHorizontalIcon className="size-5" />
              </button>
            </article>
          ))}
        </div>
      )}
      <dialog ref={dialog} aria-labelledby="entry-title" className="m-auto w-[min(28rem,92vw)] max-h-[90dvh] rounded-3xl p-6 text-slate-800 shadow-xl backdrop:bg-slate-900/40" onCancel={e => { if (busy) e.preventDefault(); }}>
        <form className="space-y-4 text-sm font-semibold" onSubmit={async e => {
          e.preventDefault();
          if (!deleting && (!draft.word.trim() || duplicate)) return;
          if (await update({ ...draft, example: draft.example.trim() || exampleFor(draft.word) }, deleting)) {
            if (!draft.id) { setQuery(''); setParams({}, { replace: true }); }
            dialog.current?.close();
          }
        }}>
          <div className="flex items-center justify-between gap-2">
            <h2 id="entry-title" className="text-lg font-display font-extrabold break-words min-w-0">{deleting ? `Xóa “${draft.word}” khỏi sổ tay?` : draft.id ? 'Chỉnh sửa từ' : 'Thêm từ mới'}</h2>
            <button type="button" disabled={busy} className={icon} aria-label="Đóng" onClick={() => dialog.current?.close()}><XMarkIcon className="size-5" /></button>
          </div>
          {!deleting && <>
            <label className="block">Từ tiếng Anh
              <input className={field} required maxLength={100} readOnly={!!draft.id} value={draft.word} onChange={e => setDraft({ ...draft, word: e.target.value })} />
            </label>
            {duplicate && <p className="text-amber-700">Từ này đã có trong sổ tay.</p>}
            <label className="block">Nghĩa tiếng Việt
              <input className={field} required maxLength={255} value={draft.translation} onChange={e => setDraft({ ...draft, translation: e.target.value })} />
            </label>
            <label className="block">Câu ví dụ
              <textarea className={field} rows={2} maxLength={500} placeholder={exampleFor(draft.word) || 'Viết một câu tiếng Anh có từ này'} value={draft.example} onChange={e => setDraft({ ...draft, example: e.target.value })} />
            </label>
            <WordTags item={draft} busy={busy} onToggle={tag => setDraft({ ...draft, [tag]: !draft[tag] })} />
          </>}
          {error && <p role="alert" className="text-rose-700">{error}</p>}
          <div className="flex justify-end gap-3">
            {draft.id && !deleting && (
              <button type="button" disabled={busy} className="mr-auto flex items-center gap-1.5 text-rose-600 cursor-pointer" onClick={() => setDeleting(true)}>
                <TrashIcon className="size-4" /> Xóa
              </button>
            )}
            <button type="button" className={icon} disabled={busy} onClick={() => deleting ? setDeleting(false) : dialog.current?.close()}>Hủy</button>
            <button type="submit" disabled={busy || !!duplicate} className={deleting ? primary.replaceAll('sky-', 'rose-') : primary}>{busy ? 'Đang lưu…' : deleting ? 'Xóa từ' : 'Lưu từ'}</button>
          </div>
        </form>
      </dialog>
      {review && (
        <ReviewCards words={review.words} first={review.first} busy={busy} error={error} speak={speak} speechError={speechError}
          update={item => update(item, false, false)} close={() => {
            setReview(null);
            setSpeechError(false);
            window.dispatchEvent(new Event('enjoy_notebook_updated'));
          }} />
      )}
    </section>
  );
}
