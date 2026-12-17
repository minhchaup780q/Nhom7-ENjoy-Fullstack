import React, { useEffect, useState } from 'react';
import { useSearchParams, useNavigate } from 'react-router-dom';
import { TrophyIcon, ChartBarIcon, SparklesIcon, SpeakerWaveIcon, BookOpenIcon, ChartPieIcon, FlagIcon, CheckCircleIcon, ArrowTrendingUpIcon, CheckBadgeIcon, ShieldCheckIcon, ExclamationTriangleIcon, MusicalNoteIcon, UserGroupIcon, EyeIcon } from '@heroicons/react/24/solid';
import { useAuthStore } from '../../auth/store/useAuthStore';
import { familyApi, type FamilyMember } from '../../profile/services/familyApi';
import { vocabStatsApi } from '../../exam/services/vocabStatsApi';
import type { VocabStatsResponse } from '../../exam/types';
import { learningApi } from '../../learning/services/learningApi';
import type { TopicWithProgress } from '../../learning/types/placementTest';
import { useLearningStore } from '../../learning/store/useLearningStore';
import {
  LineChart,
  Line,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer,
  ReferenceLine
} from 'recharts';
import { TargetSelectionScreen } from '../../placement-test/components/TargetSelectionScreen';
import type { UserExamTarget } from '../../learning/services/learningApi';

// ──────────────────────────────────────────────
// Trend Calculation & Chart Helpers
// Quy định:
// 1. Ngoại lệ người mới học: Điểm đầu < 25%, chưa từng ≥ 25%, đang tăng → 🟢 Tiến bộ; không tăng → 🔴 Điểm thấp
// 2. Ngoại lệ giảm sút: Đã từng ≥ 25%, hiện tại < 25%, giữ nguyên thấp/giảm → 🔴 Điểm thấp kéo dài
// 3. Quy tắc chuẩn:
//    ≥ +15%: Tiến bộ (Xanh: #10b981)
//    Trên -15% đến dưới +15%: Ổn định (Cam: #f59e0b)
//    ≤ -15%: Có dấu hiệu giảm (Đỏ: #ef4444)
// ──────────────────────────────────────────────
export interface ScoreTrend {
  status: 'Tiến bộ' | 'Ổn định' | 'Có dấu hiệu giảm' | 'Điểm thấp kéo dài' | 'Điểm thấp';
  color: string;
  diff: number;
  diffPercent: number;
}

export const getScoreTrendAtIndex = (
  history: any[],
  index: number,
  scoreKey: string,
  maxScore: number
): ScoreTrend => {
  const currScore = history[index]?.[scoreKey] ?? 0;
  const prevScore = history[index - 1]?.[scoreKey] ?? 0;
  const diff = currScore - prevScore;
  const diffPercent = Math.round((diff / maxScore) * 100);

  const threshold25 = maxScore * 0.25;

  const pastScores = history.slice(0, index).map((d) => d[scoreKey] ?? 0);
  const initialScore = pastScores[0] ?? 0;
  const hasEverReached25Before = pastScores.some((s) => s >= threshold25);

  const allScoresUpToCurrent = history.slice(0, index + 1).map((d) => d[scoreKey] ?? 0);
  const neverReached25 = allScoresUpToCurrent.every((s) => s < threshold25);

  const isCurrBelow25 = currScore < threshold25;

  // ── NGOẠI LỆ 1: Người mới học, đang tiến bộ ──
  // - Điểm ban đầu dưới 25%.
  // - Chưa từng đạt ≥ 25%.
  // - Điểm các bài gần đây đang tăng → 🟢 Tiến bộ.
  if (initialScore < threshold25 && neverReached25) {
    if (currScore > prevScore) {
      return {
        status: 'Tiến bộ',
        color: '#10b981',
        diff,
        diffPercent,
      };
    }
    // Không tăng (ví dụ 0 → 0 → 0) → 🔴 Điểm thấp
    return {
      status: 'Điểm thấp',
      color: '#ef4444',
      diff,
      diffPercent,
    };
  }

  // ── NGOẠI LỆ 2: Người học bị giảm sút ──
  // - Đã từng đạt ≥ 25%.
  // - Hiện tại giảm xuống dưới 25%.
  // - Dù các bài sau vẫn giữ nguyên điểm thấp → 🔴 Điểm thấp kéo dài.
  if (hasEverReached25Before && isCurrBelow25) {
    // Nếu điểm tăng vượt bậc ≥ 15% thì mới tính là Tiến bộ, còn lại giữ nguyên điểm thấp hoặc giảm thì là 🔴 Điểm thấp kéo dài
    if (diffPercent >= 15) {
      return {
        status: 'Tiến bộ',
        color: '#10b981',
        diff,
        diffPercent,
      };
    }
    return {
      status: 'Điểm thấp kéo dài',
      color: '#ef4444',
      diff,
      diffPercent,
    };
  }

  // ── QUY TẮC TIÊU CHUẨN (dải điểm bình thường) ──
  // ≥ +15%: Tiến bộ
  // Trên -15% đến dưới +15%: Ổn định
  // ≤ -15%: Có dấu hiệu giảm
  if (diffPercent >= 15) {
    return { status: 'Tiến bộ', color: '#10b981', diff, diffPercent };
  }
  if (diffPercent <= -15) {
    return { status: 'Có dấu hiệu giảm', color: '#ef4444', diff, diffPercent };
  }
  return { status: 'Ổn định', color: '#f59e0b', diff, diffPercent };
};


const generateGradientStops = (
  data: any[],
  scoreKey: string,
  maxScore: number,
  fallbackColor: string
) => {
  if (!data || data.length < 2) {
    return [
      <stop key="fallback-0" offset="0%" stopColor={fallbackColor} />,
      <stop key="fallback-1" offset="100%" stopColor={fallbackColor} />,
    ];
  }

  const n = data.length;
  const stops: React.ReactElement[] = [];

  for (let i = 0; i < n - 1; i++) {
    const trend = getScoreTrendAtIndex(data, i + 1, scoreKey, maxScore);

    const startPct = ((i / (n - 1)) * 100).toFixed(2);
    const endPct = (((i + 1) / (n - 1)) * 100).toFixed(2);

    stops.push(
      <stop
        key={`seg-${scoreKey}-${i}-start`}
        offset={`${startPct}%`}
        stopColor={trend.color}
      />,
      <stop
        key={`seg-${scoreKey}-${i}-end`}
        offset={`${endPct}%`}
        stopColor={trend.color}
      />
    );
  }

  return stops;
};

