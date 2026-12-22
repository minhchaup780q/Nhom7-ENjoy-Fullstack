import React from 'react';
import { NavLink, useLocation } from 'react-router-dom';
import { useAuthStore } from '../features/auth/store/useAuthStore';
import {
  BookOpenIcon as BookOutline,
  AcademicCapIcon as AcademicCapOutline,
  GlobeAltIcon as GlobeAltOutline,
  MicrophoneIcon as MicrophoneOutline,
  TrophyIcon as TrophyOutline,
  BoltIcon as BoltOutline,
  ClipboardDocumentListIcon as ClipboardOutline,
  ChartBarIcon as ChartBarOutline,
  UserIcon as UserOutline,
  UserGroupIcon as UserGroupOutline,
  XMarkIcon,
} from '@heroicons/react/24/outline';
import {
  BookOpenIcon as BookSolid,
  AcademicCapIcon as AcademicCapSolid,
  GlobeAltIcon as GlobeAltSolid,
  MicrophoneIcon as MicrophoneSolid,
  TrophyIcon as TrophySolid,
  BoltIcon as BoltSolid,
  ClipboardDocumentListIcon as ClipboardSolid,
  ChartBarIcon as ChartBarSolid,
  UserIcon as UserSolid,
  UserGroupIcon as UserGroupSolid,
} from '@heroicons/react/24/solid';

interface MenuItem {
  id: string;
  label: string;
  path: string;
  OutlineIcon: React.ComponentType<React.SVGProps<SVGSVGElement>>;
  SolidIcon: React.ComponentType<React.SVGProps<SVGSVGElement>>;
}

interface SidebarLeftProps {
  isOpen?: boolean;
  onClose?: () => void;
}

