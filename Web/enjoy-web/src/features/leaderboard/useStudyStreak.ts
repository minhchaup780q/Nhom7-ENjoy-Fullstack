import { useEffect, useState } from 'react';
import { apiClient } from '../../services/apiClient';
import { useAuthStore } from '../auth/store/useAuthStore';
import type { StreakInfo } from './types';

export function useStudyStreak() {
  const userId = useAuthStore(state => state.user?.id);
  const [info, setInfo] = useState<StreakInfo | null>(null);

  useEffect(() => {
    setInfo(null);
    if (!userId) return;
    let request = 0;
    const refresh = async () => {
      const id = ++request;
      try {
        const data = await apiClient.get<StreakInfo>('/api/leaderboard/streak');
        if (id === request) setInfo(data);
      } catch (error) {
        console.warn('Chưa thể tải chuỗi ngày học:', error);
      }
    };
    void refresh();
    window.addEventListener('enjoy_session_completed', refresh);
    window.addEventListener('focus', refresh);
    return () => {
      request++;
      window.removeEventListener('enjoy_session_completed', refresh);
      window.removeEventListener('focus', refresh);
    };
  }, [userId]);

  return info;
}
