import React, { useEffect, useState } from 'react';
import { adminApi } from '../api/adminApi';
import type { DecliningStudent } from '../api/adminApi';
import {
  ArrowPathIcon,
  ArrowTrendingDownIcon,
  ExclamationTriangleIcon,
  UserCircleIcon,
} from '@heroicons/react/24/outline';

export const AdminUsers: React.FC = () => {
  const [rolesCount, setRolesCount] = useState<Record<string, number> | null>(null);
  const [declining, setDeclining] = useState<DecliningStudent[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetchData = async () => {
    setLoading(true);
    setError(null);
    try {
      const [rolesData, decliningData] = await Promise.all([
        adminApi.getRolesCount(),
        adminApi.getDecliningStudents(),
      ]);
      setRolesCount(rolesData);
      setDeclining(decliningData);
    } catch (err: any) {
      console.error('Lỗi khi tải dữ liệu:', err);
      setError('Không thể tải dữ liệu');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchData();
  }, []);

  const formatDate = (dateStr: string) => {
    const d = new Date(dateStr);
    return d.toLocaleDateString('vi-VN', {
      day: '2-digit',
      month: '2-digit',
      year: 'numeric',
    });
  };

  return (
    <div className="flex-1 flex flex-col space-y-8">
      <div className="flex items-center justify-between">
        <div>
          <h2 className="text-3xl font-display font-extrabold text-slate-800 tracking-tight">
            Quản lý Người dùng
          </h2>
          <p className="text-slate-500 font-medium mt-1">
            Theo dõi học sinh có kết quả thi giảm liên tục
          </p>
        </div>

        <button
          onClick={fetchData}
          disabled={loading}
          className="flex items-center gap-2 px-4 py-2 rounded-xl bg-white border-2 border-slate-200 text-slate-600 font-bold text-xs uppercase tracking-wider hover:bg-slate-50 hover:border-slate-300 active:scale-95 transition disabled:opacity-50"
        >
          <ArrowPathIcon className={`w-4 h-4 ${loading ? 'animate-spin' : ''}`} />
          Làm mới
        </button>
      </div>

      {error && (
        <div className="p-4 bg-red-50 text-red-500 rounded-xl font-medium text-sm">
          {error}
        </div>
      )}

      {/* Block 1: Total Users */}
      <div className="space-y-4">
        <div className="flex items-center gap-4">
          <h3 className="text-sm font-bold text-slate-400 uppercase tracking-widest shrink-0">Total Users</h3>
          <div className="h-px bg-slate-200 flex-1"></div>
        </div>
        <div className="grid grid-cols-2 gap-4 max-w-md text-slate-700 font-medium">
          <div className="flex justify-between items-center bg-white p-4 rounded-xl border border-slate-100 shadow-sm">
            <span>Parents</span>
            <span className="font-bold text-slate-900">{loading ? '...' : (rolesCount?.parents ?? 0).toLocaleString('vi-VN')}</span>
          </div>
          <div className="flex justify-between items-center bg-white p-4 rounded-xl border border-slate-100 shadow-sm">
            <span>Children</span>
            <span className="font-bold text-slate-900">{loading ? '...' : (rolesCount?.children ?? 0).toLocaleString('vi-VN')}</span>
          </div>
        </div>
      </div>

      {/* Block 2: Declining Students */}
      <div className="space-y-4">
        <div className="flex items-center gap-4">
          <h3 className="text-sm font-bold text-slate-400 uppercase tracking-widest shrink-0">
            Học sinh có điểm giảm liên tục
          </h3>
          <div className="h-px bg-slate-200 flex-1"></div>
          {!loading && (
            <span className="text-xs font-bold text-red-500 bg-red-50 px-2.5 py-1 rounded-full shrink-0">
              {declining.length} học sinh
            </span>
          )}
        </div>

        {loading ? (
          <div className="flex items-center justify-center py-12 gap-3 text-slate-400">
            <ArrowPathIcon className="w-6 h-6 animate-spin" />
            <span className="text-sm font-medium">Đang tải...</span>
          </div>
        ) : declining.length === 0 ? (
          <div className="flex flex-col items-center justify-center py-12 gap-3 text-center bg-white rounded-2xl border border-slate-100">
            <div className="w-12 h-12 rounded-full bg-emerald-50 flex items-center justify-center">
              <ExclamationTriangleIcon className="w-6 h-6 text-emerald-500" />
            </div>
            <p className="text-sm font-semibold text-slate-500">
              Không có học sinh nào có điểm giảm liên tục 3 bài thi trở lên.
            </p>
          </div>
        ) : (
          <div className="space-y-3">
            {declining.map((student) => (
              <div
                key={student.userId}
                className="bg-white rounded-2xl border border-slate-100 shadow-sm p-5 hover:shadow-md transition-shadow"
              >
                {/* Student info row */}
                <div className="flex items-center justify-between gap-4 mb-4">
                  <div className="flex items-center gap-3">
                    {student.avatarUrl ? (
                      <img
                        src={student.avatarUrl}
                        alt={student.username}
                        className="w-10 h-10 rounded-full object-cover border-2 border-slate-100"
                      />
                    ) : (
                      <UserCircleIcon className="w-10 h-10 text-slate-300" />
                    )}
                    <div>
                      <h4 className="text-sm font-bold text-slate-800">{student.username}</h4>
                      <span className="text-xs text-slate-400">ID: {student.userId}</span>
                    </div>
                  </div>

                  <div className="flex items-center gap-2">
                    <ArrowTrendingDownIcon className="w-5 h-5 text-red-500" />
                    <span className="text-sm font-bold text-red-600 bg-red-50 px-3 py-1 rounded-full">
                      Giảm {student.consecutiveDrops} bài liên tục
                    </span>
                  </div>
                </div>

                {/* Score timeline */}
                <div className="flex items-end gap-2 overflow-x-auto pb-1">
                  {student.recentScores.map((score, idx) => {
                    const pct = Math.round((score.totalCorrect / score.totalQuestions) * 100);
                    const isLast = idx === student.recentScores.length - 1;
                    const prevPct = idx > 0
                      ? Math.round((student.recentScores[idx - 1].totalCorrect / student.recentScores[idx - 1].totalQuestions) * 100)
                      : null;
                    const dropped = prevPct !== null && pct < prevPct;

                    return (
                      <div key={idx} className="flex items-center gap-2">
                        <div className={`flex flex-col items-center gap-1 px-3 py-2 rounded-xl border min-w-[100px] ${
                          isLast
                            ? 'bg-red-50 border-red-200'
                            : idx === 0
                            ? 'bg-slate-50 border-slate-200'
                            : 'bg-amber-50 border-amber-200'
                        }`}>
                          <span className="text-[10px] font-semibold text-slate-400 truncate max-w-[90px]" title={score.examTitle}>
                            {score.examTitle}
                          </span>
                          <span className={`text-lg font-black ${
                            isLast ? 'text-red-600' : idx === 0 ? 'text-slate-700' : 'text-amber-600'
                          }`}>
                            {score.totalCorrect}/{score.totalQuestions}
                          </span>
                          <span className="text-[10px] text-slate-400">{formatDate(score.completedAt)}</span>
                        </div>
                        {idx < student.recentScores.length - 1 && (
                          <ArrowTrendingDownIcon className="w-4 h-4 text-red-400 shrink-0" />
                        )}
                      </div>
                    );
                  })}
                </div>
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  );
};
