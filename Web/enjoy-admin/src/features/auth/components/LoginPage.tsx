import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuthStore } from '../store/useAuthStore';
import { authApi } from '../api/authApi';
import { isAdminRole } from '../types';

export const LoginPage: React.FC = () => {
  const navigate = useNavigate();
  const setAuth = useAuthStore((s) => s.setAuth);

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError('');
    setLoading(true);
    try {
      const res = await authApi.login({ email, password });
      const user = res.user ?? { email, role: res.role };
      if (!isAdminRole(user.role)) {
        setError('Tài khoản này không có quyền truy cập trang Admin.');
        return;
      }
      setAuth(user, res.accessToken, res.refreshToken);
      navigate('/admin/dashboard', { replace: true });
    } catch {
      setError('Email hoặc mật khẩu không đúng.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="min-h-screen flex items-center justify-center bg-slate-50 p-4">
      <div className="w-full max-w-xl bg-white rounded-3xl border border-slate-200 shadow-xl px-14 py-12">
        <div className="text-center mb-10">
          <h1 className="text-4xl font-extrabold text-primary font-display tracking-wide">
            ENjoy Admin
          </h1>
          <p className="text-base text-slate-500 font-medium mt-2">Đăng nhập trang quản trị</p>
        </div>

        <form onSubmit={handleSubmit} className="flex flex-col gap-5">
          <div className="flex flex-col gap-2">
            <label className="text-sm font-bold text-slate-700">Email</label>
            <input
              type="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              required
              placeholder="admin@enjoy.vn"
              className="px-5 py-3.5 rounded-2xl border-2 border-slate-200 outline-none focus:border-primary text-sm font-medium transition"
            />
          </div>

          <div className="flex flex-col gap-2">
            <label className="text-sm font-bold text-slate-700">Mật khẩu</label>
            <input
              type="password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              required
              placeholder="••••••••"
              className="px-5 py-3.5 rounded-2xl border-2 border-slate-200 outline-none focus:border-primary text-sm font-medium transition"
            />
          </div>

          {error && (
            <p className="text-sm text-red-500 font-medium text-center">{error}</p>
          )}

          <button
            type="submit"
            disabled={loading}
            className="mt-2 py-3.5 rounded-2xl bg-primary hover:bg-primary-hover text-white font-extrabold text-sm uppercase tracking-wider transition disabled:opacity-50 cursor-pointer"
          >
            {loading ? 'Đang đăng nhập...' : 'Đăng nhập'}
          </button>
        </form>
      </div>
    </div>
  );
};
