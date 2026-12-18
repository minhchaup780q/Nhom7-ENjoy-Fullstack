import { useEffect, useRef, useState } from 'react';
import { familyApi } from '../profile/services/familyApi';
import { parentApi } from '../parent/services/parentApi';
import { learningApi } from '../learning/services/learningApi';
import { mistakeApi } from '../learning/services/mistakeApi';
import { vocabStatsApi } from '../exam/services/vocabStatsApi';
import { apiClient } from '../../services/apiClient';

interface Notice {
  id: string;
  title: string;
  desc: string;
  type: 'info' | 'warning' | 'success';
  path: string;
}

async function familyNotices(parent: boolean): Promise<Notice[]> {
  const family = await familyApi.getOverview();
  const list: Notice[] = [];
  const invites = family.pendingInvites ?? [];
  if (invites.length) list.push({
    id: 'family-' + invites.map(i => i.id).join('-'),
    title: `Có ${invites.length} lời mời liên kết gia đình`,
    desc: 'Xem và xác nhận liên kết.', type: 'info', path: '/profile',
  });
  if (parent) {
    const children = await Promise.allSettled((family.linkedMembers ?? []).map(async child => {
      const sum = await parentApi.getChildSummary(child.studentId);
      const count = sum.vocabStats?.topics.reduce((n, t) => n + t.weakCount, 0) ?? sum.weakWords.length;
      const path = '/parent/stats?childId=' + child.studentId;
      const items: Notice[] = [];
      if (count) items.push({
        id: 'child-words-' + child.studentId, title: `${child.studentName} có ${count} từ cần ôn`,
        desc: 'Xem kết quả theo chủ đề.', type: 'warning', path,
      });
      if (sum.currentStreak === 0) items.push({
        id: 'child-streak-' + child.studentId, title: `Cùng ${child.studentName} bắt đầu chuỗi học`,
        desc: 'Nhắc con hoàn thành một bài hôm nay.', type: 'info', path,
      });
      return items;
    }));
    for (const result of children) if (result.status === 'fulfilled') list.push(...result.value);
  }
  return list;
}

async function loadNotices(userId: number, role: string) {
  const now = new Date();
  const day = [now.getFullYear(), String(now.getMonth()+1).padStart(2,'0'), String(now.getDate()).padStart(2,'0')].join('-');
  const sources = [familyNotices(role === 'ROLE_PARENT')];
  if (role !== 'ROLE_PARENT' && role !== 'ROLE_ADMIN') {
    sources.push(
      apiClient.get<number>('/api/vocab-stats/notebook/review-count').then((count): Notice[] => count ? [{
        id: 'notebook', type: 'info', path: '/notebook?filter=needsReview',
        title: `Ôn ${count} từ trong sổ tay`, desc: 'Nghe lại và bỏ nhãn Chưa nhớ khi bạn đã thuộc.',
      }] : []),
      learningApi.getUserStats(userId).then((stats): Notice[] => {
        const today = stats.dailyStudyTime.find(d => d.date === day);
        if (!today || today.minutes >= today.targetMinutes) return [];
        if (now.getHours() >= 20) return [{
          id: 'deadline', type: 'warning', path: '/learn',
          title: `Còn ${today.targetMinutes - today.minutes} phút để đạt mục tiêu`,
          desc: `Bạn đã học ${today.minutes}/${today.targetMinutes} phút. Hoàn thành trước 24 giờ nhé!`,
        }];
        return today.minutes ? [] : [{
          id: 'first-lesson', type: 'success', path: '/learn',
          title: 'Nhiệm vụ mới hôm nay', desc: 'Hoàn thành một bài học trên lộ trình của bạn.',
        }];
      }),
      mistakeApi.getMistakeStats().then((stats): Notice[] => {
        const count = stats.dueTodayCount ?? stats.needsReviewCount;
        return count ? [{
          id: 'review', type: 'info', path: '/practice/study',
          title: `Nhiệm vụ ôn tập · ${count} câu đến hạn`, desc: 'Làm lại những câu bạn từng trả lời sai.',
        }] : [];
      }),
      vocabStatsApi.getVocabStats(userId).then((stats): Notice[] => {
        const count = stats.topics.reduce((n, t) => n + t.weakCount, 0);
        return count ? [{
          id: 'words', type: 'info', path: '/practice', title: `Bạn có ${count} từ cần ôn`,
          desc: 'Luyện đọc và nghe với các từ còn yếu.',
        }] : [];
      }),
    );
  }
  const results = await Promise.allSettled(sources);
  return {
    day,
    list: results.flatMap(r => r.status === 'fulfilled' ? r.value : []),
    failed: results.some(r => r.status === 'rejected'),
  };
}

export function useStudyNotifications(userId: number, role: string) {
  const refreshRef = useRef<() => void>(() => {});
  const [data, setData] = useState<{ key: string; list: Notice[]; read: string[]; failed: boolean }>();
  const key = 'enjoy:notices:' + userId + ':' + role;
  useEffect(() => {
    if (!userId || !role) return;
    let version = 0;
    const refresh = async () => {
      if (document.hidden) return;
      const request = ++version;
      const { day, list, failed } = await loadNotices(userId, role);
      if (request !== version) return;
      let read: string[] = [];
      try {
        const saved = JSON.parse(localStorage.getItem(key) || 'null');
        if (saved?.day === day && Array.isArray(saved.read)) read = saved.read;
      } catch { /* Storage unavailable */ }
      setData({ key, list: list.map(n => ({ ...n, id: day + ':' + n.id })), read, failed });
    };
    refreshRef.current = refresh;
    void refresh();
    const timer = window.setInterval(refresh, 5 * 60_000);
    document.addEventListener('visibilitychange', refresh);
    window.addEventListener('enjoy_session_completed', refresh);
    window.addEventListener('enjoy_notebook_updated', refresh);
    return () => {
      refreshRef.current = () => {};
      version++;
      window.clearInterval(timer);
      document.removeEventListener('visibilitychange', refresh);
      window.removeEventListener('enjoy_session_completed', refresh);
      window.removeEventListener('enjoy_notebook_updated', refresh);
    };
  }, [userId, role, key]);

  const current = data?.key === key ? data : undefined;
  const notifications = (current?.list ?? []).map(n => ({ ...n, unread: !current?.read.includes(n.id) }));
  const markRead = (id?: string) => {
    if (!current || !notifications.length) return;
    const read = [...new Set([...current.read, ...(id ? [id] : notifications.map(n => n.id))])];
    setData({ ...current, read });
    try {
      localStorage.setItem(key, JSON.stringify({ day: notifications[0].id.split(':')[0], read }));
    } catch { /* Keep in memory for this session */ }
  };
  return { notifications, markRead, refresh: () => refreshRef.current(), loading: !current && !!userId, failed: current?.failed };
}
