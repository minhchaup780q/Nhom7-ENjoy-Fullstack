import { HeartIcon, BookmarkIcon } from '@heroicons/react/24/outline';
import { HeartIcon as HeartFilled, BookmarkIcon as BookmarkFilled } from '@heroicons/react/24/solid';
import { wordKey, exampleFor } from './examples';
import { useNotebook, type NotebookWord } from './useNotebook';

type Tag = 'favorite' | 'needsReview';

export function WordTags({ item, busy, onToggle }: {
  item: NotebookWord; busy: boolean; onToggle: (tag: Tag) => void;
}) {
  const Heart = item.favorite ? HeartFilled : HeartIcon;
  const Bookmark = item.needsReview ? BookmarkFilled : BookmarkIcon;
  return (
    <div className="flex flex-wrap justify-center gap-2 text-xs font-bold">
      <button type="button" disabled={busy} aria-pressed={item.favorite} onClick={() => onToggle('favorite')}
        className="inline-flex items-center gap-1.5 px-3 py-2 rounded-full bg-slate-50 text-slate-600 hover:bg-rose-50 aria-pressed:bg-rose-50 aria-pressed:text-rose-600 cursor-pointer disabled:opacity-60">
        <Heart className="size-4" /> Yêu thích
      </button>
      <button type="button" disabled={busy} aria-pressed={item.needsReview} onClick={() => onToggle('needsReview')}
        className="inline-flex items-center gap-1.5 px-3 py-2 rounded-full bg-slate-50 text-slate-600 hover:bg-amber-50 aria-pressed:bg-amber-50 aria-pressed:text-amber-700 cursor-pointer disabled:opacity-60">
        <Bookmark className="size-4" /> Chưa nhớ
      </button>
    </div>
  );
}

export function SaveWord({ word, translation }: { word: string; translation?: string }) {
  const { entries, loading, loadFailed, busy, error, update, reload } = useNotebook();
  const saved = entries.find(e => wordKey(e.word) === wordKey(word));
  const item = saved ?? {
    word, translation: translation || '', favorite: false, needsReview: false, example: exampleFor(word),
  };
  return (
    <div className="space-y-1 text-center">
      <WordTags item={item} busy={busy || loading || loadFailed} onToggle={tag => void update({ ...item, [tag]: !item[tag] })} />
      <div className="text-xs text-slate-500" role="status">
        {error ? <button type="button" className="text-rose-600 underline" onClick={reload}>{error} Thử lại</button>
          : saved ? 'Đã lưu vào sổ tay' : 'Chọn nhãn để lưu vào sổ tay'}
      </div>
    </div>
  );
}
