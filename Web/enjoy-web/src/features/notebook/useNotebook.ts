import { useCallback, useEffect, useState } from 'react';
import { apiClient } from '../../services/apiClient';
import { useAuthStore } from '../auth/store/useAuthStore';

export interface NotebookWord {
  id?: number;
  word: string;
  translation: string;
  example: string;
  favorite: boolean;
  needsReview: boolean;
}

const path = '/api/vocab-stats/notebook';

export function useNotebook() {
  const userId = useAuthStore(s => s.user?.id);
  const [entries, setEntries] = useState<NotebookWord[]>([]);
  const [loadedKey, setLoadedKey] = useState('');
  const [loadFailed, setLoadFailed] = useState(false);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState('');
  const [retry, setRetry] = useState(0);
  const key = userId + ':' + retry;
  const loading = loadedKey !== key;
  const reload = useCallback(() => setRetry(n => n + 1), []);

  useEffect(() => {
    let active = true;
    apiClient.get<NotebookWord[]>(path)
      .then(data => {
        if (!active) return;
        setEntries(data);
        setLoadFailed(false);
        setError('');
      })
      .catch(() => {
        if (!active) return;
        setEntries([]);
        setLoadFailed(true);
        setError('Chưa tải được sổ tay.');
      })
      .finally(() => { if (active) setLoadedKey(key); });
    return () => { active = false; };
  }, [key]);

  async function update(item: NotebookWord, remove = false, notify = true) {
    if (busy || loading || loadFailed) return false;
    setBusy(true);
    setError('');
    try {
      if (remove && item.id) {
        await apiClient.delete(path + '/' + item.id);
        setEntries(prev => prev.filter(e => e.id !== item.id));
      } else {
        const saved = await apiClient.put<NotebookWord>(path, item);
        setEntries(prev => prev.some(e => e.id === saved.id)
          ? prev.map(e => e.id === saved.id ? saved : e) : [saved, ...prev]);
      }
      if (notify) window.dispatchEvent(new Event('enjoy_notebook_updated'));
      return true;
    } catch {
      setError('Chưa lưu được thay đổi. Hãy thử lại.');
      return false;
    } finally {
      setBusy(false);
    }
  }
  return { entries: loading ? [] : entries, loading, loadFailed, busy, error: loading ? '' : error, reload, update };
}
