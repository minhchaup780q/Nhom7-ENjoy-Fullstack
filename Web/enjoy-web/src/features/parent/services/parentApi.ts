import { apiClient } from '../../../services/apiClient';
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

export const parentApi = {
  getChildSummary: (childId: number): Promise<ParentChildSummary> =>
    apiClient.get<ParentChildSummary>('/api/parent/dashboard/child-summary', {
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
};