const renderCustomDot = (
  dotProps: any,
  data: any[],
  scoreKey: string,
  maxScore: number
) => {
  const { cx, cy, index } = dotProps;
  if (cx == null || cy == null || typeof cx !== 'number' || typeof cy !== 'number' || isNaN(cx) || isNaN(cy)) {
    return null;
  }

  let dotColor = '#3b82f6';
  if (index > 0 && data && data[index] && data[index - 1]) {
    const trend = getScoreTrendAtIndex(data, index, scoreKey, maxScore);
    dotColor = trend.color;
  }

  return (
    <g key={`dot-${scoreKey}-${index}`}>
      <circle cx={cx} cy={cy} r={6.5} fill={dotColor} fillOpacity={0.25} />
      <circle cx={cx} cy={cy} r={4.5} fill={dotColor} stroke="#ffffff" strokeWidth={2} />
    </g>
  );
};

const renderActiveDot = (
  dotProps: any,
  data: any[],
  scoreKey: string,
  maxScore: number
) => {
  const { cx, cy, index } = dotProps;
  if (cx == null || cy == null || typeof cx !== 'number' || typeof cy !== 'number' || isNaN(cx) || isNaN(cy)) {
    return null;
  }

  let dotColor = '#3b82f6';
  if (index > 0 && data && data[index] && data[index - 1]) {
    const trend = getScoreTrendAtIndex(data, index, scoreKey, maxScore);
    dotColor = trend.color;
  }

  return (
    <g key={`activedot-${scoreKey}-${index}`}>
      <circle cx={cx} cy={cy} r={9} fill={dotColor} fillOpacity={0.3} />
      <circle cx={cx} cy={cy} r={5.5} fill={dotColor} stroke="#ffffff" strokeWidth={2.5} />
    </g>
  );
};

interface GrowthTooltipProps {
  active?: boolean;
  payload?: any[];
  maxScore: number;
  dataKeyName: string;
  data: any[];
  skillName: string;
}

const GrowthTooltip: React.FC<GrowthTooltipProps> = ({
  active,
  payload,
  maxScore,
  dataKeyName,
  data,
  skillName,
}) => {
  if (!active || !payload || !payload.length) return null;

  const currentPoint = payload[0].payload;
  const currentIndex = data.indexOf(currentPoint);
  const score = currentPoint ? currentPoint[dataKeyName] : payload[0].value;

  let trendInfo: { label: string; badgeClass: string; diffText: string } | null = null;

  if (currentIndex > 0 && data[currentIndex - 1]) {
    const trend = getScoreTrendAtIndex(data, currentIndex, dataKeyName, maxScore);
    const sign = trend.diff > 0 ? `+${trend.diff}` : `${trend.diff}`;
    const signPct = trend.diffPercent > 0 ? `+${trend.diffPercent}%` : `${trend.diffPercent}%`;

    let badgeClass = 'bg-amber-50 text-amber-800 border-amber-300';
    if (trend.status === 'Tiến bộ') {
      badgeClass = 'bg-emerald-50 text-emerald-800 border-emerald-300';
    } else if (trend.status === 'Có dấu hiệu giảm' || trend.status === 'Điểm thấp kéo dài' || trend.status === 'Điểm thấp') {
      badgeClass = 'bg-red-50 text-red-800 border-red-300';
    }

    let diffText = `${sign} câu (${signPct}) so với bài trước`;
    if (trend.status === 'Điểm thấp kéo dài') {
      diffText = `Dưới 25% kéo dài (${sign} câu so với bài trước)`;
    } else if (trend.status === 'Điểm thấp') {
      diffText = `Duy trì ở mức điểm thấp (${sign} câu so với bài trước)`;
    } else if (trend.status === 'Tiến bộ' && trend.diffPercent < 15) {
      diffText = `${sign} câu (${signPct}) · Mới học đang tiến bộ`;
    }

    trendInfo = {
      label: trend.status,
      badgeClass,
      diffText,
    };
  }

  return (
    <div className="bg-white/95 backdrop-blur-md p-4 rounded-2xl shadow-xl border border-slate-100 min-w-[220px]">
      <div className="flex items-center justify-between mb-1 pb-1.5 border-b border-slate-100">
        <span className="text-xs font-bold text-slate-500 uppercase tracking-wider">{skillName}</span>
        <span className="text-xs font-medium text-slate-400">{currentPoint?.date}</span>
      </div>
      <div className="flex items-baseline gap-1.5 my-2">
        <span className="text-2xl font-display font-extrabold text-slate-800">{score}</span>
        <span className="text-xs font-semibold text-slate-400">/{maxScore} câu đúng</span>
        <span className="text-xs font-bold text-sky-600 ml-auto bg-sky-50 px-2 py-0.5 rounded-full border border-sky-100">
          {Math.round((score / maxScore) * 100)}%
        </span>
      </div>
      {trendInfo ? (
        <div className={`mt-2 text-xs px-3 py-2 rounded-xl border font-medium ${trendInfo.badgeClass}`}>
          <div className="font-bold flex items-center gap-1.5">
            <span className="w-2 h-2 rounded-full bg-current"></span>
            {trendInfo.label}
          </div>
          <div className="text-[11px] opacity-90 mt-0.5">{trendInfo.diffText}</div>
        </div>
      ) : (
        <div className="mt-2 text-xs px-3 py-1.5 rounded-xl bg-sky-50 text-sky-700 font-medium border border-sky-200">
          Mốc bài thi ban đầu
        </div>
      )}
    </div>
  );
};

// ──────────────────────────────────────────────
// Score Consistency & Target Achievement Helper
// Công thức độ lệch chuẩn: sigma = sqrt( sum( (x_i - mean)^2 ) / n )
// ──────────────────────────────────────────────
export interface ExamAchievementStats {
  totalExams: number;
  passedCount: number;
  percentage: number;
}

export const calculateAchievementStats = (
  data: any[],
  targetListening: number = 16,
  targetReading: number = 19
): ExamAchievementStats => {
  const totalExams = data?.length || 0;
  if (totalExams === 0) {
    return { totalExams: 0, passedCount: 0, percentage: 0 };
  }
  const passedCount = data.filter(
    (e) => (e.listeningScore ?? 0) >= targetListening && (e.readingScore ?? 0) >= targetReading
  ).length;
  const percentage = Math.round((passedCount / totalExams) * 100);
  return { totalExams, passedCount, percentage };
};

export interface ExamConsistencyStats {
  totalRecent: number;
  targetPassedCount: number;
  targetPercentage: number;
  stdDev: number;
  stdDevListening: number;
  stdDevReading: number;
  isReadyForRealExam: boolean;
}

