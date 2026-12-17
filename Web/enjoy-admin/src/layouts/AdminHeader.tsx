import React, { useState, useEffect, useRef } from 'react';
import { NavLink, useNavigate } from 'react-router-dom';
import {
  Bars3Icon,
  UserIcon,
  KeyIcon,
  ArrowRightOnRectangleIcon,
} from '@heroicons/react/24/outline';
import { useAuthStore } from '../features/auth/store/useAuthStore';
import { profileApi, type AdminUserProfile } from '../features/admin/api/profileApi';
import { ChangePasswordModal } from '../features/auth/components/ChangePasswordModal';
import { LogoutConfirmModal } from '../features/auth/components/LogoutConfirmModal';

interface AdminHeaderProps {
  onOpenMenu: () => void;
}

export const AdminHeader: React.FC<AdminHeaderProps> = ({ onOpenMenu }) => {
  const { user, logout } = useAuthStore();
  const navigate = useNavigate();

  const [profile, setProfile] = useState<AdminUserProfile | null>(null);
  const [isUserMenuOpen, setIsUserMenuOpen] = useState(false);
  const [showChangePassword, setShowChangePassword] = useState(false);
  const [showLogout, setShowLogout] = useState(false);

  const menuRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    fetchProfile();
    window.addEventListener('enjoy_profile_updated', fetchProfile);
    return () => window.removeEventListener('enjoy_profile_updated', fetchProfile);
  }, []);

  useEffect(() => {
    if (!isUserMenuOpen) return;
    const handler = (e: MouseEvent) => {
      if (menuRef.current && !menuRef.current.contains(e.target as Node)) {
        setIsUserMenuOpen(false);
      }
    };
    document.addEventListener('mousedown', handler);
    return () => document.removeEventListener('mousedown', handler);
  }, [isUserMenuOpen]);

  const fetchProfile = async () => {
    try {
      const data = await profileApi.getProfile();
      setProfile(data);
    } catch {
      // fallback to auth store
    }
  };

  const handleConfirmLogout = () => {
    setShowLogout(false);
    logout();
    navigate('/login', { replace: true });
  };

  const avatarUrl = profile?.avatarUrl;
  const displayName = profile?.username || user?.username || user?.email?.split('@')[0] || 'Admin';
  const displayEmail = profile?.email || user?.email || '';
  const initial = displayName[0]?.toUpperCase() ?? 'A';

  return (
    <>
      <header className="sticky top-0 z-30 bg-white/95 backdrop-blur-md border-b border-slate-200 px-4 sm:px-6 h-14 flex items-center justify-between select-none shrink-0">
        {/* Left: mobile menu + branding */}
        <div className="flex items-center gap-3">
          <button
            type="button"
            onClick={onOpenMenu}
            className="w-9 h-9 rounded-xl border border-slate-200 text-slate-600 hover:bg-slate-100 flex items-center justify-center transition cursor-pointer"
            aria-label="Mở menu"
          >
            <Bars3Icon className="w-5 h-5" />
          </button>
          <span className="font-display font-extrabold text-base text-primary tracking-wide hidden sm:block">
            ENjoy Admin
          </span>
        </div>

        {/* Right: avatar dropdown */}
        <div className="relative" ref={menuRef}>
          <button
            type="button"
            onClick={() => setIsUserMenuOpen((v) => !v)}
            className={`w-9 h-9 rounded-full overflow-hidden border-2 transition cursor-pointer flex items-center justify-center font-display font-extrabold text-sm shadow-xs ${
              isUserMenuOpen
                ? 'border-indigo-500 ring-2 ring-indigo-300 bg-indigo-600 text-white'
                : 'border-white hover:ring-2 hover:ring-indigo-300 bg-indigo-600 text-white'
            }`}
            title="Tài khoản"
          >
            {avatarUrl ? (
              <img src={avatarUrl} alt="Avatar" className="w-full h-full object-cover" />
            ) : (
              <span>{initial}</span>
            )}
          </button>

          {/* Dropdown */}
          {isUserMenuOpen && (
            <div className="absolute right-0 top-full mt-2 w-64 bg-white rounded-3xl border border-slate-200 shadow-2xl p-2.5 z-50 space-y-0.5 text-left">
              {/* User info */}
              <div className="p-3 bg-gradient-to-br from-slate-50 to-indigo-50/60 rounded-2xl border border-slate-100 mb-2">
                <div className="flex items-center gap-3">
                  <div className="w-10 h-10 rounded-full bg-indigo-600 text-white font-extrabold text-sm flex items-center justify-center overflow-hidden border-2 border-white shadow-xs shrink-0">
                    {avatarUrl ? (
                      <img src={avatarUrl} alt="Avatar" className="w-full h-full object-cover" />
                    ) : (
                      <span>{initial}</span>
                    )}
                  </div>
                  <div className="flex flex-col min-w-0">
                    <span className="font-display font-extrabold text-sm text-slate-900 truncate">
                      {displayName}
                    </span>
                    <span className="text-[11px] text-slate-400 truncate">{displayEmail}</span>
                    <span className="mt-1 inline-block px-2 py-0.5 rounded-md text-[10px] font-bold uppercase tracking-wider bg-indigo-100 text-indigo-700 border border-indigo-200 w-fit">
                      Quản trị viên
                    </span>
                  </div>
                </div>
              </div>

              {/* Hồ sơ */}
              <NavLink
                to="/admin/profile"
                onClick={() => setIsUserMenuOpen(false)}
                className="w-full flex items-center gap-3 px-3.5 py-2.5 rounded-xl font-display font-bold text-xs text-slate-700 hover:bg-slate-50 hover:text-slate-900 transition cursor-pointer"
              >
                <div className="w-8 h-8 rounded-lg bg-indigo-50 text-indigo-600 flex items-center justify-center shrink-0">
                  <UserIcon className="w-4 h-4" />
                </div>
                <span>Hồ sơ cá nhân</span>
              </NavLink>

              {/* Đổi mật khẩu */}
              <button
                type="button"
                onClick={() => { setIsUserMenuOpen(false); setShowChangePassword(true); }}
                className="w-full flex items-center gap-3 px-3.5 py-2.5 rounded-xl font-display font-bold text-xs text-slate-700 hover:bg-slate-50 hover:text-slate-900 transition cursor-pointer"
              >
                <div className="w-8 h-8 rounded-lg bg-sky-50 text-sky-600 flex items-center justify-center shrink-0">
                  <KeyIcon className="w-4 h-4" />
                </div>
                <span>Đổi mật khẩu</span>
              </button>

              <div className="h-px bg-slate-100 my-1" />

              {/* Đăng xuất */}
              <button
                type="button"
                onClick={() => { setIsUserMenuOpen(false); setShowLogout(true); }}
                className="w-full flex items-center gap-3 px-3.5 py-2.5 rounded-xl font-display font-bold text-xs text-rose-600 hover:bg-rose-50 transition cursor-pointer"
              >
                <div className="w-8 h-8 rounded-lg bg-rose-50 text-rose-500 flex items-center justify-center shrink-0">
                  <ArrowRightOnRectangleIcon className="w-4 h-4" />
                </div>
                <span>Đăng xuất</span>
              </button>
            </div>
          )}
        </div>
      </header>

      <ChangePasswordModal
        isOpen={showChangePassword}
        onClose={() => setShowChangePassword(false)}
        hasPassword={user?.hasPassword !== false}
      />

      <LogoutConfirmModal
        isOpen={showLogout}
        onClose={() => setShowLogout(false)}
        onConfirm={handleConfirmLogout}
      />
    </>
  );
};
