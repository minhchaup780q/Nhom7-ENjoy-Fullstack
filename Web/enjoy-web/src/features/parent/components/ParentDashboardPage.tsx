import React, { useEffect, useState } from 'react';
import { useNavigate } from 'react-router-dom';
import {
  UserGroupIcon,
  FireIcon,
  ClockIcon,
  CheckCircleIcon,
  ExclamationTriangleIcon,
  ChartBarIcon,
  TrophyIcon,
  ShieldCheckIcon,
  SparklesIcon,
  ArrowRightIcon,
  UserPlusIcon,
  BookOpenIcon,
  LightBulbIcon,
  ArrowPathIcon,
  EnvelopeIcon,
  AdjustmentsHorizontalIcon,
} from '@heroicons/react/24/solid';
import { useAuthStore } from '../../auth/store/useAuthStore';
import { familyApi, type FamilyMember } from '../../profile/services/familyApi';
import { FamilyManagementModal } from '../../profile/components/FamilyManagementModal';
import {
  parentApi,
  type ParentChildSummary,
  type ParentWeeklyInsight,
} from '../services/parentApi';

const formatDuration = (seconds: number): string => {
  if (!seconds || seconds <= 0) return '0 phút';
  const mins = Math.round(seconds / 60);
  if (mins < 60) return `${mins} phút`;
  const hrs = Math.floor(mins / 60);
  const rem = mins % 60;
  return rem > 0 ? `${hrs}g ${rem}p` : `${hrs} giờ`;
};