export const calculateConsistencyStats = (
  data: any[],
  targetListening: number = 16,
  targetReading: number = 19
): ExamConsistencyStats => {
  if (!data || data.length === 0) {
    return {
      totalRecent: 0,
      targetPassedCount: 0,
      targetPercentage: 0,
      stdDev: 0,
      stdDevListening: 0,
      stdDevReading: 0,
      isReadyForRealExam: false,
    };
  }

  // Lấy tối đa 5 bài gần nhất
  const recentExams = data.slice(-5);
  const n = recentExams.length;

  // Đạt mục tiêu khi: Listening >= targetListening và Reading >= targetReading
  const targetPassedCount = recentExams.filter(
    (e) => (e.listeningScore ?? 0) >= targetListening && (e.readingScore ?? 0) >= targetReading
  ).length;

  const targetPercentage = Math.round((targetPassedCount / n) * 100);

  // Tính độ lệch chuẩn Listening
  const listeningScores = recentExams.map((e) => Number(e.listeningScore ?? 0));
  const meanL = listeningScores.reduce((sum, val) => sum + val, 0) / n;
  const varianceL = listeningScores.reduce((sum, val) => sum + Math.pow(val - meanL, 2), 0) / n;
  const stdDevL = Math.sqrt(varianceL);

  // Tính độ lệch chuẩn Reading
  const readingScores = recentExams.map((e) => Number(e.readingScore ?? 0));
  const meanR = readingScores.reduce((sum, val) => sum + val, 0) / n;
  const varianceR = readingScores.reduce((sum, val) => sum + Math.pow(val - meanR, 2), 0) / n;
  const stdDevR = Math.sqrt(varianceR);

  // Độ lệch chuẩn trung bình
  const stdDevAvg = (stdDevL + stdDevR) / 2;

  const roundedStdDev = Number(stdDevAvg.toFixed(1));
  const roundedStdDevL = Number(stdDevL.toFixed(1));
  const roundedStdDevR = Number(stdDevR.toFixed(1));

  // Kết luận:
  // Nếu 5 bài gần nhất đạt target (5/5 bài) + độ lệch chuẩn thấp (<= 3 câu) -> Đã sẵn sàng để Thử sức thi thật
  // Các trường hợp khác -> Chưa sẵn sàng, cần luyện tập thêm
  const isTargetMet = n >= 5 && targetPassedCount === 5;
  const isConsistencyLow = roundedStdDev <= 3;
  const isReadyForRealExam = isTargetMet && isConsistencyLow;

  return {
    totalRecent: n,
    targetPassedCount,
    targetPercentage,
    stdDev: roundedStdDev,
    stdDevListening: roundedStdDevL,
    stdDevReading: roundedStdDevR,
    isReadyForRealExam,
  };
};


// ──────────────────────────────────────────────
// Main Component
// ──────────────────────────────────────────────
interface ExamStatsPageProps {
  parentMode?: boolean;
}

