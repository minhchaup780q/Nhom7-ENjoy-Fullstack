import React from 'react';
import { NotebookPage } from '../features/notebook/NotebookPage';
import { Routes, Route, Navigate, Outlet } from 'react-router-dom';
import { LearningMap } from '../features/learning/components/LearningMap';
import { ExploreDashboard } from '../features/explore/components/ExploreDashboard';
import { ProfilePage } from '../features/profile/components/ProfilePage';
import { PracticePage } from '../features/practice/components/PracticePage';
import { PracticeDashboard } from '../features/practice/components/PracticeDashboard';
import { ExamStatsPage } from '../features/stats/components/ExamStatsPage';
import { PersonalizedPracticePage } from '../features/practice/components/PersonalizedPracticePage';
import { LoginPage } from '../features/auth/components/LoginPage';
import { RegisterPage } from '../features/auth/components/RegisterPage';
import { useAuthStore } from '../features/auth/store/useAuthStore';
import { PronunciationGuidePage } from '../features/pronunciation/components/PronunciationGuidePage';
import { PlacementTestPage } from '../features/placement-test/components/PlacementTestPage';
import { ExamPage } from '../features/exam/components/ExamPage';
import { LeaderboardPage } from '../features/leaderboard/components/LeaderboardPage';

import { ParentDashboardPage } from '../features/parent/components/ParentDashboardPage';

interface ProtectedRouteProps {
  isAuthenticated: boolean;
}


// Dùng để kiểm tra đã login hay chưa cho toàn bộ các url
const ProtectedRoute: React.FC<ProtectedRouteProps> = ({ isAuthenticated }) => {
  if (!isAuthenticated) {
    return <Navigate to="/login" replace />;
  }
  return <Outlet />;
};


export const AppRoutes: React.FC = () => {
  const { isAuthenticated } = useAuthStore();

  return (
    <Routes>
      {/* Public Routes */}
      <Route path="/login" element={<LoginPage />} />
      <Route path="/register" element={<RegisterPage />} />

      {/* Protected Routes - Bắt buộc phải đăng nhập */}
      <Route element={<ProtectedRoute isAuthenticated={isAuthenticated} />}>
        {/* Welcome / Placement Test - hiện khi user mới đăng ký */}
        <Route path="/welcome" element={<PlacementTestPage />} />
        <Route path="/learn" element={<LearningMap />} />
        <Route path="/learn/levels/:levelId" element={<LearningMap />} />
        <Route path="/learn/levels/:levelId/topics/:topicId" element={<LearningMap />} />
        <Route
          path="/learn/levels/:levelId/topics/:topicId/sessions/:sessionId"
          element={<LearningMap />}
        />
        <Route path="/notebook" element={<NotebookPage />} />
        <Route path="/explore" element={<ExploreDashboard />} />
        <Route path="/practice" element={<PracticePage />} />
        <Route path="/practice/study" element={<PracticeDashboard />} />
        <Route path="/exams" element={<ExamPage />} />
        <Route path="/exams/:examId" element={<ExamPage />} />
        <Route path="/exam" element={<Navigate to="/exams" replace />} />
        <Route path="/profile" element={<ProfilePage />} />
        <Route path="/leaderboard" element={<LeaderboardPage />} />
        <Route path="/stats" element={<ExamStatsPage />} />
        <Route path="/parent/dashboard" element={<ParentDashboardPage />} />
        <Route path="/parent/stats" element={<ExamStatsPage parentMode />} />
        <Route path="/practice/personalization" element={<PersonalizedPracticePage />} />
        <Route path="/practice/supplementary" element={<PersonalizedPracticePage />} />
        <Route path="/pronunciation" element={<PronunciationGuidePage />} />
      </Route>

      {/* Redirect Routes */}
      <Route
        path="/"
        element={<Navigate to={isAuthenticated ? '/learn' : '/login'} replace />}
      />
      <Route
        path="*"
        element={<Navigate to={isAuthenticated ? '/learn' : '/login'} replace />}
      />

    </Routes>
  );
};