export const ParentDashboardPage: React.FC = () => {
  const { user } = useAuthStore();
  const navigate = useNavigate();

  const [linkedChildren, setLinkedChildren] = useState<FamilyMember[]>([]);
  const [selectedChildId, setSelectedChildId] = useState<number | null>(null);
  const [summary, setSummary] = useState<ParentChildSummary | null>(null);
  const [loadingChildren, setLoadingChildren] = useState(true);
  const [loadingSummary, setLoadingSummary] = useState(false);
  const [summaryError, setSummaryError] = useState<string | null>(null);
  const [isFamilyModalOpen, setIsFamilyModalOpen] = useState(false);
  const [aiInsight, setAiInsight] = useState<ParentWeeklyInsight | null>(null);
  const [loadingInsight, setLoadingInsight] = useState(false);

  // Cài đặt mục tiêu & Báo cáo email
  const [editListeningShields, setEditListeningShields] = useState(4);
  const [editReadingShields, setEditReadingShields] = useState(4);
  const [savingTarget, setSavingTarget] = useState(false);
  const [targetSavedMsg, setTargetSavedMsg] = useState<string | null>(null);
  const [sendingEmail, setSendingEmail] = useState(false);
  const [emailReportMsg, setEmailReportMsg] = useState<string | null>(null);

  const loadChildren = async () => {
    setLoadingChildren(true);
    try {
      const res = await familyApi.getOverview();
      const list = res.linkedMembers || [];
      setLinkedChildren(list);
      if (list.length > 0) {
        setSelectedChildId((prev) =>
          prev && list.some((c) => c.studentId === prev) ? prev : list[0].studentId
        );
      } else {
        setSelectedChildId(null);
        setSummary(null);
      }
    } catch {
      setLinkedChildren([]);
    } finally {
      setLoadingChildren(false);
    }
  };

  useEffect(() => {
    loadChildren();
  }, []);

  const loadChildSummary = (childId: number) => {
    setLoadingSummary(true);
    setSummaryError(null);
    setAiInsight(null);
    setTargetSavedMsg(null);
    setEmailReportMsg(null);
    parentApi
      .getChildSummary(childId)
      .then((data) => {
        setSummary(data);
        if (data.examTarget) {
          setEditListeningShields(data.examTarget.listeningShields ?? 4);
          setEditReadingShields(data.examTarget.readingShields ?? 4);
        }
      })
      .catch((err) => {
        setSummary(null);
        setSummaryError(err?.message || 'Không thể tải dữ liệu học tập của bé.');
      })
      .finally(() => setLoadingSummary(false));
  };

  useEffect(() => {
    if (!selectedChildId) return;
    loadChildSummary(selectedChildId);
  }, [selectedChildId]);

  const selectedChild = linkedChildren.find((c) => c.studentId === selectedChildId) || null;
  const recentExams = summary?.vocabStats?.examHistories || [];
  const latestExam = recentExams.length > 0 ? recentExams[recentExams.length - 1] : null;
  const weakTopics = (summary?.vocabStats?.topics || []).filter((t) => t.weakCount > 0);

  const handleGenerateInsight = async () => {
    if (!summary || !selectedChild) return;
    setLoadingInsight(true);
    try {
      const insight = await parentApi.getAiWeeklyInsight({
        childName: selectedChild.studentName || 'Bé',
        currentStreak: summary.currentStreak,
        weeklyStudyMinutes: Math.round((summary.weeklyStudySeconds || 0) / 60),
        completedSessionsCount: summary.completedSessionsCount,
        weakTopics: weakTopics.map((t) => t.topicName),
        weakWords: (summary.weakWords || []).map((w) => w.word),
        latestExamSummary: latestExam
          ? `${latestExam.examTitle} (Nghe ${latestExam.listeningScore}/20, Đọc ${latestExam.readingScore}/25)`
          : '',
      });
      setAiInsight(insight);
    } finally {
      setLoadingInsight(false);
    }
  };

  const handleSaveTarget = async () => {
    if (!selectedChildId) return;
    setSavingTarget(true);
    setTargetSavedMsg(null);
    try {
      const updated = await parentApi.updateChildTarget(
        selectedChildId,
        editListeningShields,
        editReadingShields
      );
      setSummary((prev) => (prev ? { ...prev, examTarget: updated } : prev));
      setTargetSavedMsg('Đã cập nhật mục tiêu cho bé!');
    } catch {
      setTargetSavedMsg('Không thể lưu mục tiêu lúc này.');
    } finally {
      setSavingTarget(false);
    }
  };

  const handleSendWeeklyEmail = async () => {
    if (!summary || !selectedChild || !user?.email) {
      setEmailReportMsg('Tài khoản phụ huynh chưa có email để gửi báo cáo.');
      return;
    }
    setSendingEmail(true);
    setEmailReportMsg(null);
    try {
      const res = await parentApi.sendWeeklyReportEmail({
        recipientEmail: user.email,
        parentName: user.username || 'Phụ huynh',
        childName: selectedChild.studentName || 'Bé',
        currentStreak: summary.currentStreak,
        weeklyMinutes: Math.round((summary.weeklyStudySeconds || 0) / 60),
        completedSessions: summary.completedSessionsCount,
        weakTopics: weakTopics.map((t) => `${t.topicName} (${t.weakCount})`).join(', '),
        latestExamSummary: latestExam
          ? `${latestExam.examTitle} (Nghe ${latestExam.listeningScore}/20, Đọc ${latestExam.readingScore}/25)`
          : '',
        aiAdvice: aiInsight
          ? `${aiInsight.improvements} ${aiInsight.homeActivities.join(' ')}`
          : '',
      });
      setEmailReportMsg(res?.message || `Đã gửi báo cáo về ${user.email}`);
    } catch {
      setEmailReportMsg('Không thể gửi email báo cáo lúc này (kiểm tra auth-service).');
    } finally {
      setSendingEmail(false);
    }
  };

  return (
    <div className="min-h-screen bg-[#f8fafc] pb-16">
      <div className="max-w-6xl mx-auto px-4 sm:px-6 py-6 sm:py-8 space-y-6">
        {/* Header Góc Phụ Huynh */}
        <div className="bg-white rounded-3xl border border-slate-200/90 p-5 sm:p-7 shadow-xs flex flex-col md:flex-row md:items-center justify-between gap-4">
          <div className="flex items-start gap-4 min-w-0">
            <div className="w-12 h-12 sm:w-14 sm:h-14 rounded-2xl bg-gradient-to-br from-sky-500 to-indigo-600 text-white flex items-center justify-center shrink-0 shadow-md shadow-sky-500/20">
              <UserGroupIcon className="w-7 h-7" />
            </div>
            <div className="min-w-0">
              <span className="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full bg-sky-50 text-sky-700 border border-sky-200 text-[11px] font-extrabold uppercase tracking-wider mb-1">
                Góc Phụ Huynh
              </span>
              <h1 className="text-xl sm:text-2xl font-display font-black text-slate-900 tracking-tight">
                Xin chào, {user?.username || 'Phụ huynh'}
              </h1>
              <p className="text-xs sm:text-sm text-slate-500 mt-0.5">
                Theo dõi chuyên cần, điểm thi Cambridge Pre-A1 và điểm yếu cần ôn của con.
              </p>
            </div>
          </div>

          <button
            type="button"
            onClick={() => setIsFamilyModalOpen(true)}
            className="w-full md:w-auto shrink-0 px-5 py-3 rounded-2xl bg-sky-600 hover:bg-sky-700 text-white font-display font-bold text-xs sm:text-sm shadow-xs transition-all flex items-center justify-center gap-2 cursor-pointer active:scale-95"
          >
            <UserPlusIcon className="w-4 h-4 shrink-0" />
            <span>Quản lý liên kết con</span>
          </button>
        </div>

        {/* Danh sách chọn con */}
        {loadingChildren ? (
          <div className="bg-white rounded-3xl border border-slate-200 p-12 flex flex-col items-center justify-center gap-3 text-slate-400">
            <div className="w-8 h-8 border-4 border-sky-500 border-t-transparent rounded-full animate-spin" />
            <span className="text-sm font-semibold">Đang tải danh sách tài khoản con...</span>
          </div>
        ) : linkedChildren.length === 0 ? (
          <div className="bg-white rounded-3xl border border-dashed border-slate-300 p-8 sm:p-12 text-center space-y-4">
            <div className="w-16 h-16 rounded-2xl bg-sky-50 text-sky-600 flex items-center justify-center mx-auto">
              <UserGroupIcon className="w-8 h-8" />
            </div>
            <div className="max-w-md mx-auto space-y-1.5">
              <h2 className="text-lg font-display font-bold text-slate-900">
                Chưa có tài khoản con nào được liên kết
              </h2>
              <p className="text-sm text-slate-500 leading-relaxed">
                Hãy gửi lời mời liên kết qua email của bé để bắt đầu theo dõi tiến độ học tập và kết quả thi.
              </p>
            </div>
            <button
              type="button"
              onClick={() => setIsFamilyModalOpen(true)}
              className="px-6 py-3 rounded-2xl bg-sky-600 hover:bg-sky-700 text-white font-display font-bold text-sm shadow-xs cursor-pointer inline-flex items-center gap-2"
            >
              <UserPlusIcon className="w-4 h-4" />
              <span>Liên kết tài khoản con ngay</span>
            </button>
          </div>
        ) : (
          <>
            {/* Tabs chọn con */}
            <div className="flex items-center gap-2 flex-wrap">
              {linkedChildren.map((child) => {
                const active = child.studentId === selectedChildId;
                return (
                  <button
                    key={child.id}
                    type="button"
                    onClick={() => setSelectedChildId(child.studentId)}
                    className={`px-4 py-2.5 rounded-2xl font-display font-bold text-xs sm:text-sm transition-all flex items-center gap-2.5 cursor-pointer border ${
                      active
                        ? 'bg-sky-600 text-white border-sky-600 shadow-sm'
                        : 'bg-white text-slate-700 border-slate-200 hover:bg-sky-50'
                    }`}
                  >
                    <span className="w-6 h-6 rounded-full bg-white/20 flex items-center justify-center text-xs font-black border border-current/20">
                      {(child.studentName || 'B')[0].toUpperCase()}
                    </span>
                    <span>{child.studentName}</span>
                  </button>
                );
              })}
            </div>

            {loadingSummary ? (
              <div className="bg-white rounded-3xl border border-slate-200 p-12 flex flex-col items-center justify-center gap-3 text-slate-400">
                <div className="w-8 h-8 border-4 border-sky-500 border-t-transparent rounded-full animate-spin" />
                <span className="text-sm font-semibold">
                  Đang tổng hợp dữ liệu học tập của {selectedChild?.studentName}...
                </span>
              </div>
            ) : summaryError || !summary ? (
              <div className="bg-white rounded-3xl border border-rose-200 p-8 text-center space-y-3">
                <ExclamationTriangleIcon className="w-10 h-10 text-rose-500 mx-auto" />
                <p className="text-sm font-bold text-slate-800">
                  {summaryError || 'Không thể tải dữ liệu học tập của bé.'}
                </p>
                <p className="text-xs text-slate-500">
                  Vui lòng kiểm tra `learning-service` và `user-service` đã khởi động lại sau khi cập nhật code mới.
                </p>
                <button
                  type="button"
                  onClick={() => selectedChildId && loadChildSummary(selectedChildId)}
                  className="px-5 py-2.5 rounded-2xl bg-sky-600 hover:bg-sky-700 text-white text-xs font-bold cursor-pointer inline-flex items-center gap-2"
                >
                  <ArrowPathIcon className="w-4 h-4" />
                  <span>Thử lại</span>
                </button>
              </div>
            ) : (
              <>
                {/* 4 KPI Cards */}
                <div className="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-4">
                  <div className="bg-white rounded-3xl border border-slate-200/90 p-5 shadow-xs flex items-center gap-4">
                    <div className="w-12 h-12 rounded-2xl bg-amber-50 text-amber-500 flex items-center justify-center shrink-0">
                      <FireIcon className="w-6 h-6" />
                    </div>
                    <div className="min-w-0">
                      <p className="text-xs font-bold text-slate-400 uppercase tracking-wider">Chuỗi Streak</p>
                      <p className="text-2xl font-display font-black text-slate-900">
                        {summary.currentStreak} ngày
                      </p>
                      <p className="text-[11px] text-slate-500">Kỷ lục: {summary.longestStreak} ngày</p>
                    </div>
                  </div>

                  <div className="bg-white rounded-3xl border border-slate-200/90 p-5 shadow-xs flex items-center gap-4">
                    <div className="w-12 h-12 rounded-2xl bg-sky-50 text-sky-600 flex items-center justify-center shrink-0">
                      <ClockIcon className="w-6 h-6" />
                    </div>
                    <div className="min-w-0">
                      <p className="text-xs font-bold text-slate-400 uppercase tracking-wider">Học 7 ngày qua</p>
                      <p className="text-2xl font-display font-black text-slate-900">
                        {formatDuration(summary.weeklyStudySeconds)}
                      </p>
                      <p className="text-[11px] text-slate-500">
                        Tổng cộng: {formatDuration(summary.totalStudySeconds)}
                      </p>
                    </div>
                  </div>

                  <div className="bg-white rounded-3xl border border-slate-200/90 p-5 shadow-xs flex items-center gap-4">
                    <div className="w-12 h-12 rounded-2xl bg-emerald-50 text-emerald-600 flex items-center justify-center shrink-0">
                      <CheckCircleIcon className="w-6 h-6" />
                    </div>
                    <div className="min-w-0">
                      <p className="text-xs font-bold text-slate-400 uppercase tracking-wider">Bài đã xong</p>
                      <p className="text-2xl font-display font-black text-slate-900">
                        {summary.completedSessionsCount}
                      </p>
                      <p className="text-[11px] text-slate-500">Vòng học hoàn thành</p>
                    </div>
                  </div>

                  <div className="bg-white rounded-3xl border border-slate-200/90 p-5 shadow-xs flex items-center gap-4">
                    <div className="w-12 h-12 rounded-2xl bg-rose-50 text-rose-500 flex items-center justify-center shrink-0">
                      <ExclamationTriangleIcon className="w-6 h-6" />
                    </div>
                    <div className="min-w-0">
                      <p className="text-xs font-bold text-slate-400 uppercase tracking-wider">Cần ôn tập</p>
                      <p className="text-2xl font-display font-black text-slate-900">
                        {summary.needsReviewMistakesCount + (summary.weakWords?.length || 0)}
                      </p>
                      <p className="text-[11px] text-slate-500">
                        {summary.needsReviewMistakesCount} câu sai · {summary.weakWords?.length || 0} từ yếu
                      </p>
                    </div>
                  </div>
                </div>

                {/* Chi tiết mục tiêu Cambridge & Điểm yếu */}
                <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
                  {/* Cột trái: Mục tiêu & Bài thi gần nhất */}
                  <div className="lg:col-span-6 bg-white rounded-3xl border border-slate-200/90 p-6 shadow-xs space-y-5">
                    <div className="flex items-center justify-between gap-2">
                      <div className="flex items-center gap-2.5">
                        <TrophyIcon className="w-5 h-5 text-amber-500" />
                        <h2 className="text-lg font-display font-bold text-slate-900">
                          Mục tiêu &amp; Kết quả Pre-A1
                        </h2>
                      </div>
                      <button
                        type="button"
                        onClick={() => navigate(`/parent/stats?childId=${selectedChildId}`)}
                        className="text-xs font-bold text-sky-600 hover:text-sky-700 inline-flex items-center gap-1 cursor-pointer"
                      >
                        <span>Xem chi tiết</span>
                        <ArrowRightIcon className="w-3.5 h-3.5" />
                      </button>
                    </div>

                    <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                      <div className="p-4 rounded-2xl bg-sky-50/70 border border-sky-100 space-y-1.5">
                        <span className="text-xs font-bold text-sky-700">Mục tiêu Listening</span>
                        <div className="flex items-center gap-1">
                          {Array.from({ length: 5 }).map((_, i) => (
                            <ShieldCheckIcon
                              key={i}
                              className={`w-5 h-5 ${
                                i < (summary.examTarget?.listeningShields ?? 4)
                                  ? 'text-amber-500'
                                  : 'text-slate-300'
                              }`}
                            />
                          ))}
                        </div>
                        <p className="text-xs text-slate-600 font-semibold">
                          Tối thiểu {summary.examTarget?.listeningMinScore ?? 16}/20 điểm
                        </p>
                      </div>

                      <div className="p-4 rounded-2xl bg-indigo-50/70 border border-indigo-100 space-y-1.5">
                        <span className="text-xs font-bold text-indigo-700">Mục tiêu Reading</span>
                        <div className="flex items-center gap-1">
                          {Array.from({ length: 5 }).map((_, i) => (
                            <ShieldCheckIcon
                              key={i}
                              className={`w-5 h-5 ${
                                i < (summary.examTarget?.readingShields ?? 4)
                                  ? 'text-amber-500'
                                  : 'text-slate-300'
                              }`}
                            />
                          ))}
                        </div>
                        <p className="text-xs text-slate-600 font-semibold">
                          Tối thiểu {summary.examTarget?.readingMinScore ?? 19}/25 điểm
                        </p>
                      </div>
                    </div>

                    {latestExam ? (
                      <div className="p-4 rounded-2xl bg-slate-50 border border-slate-200/80 flex items-center justify-between gap-3">
                        <div className="min-w-0">
                          <p className="text-xs font-bold text-slate-400 uppercase">Bài thi gần nhất</p>
                          <p className="text-sm font-bold text-slate-800 truncate">{latestExam.examTitle}</p>
                        </div>
                        <div className="text-right shrink-0">
                          <p className="text-sm font-black text-sky-600">
                            Nghe {latestExam.listeningScore}/20 · Đọc {latestExam.readingScore}/25
                          </p>
                        </div>
                      </div>
                    ) : (
                      <div className="p-4 rounded-2xl bg-slate-50 border border-slate-200/80 text-xs text-slate-500 font-medium">
                        Bé chưa làm bài thi thử Cambridge Pre-A1 nào.
                      </div>
                    )}

                    {/* Điều chỉnh mục tiêu của con */}
                    <div className="pt-3 border-t border-slate-100 space-y-3">
                      <div className="flex items-center justify-between gap-2">
                        <span className="inline-flex items-center gap-1.5 text-xs font-bold text-slate-700">
                          <AdjustmentsHorizontalIcon className="w-4 h-4 text-sky-600" />
                          <span>Điều chỉnh mục tiêu khiên của con</span>
                        </span>
                        {targetSavedMsg && (
                          <span className="text-[11px] font-bold text-emerald-600">{targetSavedMsg}</span>
                        )}
                      </div>
                      <div className="flex flex-col sm:flex-row items-stretch sm:items-center gap-2.5">
                        <label className="flex-1 flex items-center justify-between gap-2 px-3 py-2 rounded-xl bg-slate-50 border border-slate-200 text-xs font-semibold text-slate-700">
                          <span>Listening:</span>
                          <select
                            value={editListeningShields}
                            onChange={(e) => setEditListeningShields(Number(e.target.value))}
                            className="bg-transparent font-bold text-sky-700 outline-none cursor-pointer"
                          >
                            {[1, 2, 3, 4, 5].map((n) => (
                              <option key={n} value={n}>{n} khiên</option>
                            ))}
                          </select>
                        </label>
                        <label className="flex-1 flex items-center justify-between gap-2 px-3 py-2 rounded-xl bg-slate-50 border border-slate-200 text-xs font-semibold text-slate-700">
                          <span>Reading:</span>
                          <select
                            value={editReadingShields}
                            onChange={(e) => setEditReadingShields(Number(e.target.value))}
                            className="bg-transparent font-bold text-indigo-700 outline-none cursor-pointer"
                          >
                            {[1, 2, 3, 4, 5].map((n) => (
                              <option key={n} value={n}>{n} khiên</option>
                            ))}
                          </select>
                        </label>
                        <button
                          type="button"
                          onClick={handleSaveTarget}
                          disabled={savingTarget}
                          className="px-4 py-2 rounded-xl bg-sky-600 hover:bg-sky-700 disabled:opacity-50 text-white text-xs font-bold cursor-pointer shrink-0"
                        >
                          {savingTarget ? 'Đang lưu...' : 'Lưu mục tiêu'}
                        </button>
                      </div>
                    </div>
                  </div>

                  {/* Cột phải: Cảnh báo điểm yếu & từ vựng hay sai */}
                  <div className="lg:col-span-6 bg-white rounded-3xl border border-slate-200/90 p-6 shadow-xs space-y-4">
                    <div className="flex items-center justify-between gap-2">
                      <div className="flex items-center gap-2.5">
                        <BookOpenIcon className="w-5 h-5 text-rose-500" />
                        <h2 className="text-lg font-display font-bold text-slate-900">
                          Điểm yếu cần lưu ý
                        </h2>
                      </div>
                      <button
                        type="button"
                        onClick={() => navigate(`/parent/stats?childId=${selectedChildId}`)}
                        className="inline-flex items-center gap-1 text-xs font-bold text-slate-500 hover:text-sky-600 cursor-pointer"
                      >
                        <ChartBarIcon className="w-4 h-4" />
                        <span>Biểu đồ</span>
                      </button>
                    </div>

                    {weakTopics.length > 0 && (
                      <div className="space-y-2">
                        <p className="text-xs font-bold text-slate-500 uppercase tracking-wider">
                          Chủ đề bé hay sai
                        </p>
                        <div className="flex flex-wrap gap-2">
                          {weakTopics.map((t) => (
                            <span
                              key={t.topicName}
                              className="px-3 py-1 rounded-xl bg-amber-50 border border-amber-200 text-amber-800 text-xs font-bold"
                            >
                              {t.topicName} ({t.weakCount} từ)
                            </span>
                          ))}
                        </div>
                      </div>
                    )}

                    {summary.weakWords && summary.weakWords.length > 0 ? (
                      <div className="space-y-2">
                        <p className="text-xs font-bold text-slate-500 uppercase tracking-wider">
                          Từ vựng cần ôn lại
                        </p>
                        <div className="flex flex-wrap gap-2">
                          {summary.weakWords.map((w, idx) => (
                            <span
                              key={`${w.word}-${idx}`}
                              className="px-3 py-1.5 rounded-xl bg-rose-50 border border-rose-200 text-rose-700 text-xs font-bold"
                            >
                              {w.word}
                            </span>
                          ))}
                        </div>
                      </div>
                    ) : (
                      <div className="p-4 rounded-2xl bg-emerald-50 border border-emerald-200 text-emerald-700 text-xs font-bold flex items-center gap-2">
                        <SparklesIcon className="w-4 h-4 shrink-0" />
                        <span>Tuyệt vời! Hiện tại bé chưa có từ vựng yếu nào cần cảnh báo.</span>
                      </div>
                    )}
                  </div>
                </div>

                {/* Nhận xét & Gợi ý đồng hành từ AI */}
                <div className="bg-gradient-to-br from-sky-50 via-white to-indigo-50/70 rounded-3xl border border-sky-200/90 p-6 shadow-xs space-y-4">
                  <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                    <div className="flex items-center gap-3">
                      <div className="w-10 h-10 rounded-2xl bg-sky-600 text-white flex items-center justify-center shrink-0 shadow-xs">
                        <SparklesIcon className="w-5 h-5" />
                      </div>
                      <div>
                        <h2 className="text-lg font-display font-bold text-slate-900">
                          Nhận xét tuần &amp; Gợi ý đồng hành cùng con
                        </h2>
                        <p className="text-xs text-slate-500">
                          AI tổng hợp từ dữ liệu học, điểm thi và từ vựng yếu của {selectedChild?.studentName}
                        </p>
                      </div>
                    </div>

                    <div className="flex flex-wrap items-center gap-2">
                      <button
                        type="button"
                        onClick={handleGenerateInsight}
                        disabled={loadingInsight}
                        className="flex-1 sm:flex-none shrink-0 px-4 py-2.5 rounded-2xl bg-sky-600 hover:bg-sky-700 disabled:opacity-60 text-white font-display font-bold text-xs shadow-xs transition-all flex items-center justify-center gap-2 cursor-pointer"
                      >
                        <ArrowPathIcon className={`w-4 h-4 ${loadingInsight ? 'animate-spin' : ''}`} />
                        <span>{aiInsight ? 'Cập nhật nhận xét' : 'Tạo nhận xét AI'}</span>
                      </button>
                      <button
                        type="button"
                        onClick={handleSendWeeklyEmail}
                        disabled={sendingEmail}
                        className="flex-1 sm:flex-none shrink-0 px-4 py-2.5 rounded-2xl bg-white hover:bg-sky-50 disabled:opacity-60 text-sky-700 border border-sky-200 font-display font-bold text-xs shadow-xs transition-all flex items-center justify-center gap-2 cursor-pointer"
                      >
                        <EnvelopeIcon className="w-4 h-4" />
                        <span>{sendingEmail ? 'Đang gửi...' : 'Gửi báo cáo Email'}</span>
                      </button>
                    </div>
                  </div>
                  {emailReportMsg && (
                    <div className="px-4 py-2.5 rounded-xl bg-white border border-sky-200 text-xs font-semibold text-sky-800">
                      {emailReportMsg}
                    </div>
                  )}

                  {aiInsight ? (
                    <div className="grid grid-cols-1 md:grid-cols-3 gap-4 pt-1">
                      <div className="bg-white rounded-2xl border border-emerald-200/80 p-4 space-y-1.5">
                        <span className="inline-flex items-center gap-1.5 text-xs font-extrabold text-emerald-700 uppercase">
                          <CheckCircleIcon className="w-4 h-4" />
                          Điểm làm tốt
                        </span>
                        <p className="text-xs sm:text-sm text-slate-700 leading-relaxed">
                          {aiInsight.strengths}
                        </p>
                      </div>

                      <div className="bg-white rounded-2xl border border-amber-200/80 p-4 space-y-1.5">
                        <span className="inline-flex items-center gap-1.5 text-xs font-extrabold text-amber-700 uppercase">
                          <ExclamationTriangleIcon className="w-4 h-4" />
                          Cần chú ý thêm
                        </span>
                        <p className="text-xs sm:text-sm text-slate-700 leading-relaxed">
                          {aiInsight.improvements}
                        </p>
                      </div>

                      <div className="bg-white rounded-2xl border border-sky-200/80 p-4 space-y-1.5">
                        <span className="inline-flex items-center gap-1.5 text-xs font-extrabold text-sky-700 uppercase">
                          <LightBulbIcon className="w-4 h-4" />
                          Gợi ý tại nhà
                        </span>
                        <ul className="space-y-1 text-xs sm:text-sm text-slate-700 list-disc pl-4">
                          {aiInsight.homeActivities.map((act, i) => (
                            <li key={i}>{act}</li>
                          ))}
                        </ul>
                      </div>
                    </div>
                  ) : (
                    <p className="text-xs sm:text-sm text-slate-500">
                      Nhấn <strong>"Tạo nhận xét AI"</strong> để xem tóm tắt tuần và gợi ý bài tập 5–10 phút ba mẹ có thể cùng bé luyện tập.
                    </p>
                  )}
                </div>
              </>
            )}
          </>
        )}
      </div>

      <FamilyManagementModal
        isOpen={isFamilyModalOpen}
        onClose={() => {
          setIsFamilyModalOpen(false);
          loadChildren();
        }}
        isParent={true}
        userEmail={user?.email}
      />
    </div>
  );
};