export const ExamStatsPage: React.FC<ExamStatsPageProps> = ({ parentMode = false }) => {
  const { user } = useAuthStore();
  const navigate = useNavigate();
  const [searchParams, setSearchParams] = useSearchParams();
  const childIdParam = searchParams.get('childId');
  // Chỉ vào chế độ xem báo cáo của con khi đi từ Khu Phụ Huynh (/parent/stats) hoặc có ?childId=
  const isParent = user?.role === 'ROLE_PARENT' && (parentMode || Boolean(childIdParam));

  const [linkedChildren, setLinkedChildren] = useState<FamilyMember[]>([]);
  const [loadingChildren, setLoadingChildren] = useState<boolean>(isParent);
  const [selectedChildId, setSelectedChildId] = useState<number | null>(
    childIdParam ? Number(childIdParam) : null
  );
  const [vocabStats, setVocabStats] = useState<VocabStatsResponse | null>(null);

  const [topicProgress, setTopicProgress] = useState<{
    totalTopics: number;
    completedTopics: number;
    percentage: number;
    remainingTopics: number;
    loading: boolean;
  }>({
    totalTopics: 0,
    completedTopics: 0,
    percentage: 0,
    remainingTopics: 0,
    loading: true,
  });

  const [userTarget, setUserTarget] = useState<UserExamTarget>({
    listeningShields: 4,
    readingShields: 4,
    listeningMinScore: 16,
    readingMinScore: 19,
  });
  const [isEditingTarget, setIsEditingTarget] = useState<boolean>(false);

  // Nếu là phụ huynh: lấy danh sách con đã liên kết
  useEffect(() => {
    if (!isParent) {
      setLoadingChildren(false);
      return;
    }
    setLoadingChildren(true);
    familyApi
      .getOverview()
      .then((res) => {
        const list = res.linkedMembers || [];
        setLinkedChildren(list);
        if (list.length > 0) {
          const fromParam = childIdParam ? list.find((c) => c.studentId === Number(childIdParam)) : null;
          setSelectedChildId(fromParam ? fromParam.studentId : list[0].studentId);
        } else {
          setSelectedChildId(null);
        }
      })
      .catch(() => setLinkedChildren([]))
      .finally(() => setLoadingChildren(false));
  }, [isParent, childIdParam]);

  const effectiveUserId: number | null = isParent
    ? selectedChildId
    : user?.id
    ? Number(user.id)
    : (() => {
        try {
          const str = localStorage.getItem('enjoy_user');
          return str ? Number(JSON.parse(str)?.id) || null : null;
        } catch {
          return null;
        }
      })();

  const selectedChild = linkedChildren.find((c) => c.studentId === selectedChildId) || null;

  const fetchStats = () => {
    if (!effectiveUserId) return;
    vocabStatsApi.getVocabStats(effectiveUserId)
      .then(setVocabStats)
      .catch(() => setVocabStats({ noExamHistory: true, topics: [] }));
  };

  const fetchUserTarget = async () => {
    if (effectiveUserId) {
      try {
        const t = await learningApi.getUserTarget(effectiveUserId);
        if (t) setUserTarget(t);
      } catch (err) {
        console.warn('Lỗi tải mục tiêu học sinh:', err);
      }
    }
  };

  const fetchTopicProgress = async () => {
    if (!effectiveUserId) {
      setTopicProgress((prev) => ({ ...prev, loading: false }));
      return;
    }

    try {
      setTopicProgress((prev) => ({ ...prev, loading: true }));

      // 1. Xác định Level cần lấy thống kê (ưu tiên activeLevel trong store, fallback Starters hoặc level đầu tiên)
      let targetLevelId: number | null = null;
      const storeActiveLevel = useLearningStore.getState().activeLevel;
      if (storeActiveLevel?.id) {
        targetLevelId = storeActiveLevel.id;
      } else {
        const levelsRes = await learningApi.getLevels();
        const levels = Array.isArray(levelsRes) ? levelsRes : (levelsRes as any)?.data || [];
        if (levels.length > 0) {
          const starterLevel = levels.find((l: any) =>
            l.code?.toLowerCase().includes('starter') || l.name?.toLowerCase().includes('starter')
          ) || levels[0];
          targetLevelId = starterLevel.id;
        }
      }

      if (!targetLevelId) {
        setTopicProgress({
          totalTopics: 0,
          completedTopics: 0,
          percentage: 0,
          remainingTopics: 0,
          loading: false,
        });
        return;
      }

      // 2. Lấy topicsWithProgress từ learning-service
      const topicsRes = await learningApi.getTopicsWithProgress(targetLevelId, effectiveUserId);
      const rawTopics: TopicWithProgress[] = Array.isArray(topicsRes) ? topicsRes : (topicsRes as any)?.data || [];

      // 3. Lọc các topic chưa bị ẩn (learningStatus !== 'HIDDEN')
      // Mỗi topic hợp lệ trong DB chứa vocab và/hoặc grammar, tính chung là 1 topic (1 progress unit)
      const activeTopics = rawTopics.filter((t) => t.learningStatus !== 'HIDDEN');
      const totalTopics = activeTopics.length;

      // 4. Topic hoàn thành khi bé thực sự đã học xong (phải có completedSessions > 0, không tính topic chỉ được miễn)
      const completedTopics = activeTopics.filter(
        (t) => (t.completedSessions ?? 0) > 0 && (t.progressPercent ?? 0) >= 100
      ).length;
      const percentage = totalTopics > 0 ? Math.round((completedTopics / totalTopics) * 100) : 0;
      const remainingTopics = Math.max(0, totalTopics - completedTopics);

      setTopicProgress({
        totalTopics,
        completedTopics,
        percentage,
        remainingTopics,
        loading: false,
      });
    } catch (err) {
      console.error('Lỗi khi tải tiến độ chủ đề:', err);
      setTopicProgress((prev) => ({ ...prev, loading: false }));
    }
  };

  useEffect(() => {
    if (isParent && !effectiveUserId) return;
    fetchStats();
    fetchTopicProgress();
    fetchUserTarget();

    const handleTargetUpdate = (e: any) => {
      if (e.detail) {
        setUserTarget(e.detail);
      }
    };
    window.addEventListener('enjoy_target_updated', handleTargetUpdate);
    return () => {
      window.removeEventListener('enjoy_target_updated', handleTargetUpdate);
    };
  }, [effectiveUserId, isParent]);

  const chartData = (vocabStats?.examHistories && vocabStats.examHistories.length > 0)
    ? vocabStats.examHistories
    : [];

  const achievementStats = calculateAchievementStats(
    chartData,
    userTarget.listeningMinScore,
    userTarget.readingMinScore
  );
  const consistencyStats = calculateConsistencyStats(
    chartData,
    userTarget.listeningMinScore,
    userTarget.readingMinScore
  );

  const listeningDropInfo = (() => {
    const n = chartData.length;
    if (n < 2) return null;
    const latest = chartData[n - 1]?.listeningScore ?? 0;
    const prev = chartData[n - 2]?.listeningScore ?? 0;
    const drop = prev - latest;
    const isConsecutive =
      n >= 3 &&
      (chartData[n - 1]?.listeningScore ?? 0) < (chartData[n - 2]?.listeningScore ?? 0) &&
      (chartData[n - 2]?.listeningScore ?? 0) < (chartData[n - 3]?.listeningScore ?? 0);
    if (isConsecutive) return { type: 'consecutive' as const, drop };
    if (drop > 3) return { type: 'single' as const, drop };
    return null;
  })();

  const readingDropInfo = (() => {
    const n = chartData.length;
    if (n < 2) return null;
    const latest = chartData[n - 1]?.readingScore ?? 0;
    const prev = chartData[n - 2]?.readingScore ?? 0;
    const drop = prev - latest;
    const isConsecutive =
      n >= 3 &&
      (chartData[n - 1]?.readingScore ?? 0) < (chartData[n - 2]?.readingScore ?? 0) &&
      (chartData[n - 2]?.readingScore ?? 0) < (chartData[n - 3]?.readingScore ?? 0);
    if (isConsecutive) return { type: 'consecutive' as const, drop };
    if (drop > 3) return { type: 'single' as const, drop };
    return null;
  })();

  return (
    <div className="min-h-screen bg-surface pb-16">
      <main className="w-full flex-1 max-w-5xl mx-auto px-6 py-8">
        <div className="flex flex-col w-full gap-8">
          {/* ── Parent Child Switcher Banner ── */}
          {isParent && (
            <div className="bg-white rounded-3xl border border-sky-200/90 p-4 sm:p-5 shadow-xs flex flex-col sm:flex-row sm:items-center justify-between gap-4">
              <div className="flex items-center gap-3 min-w-0">
                <div className="w-10 h-10 rounded-2xl bg-sky-50 text-sky-600 border border-sky-100 flex items-center justify-center shrink-0">
                  <UserGroupIcon className="w-5 h-5" />
                </div>
                <div className="min-w-0">
                  <div className="flex items-center gap-2 flex-wrap">
                    <span className="text-xs font-extrabold uppercase tracking-wider text-sky-700">
                      Góc Phụ Huynh
                    </span>
                    <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-full bg-slate-100 text-slate-600 text-[10px] font-bold">
                      <EyeIcon className="w-3 h-3" />
                      Chế độ chỉ xem
                    </span>
                  </div>
                  <p className="text-sm font-bold text-slate-800 truncate mt-0.5">
                    {loadingChildren
                      ? 'Đang tải danh sách con...'
                      : selectedChild
                      ? `Đang xem tiến độ của ${selectedChild.studentName}`
                      : 'Chưa liên kết tài khoản con nào'}
                  </p>
                </div>
              </div>

              {linkedChildren.length > 0 ? (
                <div className="flex items-center gap-2 flex-wrap">
                  {linkedChildren.map((child) => {
                    const active = child.studentId === selectedChildId;
                    return (
                      <button
                        key={child.id}
                        type="button"
                        onClick={() => {
                          setSelectedChildId(child.studentId);
                          setSearchParams({ childId: String(child.studentId) });
                        }}
                        className={`px-3.5 py-2 rounded-xl text-xs font-bold transition-all cursor-pointer border ${
                          active
                            ? 'bg-sky-600 text-white border-sky-600 shadow-xs'
                            : 'bg-slate-50 text-slate-700 border-slate-200 hover:bg-sky-50'
                        }`}
                      >
                        {child.studentName}
                      </button>
                    );
                  })}
                </div>
              ) : !loadingChildren && (
                <button
                  type="button"
                  onClick={() => navigate('/profile')}
                  className="px-4 py-2 rounded-xl bg-sky-600 hover:bg-sky-700 text-white text-xs font-bold cursor-pointer shrink-0"
                >
                  Liên kết tài khoản con
                </button>
              )}
            </div>
          )}

          {/* ── Hero Banner ── */}
          <div className="relative overflow-hidden rounded-3xl bg-gradient-to-r from-sky-50 via-indigo-50/60 to-purple-50 p-8 border border-indigo-100/80 shadow-sm">
            <div className="relative z-10 flex flex-col md:flex-row md:items-center justify-between gap-6">
              <div className="space-y-2 max-w-2xl">
                <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-white/90 border border-indigo-200/60 text-indigo-600 font-bold text-xs uppercase tracking-wider shadow-xs">
                  <span className="w-2 h-2 rounded-full bg-indigo-500 animate-pulse"></span>
                  PRE-A1 STARTERS · BÁO CÁO HỌC TẬP
                </div>
                <h1 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight font-display">
                  {isParent && selectedChild
                    ? `Báo cáo học tập của ${selectedChild.studentName}`
                    : 'Mỗi ngày học, một bước tiến'}
                </h1>
                <p className="text-sm md:text-base text-slate-600 font-medium">
                  {isParent && selectedChild
                    ? `Theo dõi kết quả bài thi, mục tiêu khiên và điểm yếu cần ôn của ${selectedChild.studentName}.`
                    : `${(user as any)?.fullName || user?.username || 'Bạn ơi'}, cùng nhìn lại tiến bộ và chinh phục mục tiêu Pre-A1 nhé!`}
                </p>
              </div>

              {/* Cúp vàng Cambridge Pre-A1 */}
              <div className="flex items-center gap-4 bg-gradient-to-r from-amber-400 to-amber-500 px-5 py-4 rounded-2xl shrink-0 shadow-md shadow-amber-500/20 text-white">
                <div className="w-12 h-12 rounded-xl bg-white/20 backdrop-blur flex items-center justify-center text-white border border-white/30">
                  <TrophyIcon className="w-[30px] h-[30px]" />
                </div>
                <div className="flex flex-col">
                  <span className="text-[11px] font-bold text-amber-100 uppercase tracking-wider">Mục tiêu hiện tại</span>
                  <span className="text-lg font-black tracking-tight text-white font-display">Cambridge Pre-A1</span>
                </div>
              </div>
            </div>

            {/* Decor blurs */}
            <div className="absolute -right-10 -top-10 w-56 h-56 rounded-full bg-indigo-200/50 blur-3xl pointer-events-none"></div>
            <div className="absolute right-40 -bottom-10 w-48 h-48 rounded-full bg-sky-200/40 blur-2xl pointer-events-none"></div>
          </div>

          {/* ══════════════════════════════════════════════════ */}
          {/* KHU VỰC 1: ĐO LƯỜNG                                */}
          {/* ══════════════════════════════════════════════════ */}
          <div className="flex items-center gap-3.5 px-1">
            <div className="w-11 h-11 rounded-2xl bg-gradient-to-tr from-sky-600 to-indigo-600 flex items-center justify-center text-white shadow-md shadow-sky-600/20">
              <ChartBarIcon className="w-[24px] h-[24px]" />
            </div>
            <div className="flex flex-col">
              <h2 className="text-xl font-bold text-slate-900 font-display leading-tight">Đo lường</h2>
              <p className="text-xs text-slate-500 font-medium">Mục tiêu điểm số, tỉ lệ hoàn thành và xu hướng tăng trưởng</p>
            </div>
          </div>

          {/* ── Hàng KPI 1: Target (Vàng ấm) & Progress (Emerald) ── */}
          <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
            
            {/* Thẻ 1: Target */}
            <div className="rounded-3xl bg-gradient-to-br from-amber-50/90 via-yellow-50/40 to-white p-7 border border-amber-200/80 shadow-sm flex flex-col justify-between hover:shadow-md transition-all">
              <div>
                <div className="flex items-center justify-between pb-4 border-b border-amber-100/80">
                  <div className="flex items-center gap-2">
                    <div className="w-8 h-8 rounded-lg bg-amber-500 text-white flex items-center justify-center shadow-xs">
                      <SparklesIcon className="w-[18px] h-[18px]" />
                    </div>
                    <span className="text-lg font-bold text-slate-900 font-display">Target</span>
                  </div>
                  <div className="flex items-center gap-2">
                    <span className="text-xs font-bold px-3 py-1 rounded-full bg-amber-100 text-amber-800 border border-amber-200/60">
                      Mục tiêu kỳ thi
                    </span>
                    <button
                      type="button"
                      id="btn-edit-target"
                      onClick={() => setIsEditingTarget(true)}
                      className="text-xs font-bold text-amber-700 hover:text-amber-900 bg-amber-200/80 hover:bg-amber-300 px-2.5 py-1 rounded-xl transition-all cursor-pointer shadow-xs active:scale-95"
                      title="Thay đổi mục tiêu khiên"
                    >
                      Thay đổi
                    </button>
                  </div>
                </div>

                <div className="space-y-4 pt-4">
                  {/* Listening Item */}
                  <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 p-4 rounded-2xl bg-white/95 border border-amber-100 shadow-xs hover:border-amber-200 transition-colors">
                    <div className="flex items-center gap-3">
                      <div className="w-9 h-9 rounded-xl bg-amber-100 text-amber-700 flex items-center justify-center">
                        <SpeakerWaveIcon className="w-[20px] h-[20px]" />
                      </div>
                      <span className="text-sm font-bold text-slate-800">Listening</span>
                    </div>
                    <div className="flex items-center gap-3 flex-wrap">
                      <div className="flex items-center gap-1 bg-amber-50 px-2 py-1 rounded-xl border border-amber-200/60">
                        {Array.from({ length: 5 }).map((_, i) => (
                          i < userTarget.listeningShields ? <CheckBadgeIcon key={i} className="w-[22px] h-[22px] text-amber-500" /> : <ShieldCheckIcon key={i} className="w-[22px] h-[22px] text-slate-300" />
                        ))}
                      </div>
                      <span className="text-xs px-3 py-1.5 rounded-xl bg-amber-500 text-white font-bold whitespace-nowrap shadow-xs">
                        {userTarget.listeningShields} khiên (tối thiểu {userTarget.listeningMinScore} điểm)
                      </span>
                    </div>
                  </div>

                  {/* Reading + Writing Item */}
                  <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 p-4 rounded-2xl bg-white/95 border border-amber-100 shadow-xs hover:border-amber-200 transition-colors">
                    <div className="flex items-center gap-3">
                      <div className="w-9 h-9 rounded-xl bg-amber-100 text-amber-700 flex items-center justify-center">
                        <BookOpenIcon className="w-[20px] h-[20px]" />
                      </div>
                      <span className="text-sm font-bold text-slate-800">Reading + Writing</span>
                    </div>
                    <div className="flex items-center gap-3 flex-wrap">
                      <div className="flex items-center gap-1 bg-amber-50 px-2 py-1 rounded-xl border border-amber-200/60">
                        {Array.from({ length: 5 }).map((_, i) => (
                          i < userTarget.readingShields ? <CheckBadgeIcon key={i} className="w-[22px] h-[22px] text-amber-500" /> : <ShieldCheckIcon key={i} className="w-[22px] h-[22px] text-slate-300" />
                        ))}
                      </div>
                      <span className="text-xs px-3 py-1.5 rounded-xl bg-amber-500 text-white font-bold whitespace-nowrap shadow-xs">
                        {userTarget.readingShields} khiên (tối thiểu {userTarget.readingMinScore} điểm)
                      </span>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            {/* Thẻ 2: Progress */}
            <div className="rounded-3xl bg-gradient-to-br from-emerald-50/80 via-teal-50/40 to-white p-7 border border-emerald-200/80 shadow-sm flex flex-col justify-between hover:shadow-md transition-all">
              <div>
                <div className="flex items-center justify-between pb-3 border-b border-emerald-100/80">
                  <div className="flex items-center gap-2">
                    <div className="w-8 h-8 rounded-lg bg-emerald-600 text-white flex items-center justify-center shadow-xs">
                      <ChartPieIcon className="w-[18px] h-[18px]" />
                    </div>
                    <span className="text-lg font-bold text-slate-900 font-display">Progress</span>
                  </div>
                  <div className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-emerald-100 text-emerald-800 font-bold text-xs border border-emerald-200">
                    <SparklesIcon className="w-[16px] h-[16px] text-emerald-600" />
                    <span>
                      {topicProgress.loading
                        ? 'Đang tải...'
                        : topicProgress.percentage === 100
                          ? 'Đã hoàn thành'
                          : topicProgress.percentage > 0
                            ? 'Đang tiến bộ'
                            : 'Bắt đầu học'}
                    </span>
                  </div>
                </div>
                <div className="flex items-baseline gap-3 my-4">
                  <span className="text-4xl font-extrabold text-emerald-600 tracking-tight font-display">{topicProgress.percentage}%</span>
                  <span className="text-sm text-slate-600 font-semibold">{topicProgress.completedTopics}/{topicProgress.totalTopics} bài học đã hoàn thành</span>
                </div>
                {/* Rounded Progress Bar */}
                <div className="relative w-full h-4 bg-emerald-100 rounded-full overflow-hidden p-0.5 shadow-inner">
                  <div className="h-full bg-gradient-to-r from-emerald-400 to-teal-500 rounded-full transition-all duration-1000 shadow-sm" style={{ width: `${topicProgress.percentage}%` }}></div>
                </div>
              </div>
              <div className="mt-6 pt-4 flex items-center gap-2.5 text-emerald-900 bg-white/95 px-4 py-3 rounded-2xl border border-emerald-100 shadow-xs">
                <FlagIcon className="w-[22px] h-[22px] text-emerald-600" />
                <span className="text-xs md:text-sm font-bold text-slate-800">
                  {topicProgress.totalTopics === 0 && !topicProgress.loading
                    ? 'Chưa có bài học nào trong lộ trình'
                    : topicProgress.remainingTopics === 0 && topicProgress.totalTopics > 0
                      ? 'Chúc mừng! Bé đã hoàn thành toàn bộ lộ trình!'
                      : `Chỉ còn ${topicProgress.remainingTopics} bài học nữa để hoàn thành lộ trình!`}
                </span>
              </div>
            </div>
          </div>

          {/* ── Hàng KPI 2: Target Achievement & Score Consistency ── */}
          <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">

            {/* Thẻ Target Achievement */}
            <div className="rounded-3xl bg-gradient-to-br from-indigo-50/70 via-sky-50/40 to-white p-7 border border-indigo-200/80 shadow-sm flex flex-col justify-between hover:shadow-md transition-all">
              <div>
                <div className="flex items-center justify-between pb-4 border-b border-indigo-100/70">
                  <div className="flex items-center gap-3">
                    <div className="w-10 h-10 rounded-xl bg-indigo-600 text-white flex items-center justify-center shadow-xs">
                      <CheckCircleIcon className="w-[22px] h-[22px]" />
                    </div>
                    <span className="text-lg font-bold text-slate-900 font-display">Target Achievement</span>
                  </div>
                  <span className="text-xs font-semibold px-2.5 py-1 rounded-full bg-indigo-100/80 text-indigo-700">Chuẩn kỳ thi</span>
                </div>
                {chartData.length > 0 ? (
                  <div className="my-4">
                    <div className="flex items-baseline gap-3">
                      <span className="text-4xl font-black text-indigo-600 font-display">{achievementStats.percentage}%</span>
                      <span className="text-sm text-slate-600 font-medium">
                        {achievementStats.passedCount}/{achievementStats.totalExams} bài đạt mục tiêu
                      </span>
                    </div>
                  </div>
                ) : (
                  <div className="my-4 py-4">
                    <p className="text-sm font-semibold text-slate-500">Hãy bắt đầu làm bài thi khi sẵn sàng để xem sự tiến bộ nhé!</p>
                  </div>
                )}
              </div>
            </div>

            {/* Thẻ Score Consistency */}
            <div className="rounded-3xl bg-gradient-to-br from-purple-50/70 via-fuchsia-50/30 to-white p-7 border border-purple-200/80 shadow-sm flex flex-col justify-between hover:shadow-md transition-all">
              <div>
                <div className="flex items-center justify-between pb-3 border-b border-purple-100/70">
                  <div className="flex items-center gap-3">
                    <div className="w-10 h-10 rounded-xl bg-purple-600 text-white flex items-center justify-center shadow-xs">
                      <ArrowTrendingUpIcon className="w-[22px] h-[22px]" />
                    </div>
                    <div>
                      <span className="text-lg font-bold text-slate-900 block leading-tight font-display">Score Consistency</span>
                      <span className="text-xs text-slate-500">Độ lệch chuẩn của 5 bài gần nhất</span>
                    </div>
                  </div>
                  <span className="text-xs font-semibold px-2.5 py-1 rounded-full bg-purple-100 text-purple-700">
                    {chartData.length > 0 ? (consistencyStats.isReadyForRealExam ? 'Ổn định' : 'Cần rèn luyện') : 'Chưa có dữ liệu'}
                  </span>
                </div>
                {chartData.length > 0 ? (
                  <div className="my-3">
                    <span className="text-4xl font-extrabold text-purple-700 tracking-tight font-display">
                      ±{consistencyStats.stdDev.toString().replace('.', ',')}
                    </span>
                  </div>
                ) : (
                  <div className="my-4 py-4">
                    <p className="text-sm font-semibold text-slate-500">Hãy bắt đầu làm bài thi khi sẵn sàng để xem sự tiến bộ nhé!</p>
                  </div>
                )}
              </div>
              {/* Kết luận Box */}
              {chartData.length > 0 ? (
                consistencyStats.isReadyForRealExam ? (
                  <div className="rounded-2xl bg-gradient-to-r from-emerald-100/95 to-teal-50 p-4 flex items-start gap-3 mt-3 border border-emerald-300 shadow-xs">
                    <CheckBadgeIcon className="w-[24px] h-[24px] text-emerald-600 shrink-0 mt-0.5" />
                    <div className="flex flex-col">
                      <span className="text-xs md:text-sm text-emerald-950 font-bold leading-snug">Đã sẵn sàng để Thử sức thi thật</span>
                      <span className="text-xs text-emerald-900 mt-0.5 font-medium">
                        5 bài gần nhất đạt target và độ lệch chuẩn thấp (≤ 3 câu).
                      </span>
                    </div>
                  </div>
                ) : (
                  <div className="rounded-2xl bg-gradient-to-r from-amber-100/95 to-amber-50 p-4 flex items-start gap-3 mt-3 border border-amber-300 shadow-xs">
                    <ExclamationTriangleIcon className="w-[24px] h-[24px] text-amber-600 shrink-0 mt-0.5" />
                    <div className="flex flex-col">
                      <span className="text-xs md:text-sm text-amber-950 font-bold leading-snug">Chưa sẵn sàng, cần luyện tập thêm</span>
                      <span className="text-xs text-amber-900 mt-0.5 font-medium">
                        Cần đạt target 5 bài gần nhất và giữ độ lệch chuẩn ≤ 3 câu.
                      </span>
                    </div>
                  </div>
                )
              ) : null}
            </div>
          </div>

          {/* ── Hàng Biểu đồ tăng trưởng (Listening & Reading/Writing) ── */}
          <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">

            {/* Listening Chart */}
            <div className="rounded-3xl bg-white p-7 border border-slate-200/90 shadow-sm flex flex-col justify-between hover:shadow-md transition-all">
              <div>
                <div className="flex items-center justify-between pb-3 border-b border-slate-100">
                  <div className="flex items-center gap-2.5">
                    <div className="w-8 h-8 rounded-lg bg-emerald-100 text-emerald-700 flex items-center justify-center">
                      <MusicalNoteIcon className="w-[18px] h-[18px]" />
                    </div>
                    <span className="text-lg font-bold text-slate-900 font-display">Listening Growth</span>
                  </div>
                  <span className="text-xs font-bold text-emerald-600 bg-emerald-50 px-2.5 py-1 rounded-full border border-emerald-200/60">
                    Mục tiêu: {userTarget.listeningMinScore}/20
                  </span>
                </div>

                {chartData.length > 0 ? (
                  <>
                    {/* Legend Bar */}
                    <div className="flex items-center gap-4 py-3">
                      <div className="flex items-center gap-1.5">
                        <span className="w-3 h-1.5 rounded-full bg-emerald-500"></span>
                        <span className="text-xs font-medium text-slate-600">Tiến bộ</span>
                      </div>
                      <div className="flex items-center gap-1.5">
                        <span className="w-3 h-1.5 rounded-full bg-amber-500"></span>
                        <span className="text-xs font-medium text-slate-600">Ổn định</span>
                      </div>
                      <div className="flex items-center gap-1.5">
                        <span className="w-3 h-1.5 rounded-full bg-rose-500"></span>
                        <span className="text-xs font-medium text-slate-600">Giảm</span>
                      </div>
                    </div>
                    <div className="h-64 mt-2">
                      <ResponsiveContainer width="100%" height="100%">
                        <LineChart data={chartData} margin={{ top: 15, right: 15, bottom: 5, left: 0 }}>
                          <defs>
                            <linearGradient id="listening-growth-gradient" x1="0%" y1="0%" x2="100%" y2="0%">
                              {generateGradientStops(chartData, 'listeningScore', 20, '#10b981')}
                            </linearGradient>
                          </defs>
                          <CartesianGrid strokeDasharray="3 3" vertical={false} stroke="#f1f5f9" strokeWidth={1} />
                          <XAxis dataKey="date" tick={{ fontSize: 12, fill: '#64748b' }} tickMargin={10} axisLine={false} tickLine={false} />
                          <YAxis domain={[0, 20]} ticks={[0, 5, 10, 15, 20]} tickFormatter={(val) => `${val} câu`} tick={{ fontSize: 11, fill: '#94a3b8' }} width={55} axisLine={false} tickLine={false} />
                          <Tooltip content={<GrowthTooltip maxScore={20} dataKeyName="listeningScore" data={chartData} skillName="Listening" />} />
                          <ReferenceLine y={userTarget.listeningMinScore} stroke="#f59e0b" strokeWidth={1.5} strokeDasharray="5 5" label={{ position: 'insideTopRight', value: `Mục tiêu: ${userTarget.listeningMinScore} câu (${userTarget.listeningShields} khiên)`, fill: '#d97706', fontSize: 11, fontWeight: 700 }} />
                          <Line type="monotone" name="Listening" dataKey="listeningScore" stroke="url(#listening-growth-gradient)" strokeWidth={3.5} dot={(props: any) => renderCustomDot(props, chartData, 'listeningScore', 20)} activeDot={(props: any) => renderActiveDot(props, chartData, 'listeningScore', 20)} />
                        </LineChart>
                      </ResponsiveContainer>
                    </div>
                    {listeningDropInfo && (
                      listeningDropInfo.type === 'consecutive' ? (
                        <div className="mt-4 p-4 rounded-2xl bg-indigo-50 border border-indigo-200 flex flex-col gap-3">
                          <div className="flex items-start gap-3">
                            <div className="w-8 h-8 rounded-xl bg-indigo-100 text-indigo-600 flex items-center justify-center shrink-0">
                              <SpeakerWaveIcon className="w-[18px] h-[18px]" />
                            </div>
                            <div>
                              <p className="text-sm font-bold text-indigo-900">Điểm Listening đang giảm dần qua 3 bài gần nhất</p>
                              <p className="text-xs text-indigo-700 mt-0.5 font-medium">Hãy dành thời gian ôn lại lỗi sai cũ trước khi làm thêm đề mới — bạn sẽ tiến bộ nhanh thôi!</p>
                            </div>
                          </div>
                          <button
                            type="button"
                            onClick={() => navigate('/practice/personalization?round=LISTENING&topic=ALL')}
                            className="self-start px-4 py-2 rounded-xl bg-indigo-600 hover:bg-indigo-700 text-white text-xs font-bold transition-colors cursor-pointer shadow-xs active:scale-95"
                          >
                            Ôn luyện Listening ngay
                          </button>
                        </div>
                      ) : (
                        <div className="mt-4 p-3.5 rounded-2xl bg-amber-50 border border-amber-200 flex items-start gap-3">
                          <SparklesIcon className="w-5 h-5 text-amber-500 shrink-0 mt-0.5" />
                          <p className="text-xs font-semibold text-amber-800">
                            Bài này Listening giảm {listeningDropInfo.drop} câu so với lần trước. Không sao, giữ vững tinh thần — bài tiếp theo bạn sẽ làm tốt hơn!
                          </p>
                        </div>
                      )
                    )}
                  </>
                ) : (
                  <div className="py-12">
                    <p className="text-sm font-semibold text-slate-500">Hãy bắt đầu làm bài thi khi sẵn sàng để xem sự tiến bộ nhé!</p>
                  </div>
                )}
              </div>
            </div>

            {/* Reading & Writing Chart */}
            <div className="rounded-3xl bg-white p-7 border border-slate-200/90 shadow-sm flex flex-col justify-between hover:shadow-md transition-all">
              <div>
                <div className="flex items-center justify-between pb-3 border-b border-slate-100">
                  <div className="flex items-center gap-2.5">
                    <div className="w-8 h-8 rounded-lg bg-sky-100 text-sky-700 flex items-center justify-center">
                      <BookOpenIcon className="w-[18px] h-[18px]" />
                    </div>
                    <span className="text-lg font-bold text-slate-900 font-display">Reading &amp; Writing Growth</span>
                  </div>
                  <span className="text-xs font-bold text-sky-600 bg-sky-50 px-2.5 py-1 rounded-full border border-sky-200/60">
                    Mục tiêu: {userTarget.readingMinScore}/25
                  </span>
                </div>

                {chartData.length > 0 ? (
                  <>
                    {/* Legend Bar */}
                    <div className="flex items-center gap-4 py-3">
                      <div className="flex items-center gap-1.5">
                        <span className="w-3 h-1.5 rounded-full bg-emerald-500"></span>
                        <span className="text-xs font-medium text-slate-600">Tiến bộ</span>
                      </div>
                      <div className="flex items-center gap-1.5">
                        <span className="w-3 h-1.5 rounded-full bg-amber-500"></span>
                        <span className="text-xs font-medium text-slate-600">Ổn định</span>
                      </div>
                      <div className="flex items-center gap-1.5">
                        <span className="w-3 h-1.5 rounded-full bg-rose-500"></span>
                        <span className="text-xs font-medium text-slate-600">Giảm</span>
                      </div>
                    </div>
                    <div className="h-64 mt-2">
                      <ResponsiveContainer width="100%" height="100%">
                        <LineChart data={chartData} margin={{ top: 15, right: 15, bottom: 5, left: 0 }}>
                          <defs>
                            <linearGradient id="reading-growth-gradient" x1="0%" y1="0%" x2="100%" y2="0%">
                              {generateGradientStops(chartData, 'readingScore', 25, '#0284c7')}
                            </linearGradient>
                          </defs>
                          <CartesianGrid strokeDasharray="3 3" vertical={false} stroke="#f1f5f9" strokeWidth={1} />
                          <XAxis dataKey="date" tick={{ fontSize: 12, fill: '#64748b' }} tickMargin={10} axisLine={false} tickLine={false} />
                          <YAxis domain={[0, 25]} ticks={[0, 5, 10, 15, 20, 25]} tickFormatter={(val) => `${val} câu`} tick={{ fontSize: 11, fill: '#94a3b8' }} width={55} axisLine={false} tickLine={false} />
                          <Tooltip content={<GrowthTooltip maxScore={25} dataKeyName="readingScore" data={chartData} skillName="Reading & Writing" />} />
                          <ReferenceLine y={userTarget.readingMinScore} stroke="#f59e0b" strokeWidth={1.5} strokeDasharray="5 5" label={{ position: 'insideTopRight', value: `Mục tiêu: ${userTarget.readingMinScore} câu (${userTarget.readingShields} khiên)`, fill: '#d97706', fontSize: 11, fontWeight: 700 }} />
                          <Line type="monotone" name="Reading & Writing" dataKey="readingScore" stroke="url(#reading-growth-gradient)" strokeWidth={3.5} dot={(props: any) => renderCustomDot(props, chartData, 'readingScore', 25)} activeDot={(props: any) => renderActiveDot(props, chartData, 'readingScore', 25)} />
                        </LineChart>
                      </ResponsiveContainer>
                    </div>
                    {readingDropInfo && (
                      readingDropInfo.type === 'consecutive' ? (
                        <div className="mt-4 p-4 rounded-2xl bg-sky-50 border border-sky-200 flex flex-col gap-3">
                          <div className="flex items-start gap-3">
                            <div className="w-8 h-8 rounded-xl bg-sky-100 text-sky-600 flex items-center justify-center shrink-0">
                              <BookOpenIcon className="w-[18px] h-[18px]" />
                            </div>
                            <div>
                              <p className="text-sm font-bold text-sky-900">Điểm Reading &amp; Writing đang giảm dần qua 3 bài gần nhất</p>
                              <p className="text-xs text-sky-700 mt-0.5 font-medium">Hãy dành thời gian ôn lại lỗi sai cũ trước khi làm thêm đề mới — bạn sẽ tiến bộ nhanh thôi!</p>
                            </div>
                          </div>
                          <button
                            type="button"
                            onClick={() => navigate('/practice/personalization?round=READING&topic=ALL')}
                            className="self-start px-4 py-2 rounded-xl bg-sky-600 hover:bg-sky-700 text-white text-xs font-bold transition-colors cursor-pointer shadow-xs active:scale-95"
                          >
                            Ôn luyện Reading &amp; Writing ngay
                          </button>
                        </div>
                      ) : (
                        <div className="mt-4 p-3.5 rounded-2xl bg-amber-50 border border-amber-200 flex items-start gap-3">
                          <SparklesIcon className="w-5 h-5 text-amber-500 shrink-0 mt-0.5" />
                          <p className="text-xs font-semibold text-amber-800">
                            Bài này Reading &amp; Writing giảm {readingDropInfo.drop} câu so với lần trước. Không sao, giữ vững tinh thần — bài tiếp theo bạn sẽ làm tốt hơn!
                          </p>
                        </div>
                      )
                    )}
                  </>
                ) : (
                  <div className="py-12">
                    <p className="text-sm font-semibold text-slate-500">Hãy bắt đầu làm bài thi khi sẵn sàng để xem sự tiến bộ nhé!</p>
                  </div>
                )}
              </div>
            </div>

          </div>
        </div>
      </main>

      {/* ── Modal Thay đổi mục tiêu khiên ── */}
      {isEditingTarget && user?.id && (
        <TargetSelectionScreen
          userId={Number(user.id)}
          initialListeningShields={userTarget.listeningShields}
          initialReadingShields={userTarget.readingShields}
          isModal={true}
          onConfirm={(updated) => {
            setUserTarget(updated);
            setIsEditingTarget(false);
          }}
          onCancel={() => setIsEditingTarget(false)}
        />
      )}
    </div>
  );
};

export default ExamStatsPage;
