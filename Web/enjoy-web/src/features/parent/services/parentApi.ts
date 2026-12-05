import { apiClient } from '../../../services/apiClient';
import { logAiTokenUsage } from '../../../utils/aiTokenLogger';
import type { VocabStatsResponse } from '../../exam/types';
import type { UserExamTarget } from '../../learning/types/placementTest';

export interface ParentWeakWordItem {
  word: string;
  topic: string;
  wrongCount: number;
}

export interface ParentChildSummary {
  childId: number;
  currentStreak: number;
  longestStreak: number;
  totalStudySeconds: number;
  weeklyStudySeconds: number;
  completedSessionsCount: number;
  needsReviewMistakesCount: number;
  masteredMistakesCount: number;
  examTarget?: UserExamTarget | null;
  vocabStats?: VocabStatsResponse | null;
  weakWords: ParentWeakWordItem[];
}

export interface ParentWeeklyInsight {
  strengths: string;
  improvements: string;
  homeActivities: string[];
}

export interface ParentInsightPayload {
  childName: string;
  currentStreak: number;
  weeklyStudyMinutes: number;
  completedSessionsCount: number;
  weakTopics: string[];
  weakWords: string[];
  latestExamSummary: string;
}

export const parentApi = {
  getChildSummary: (childId: number): Promise<ParentChildSummary> =>
    apiClient.get<ParentChildSummary>('/api/progress/parent/child-summary', {
      params: { childId },
    }),

  updateChildTarget: (
    childId: number,
    listeningShields: number,
    readingShields: number
  ): Promise<UserExamTarget> =>
    apiClient.post<UserExamTarget>(
      '/api/exams/target',
      { listeningShields, readingShields },
      { params: { userId: childId } }
    ),

  getAiWeeklyInsight: async (payload: ParentInsightPayload): Promise<ParentWeeklyInsight> => {
    const startedAt = performance.now();
    try {
      const res = await apiClient.post<{ data?: { reply?: string }; reply?: string }>(
        '/api/v1/chatbot/parent-insight',
        payload
      );
      const raw = res?.data?.reply || res?.reply || '';
      logAiTokenUsage({
        feature: 'Parent Insight (AI)',
        inputText: JSON.stringify(payload),
        outputText: raw,
        durationMs: performance.now() - startedAt,
      });
      const cleaned = raw.replace(/```json/gi, '').replace(/```/g, '').trim();
      const first = cleaned.indexOf('{');
      const last = cleaned.lastIndexOf('}');
      if (first !== -1 && last > first) {
        const parsed = JSON.parse(cleaned.substring(first, last + 1));
        if (parsed.strengths && parsed.improvements) {
          return {
            strengths: String(parsed.strengths),
            improvements: String(parsed.improvements),
            homeActivities: Array.isArray(parsed.homeActivities)
              ? parsed.homeActivities.map(String)
              : [],
          };
        }
      }
    } catch (e) {
      console.warn('Fallback nhận xét AI cho phụ huynh:', e);
    }

    // Fallback an toàn nếu Ollama/chatbot-service chưa bật
    const weakTopicsText =
      payload.weakTopics.length > 0 ? payload.weakTopics.join(', ') : 'các chủ đề cơ bản';
    return {
      strengths: `${payload.childName} đã duy trì chuỗi ${payload.currentStreak} ngày học và hoàn thành ${payload.completedSessionsCount} vòng học (${payload.weeklyStudyMinutes} phút trong 7 ngày qua).`,
      improvements:
        payload.weakWords.length > 0
          ? `Bé cần ôn thêm ${payload.weakWords.length} từ vựng ở chủ đề ${weakTopicsText} để ghi nhớ chắc hơn.`
          : 'Bé đang giữ phong độ ổn định, ba mẹ có thể cho bé làm thêm 1 đề thi thử để giữ phản xạ.',
      homeActivities: [
        payload.weakWords.length > 0
          ? `Cùng bé đọc to và đặt câu ngắn với 3 từ: ${payload.weakWords.slice(0, 3).join(', ')}.`
          : 'Dành 10 phút nghe lại phần hội thoại ngắn trong mục Luyện tập cùng bé.',
        'Khuyến khích bé giữ thói quen học 10–15 phút mỗi tối để duy trì chuỗi Streak.',
      ],
    };
  },

  sendWeeklyReportEmail: (payload: {
    recipientEmail: string;
    parentName: string;
    childName: string;
    currentStreak: number;
    weeklyMinutes: number;
    completedSessions: number;
    weakTopics: string;
    latestExamSummary: string;
    aiAdvice: string;
  }): Promise<{ message: string }> =>
    apiClient.post<{ message: string }>('/api/auth/parent/weekly-report', payload),
};