export const SidebarLeft: React.FC<SidebarLeftProps> = ({ isOpen = false, onClose }) => {
  const user = useAuthStore((state) => state.user);
  const location = useLocation();
  const isParent = user?.role === 'ROLE_PARENT';

  const studentMenuItems: MenuItem[] = [
    { id: 'learn', label: 'Học', path: '/learn', OutlineIcon: AcademicCapOutline, SolidIcon: AcademicCapSolid },
    { id: 'explore', label: 'Khám phá', path: '/explore', OutlineIcon: GlobeAltOutline, SolidIcon: GlobeAltSolid },
    { id: 'notebook', label: 'Sổ tay từ vựng', path: '/notebook', OutlineIcon: BookOutline, SolidIcon: BookSolid },
    { id: 'pronunciation', label: 'Phát âm', path: '/pronunciation', OutlineIcon: MicrophoneOutline, SolidIcon: MicrophoneSolid },
    { id: 'leaderboard', label: 'Bảng xếp hạng', path: '/leaderboard', OutlineIcon: TrophyOutline, SolidIcon: TrophySolid },
    { id: 'practice-exam', label: 'Luyện tập thi', path: '/practice', OutlineIcon: BoltOutline, SolidIcon: BoltSolid },
    { id: 'practice-study', label: 'Luyện tập học', path: '/practice/study', OutlineIcon: BoltOutline, SolidIcon: BoltSolid },
    { id: 'exam', label: 'Đề thi', path: '/exams', OutlineIcon: ClipboardOutline, SolidIcon: ClipboardSolid },
    { id: 'stats', label: 'Thống kê', path: '/stats', OutlineIcon: ChartBarOutline, SolidIcon: ChartBarSolid },
    { id: 'profile', label: 'Hồ sơ', path: '/profile', OutlineIcon: UserOutline, SolidIcon: UserSolid },
  ];

  const parentMenuItems: MenuItem[] = [
    { id: 'parent-dashboard', label: 'Góc Phụ Huynh', path: '/parent/dashboard', OutlineIcon: UserGroupOutline, SolidIcon: UserGroupSolid },
    { id: 'parent-stats', label: 'Báo cáo của con', path: '/parent/stats', OutlineIcon: ChartBarOutline, SolidIcon: ChartBarSolid },
  ];

  const bottomNavItems = isParent
    ? [
        ...studentMenuItems.filter((item) =>
          ['learn', 'practice-exam', 'practice-study', 'exam'].includes(item.id)
        ),
        parentMenuItems[0],
        ...studentMenuItems.filter((item) => item.id === 'profile'),
      ]
    : studentMenuItems.filter((item) =>
        ['learn', 'explore', 'practice-exam', 'practice-study', 'exam', 'profile'].includes(item.id)
      );

  const isMenuItemActive = (item: MenuItem, routeIsActive: boolean) =>
    item.id === 'practice-exam' && location.pathname.startsWith('/practice/study')
      ? false
      : routeIsActive;

  return (
    <>
      <aside
        className={`app-sidebar border-r border-slate-200/90 p-4 flex flex-col bg-white select-none ${
          isOpen ? 'is-open' : ''
        }`}
      >
        {/* Brand logo */}
        <div className="px-3 py-5 mb-2 flex items-center justify-between gap-3">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 rounded-xl bg-gradient-to-tr from-sky-600 to-sky-400 text-white flex items-center justify-center shadow-md shadow-sky-500/20">
              <AcademicCapSolid className="w-6 h-6" />
            </div>
            <div>
              <h1 className="font-display font-black text-2xl text-slate-900 leading-none tracking-tight">
                ENjoy
              </h1>
              <span className="text-[10px] font-black uppercase tracking-wider text-sky-600">
                TIẾNG ANH
              </span>
            </div>
          </div>

          <button
            type="button"
            onClick={onClose}
            className="sidebar-close-btn w-9 h-9 rounded-xl text-slate-500 hover:bg-slate-100 cursor-pointer"
            aria-label="Đóng menu"
          >
            <XMarkIcon className="w-5 h-5" />
          </button>
        </div>

        {/* Menu items */}
        <nav className="flex-1 space-y-1">
          {studentMenuItems.map((item) => (
            <NavLink
              key={item.id}
              to={item.path}
              onClick={onClose}
              className={({ isActive }) =>
                `nav-menu-item w-full flex items-center gap-3.5 px-4 py-3 rounded-2xl font-display font-bold text-sm tracking-tight ${
                  isMenuItemActive(item, isActive) ? 'is-active' : 'text-slate-600'
                }`
              }
            >
              {({ isActive }) => {
                const active = isMenuItemActive(item, isActive);
                const Icon = active ? item.SolidIcon : item.OutlineIcon;
                return (
                  <>
                    <Icon
                      className={`nav-menu-icon w-[22px] h-[22px] shrink-0 ${
                        active ? 'text-sky-600' : 'text-slate-400'
                      }`}
                    />
                    <span>{item.label}</span>
                  </>
                );
              }}
            </NavLink>
          ))}

          {/* Khu riêng cho Phụ Huynh */}
          {isParent && (
            <div className="pt-3 mt-3 border-t border-slate-200/80 space-y-1">
              <div className="px-4 py-1 flex items-center gap-1.5 text-[10px] font-black uppercase tracking-wider text-amber-600">
                <UserGroupSolid className="w-3.5 h-3.5" />
                <span>Khu Phụ Huynh</span>
              </div>
              {parentMenuItems.map((item) => (
                <NavLink
                  key={item.id}
                  to={item.path}
                  onClick={onClose}
                  className={({ isActive }) =>
                    `nav-menu-item w-full flex items-center gap-3.5 px-4 py-3 rounded-2xl font-display font-bold text-sm tracking-tight ${
                      isActive ? 'is-active' : 'text-slate-600'
                    }`
                  }
                >
                  {({ isActive }) => {
                    const Icon = isActive ? item.SolidIcon : item.OutlineIcon;
                    return (
                      <>
                        <Icon
                          className={`nav-menu-icon w-[22px] h-[22px] shrink-0 ${
                            isActive ? 'text-sky-600' : 'text-slate-400'
                          }`}
                        />
                        <span>{item.label}</span>
                      </>
                    );
                  }}
                </NavLink>
              ))}
            </div>
          )}
        </nav>

        {/* Footer copyright */}
        <div className="p-3 border-t border-slate-200/80 text-[11px] font-medium text-slate-400 text-left tracking-tight">
          <p className="hover:text-sky-600 transition-colors cursor-pointer">
            Giới thiệu • Điều khoản
          </p>
          <p className="mt-0.5 text-slate-300">© 2026 ENJOY TEAM</p>
        </div>
      </aside>

      {/* Bottom Navigation Bar cho Mobile dọc */}
      <nav className="app-bottom-nav" aria-label="Điều hướng nhanh">
        {bottomNavItems.map((item) => (
          <NavLink
            key={item.id}
            to={item.path}
            className={({ isActive }) =>
              `app-bottom-nav-item ${isMenuItemActive(item, isActive) ? 'is-active' : ''}`
            }
          >
            {({ isActive }) => {
              const active = isMenuItemActive(item, isActive);
              const Icon = active ? item.SolidIcon : item.OutlineIcon;
              return (
                <>
                  <span className="nav-icon-pill">
                    <Icon className="w-[21px] h-[21px]" />
                  </span>
                  <span className="nav-label">{item.label}</span>
                </>
              );
            }}
          </NavLink>
        ))}
      </nav>
    </>
  );
};
