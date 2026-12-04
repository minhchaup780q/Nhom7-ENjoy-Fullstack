import { useEffect, useState } from 'react';
import { useLocation } from 'react-router-dom';
import { Bars3Icon } from '@heroicons/react/24/outline';
import { SidebarLeft } from './layouts/SidebarLeft';
import { TopHeader } from './layouts/TopHeader';
import { SidebarAdmin } from './layouts/SidebarAdmin';
import { AppRoutes } from './routes/AppRoutes';
import { CommunityChatWidget } from './features/chat/components/CommunityChatWidget';
import './App.css';

// Bộ điều phối Giao diện chính (TopHeader trên đỉnh + SidebarLeft bên trái + Main content)
function App() {
  const location = useLocation();
  const [isMobileMenuOpen, setIsMobileMenuOpen] = useState(false);

  // Tự động đóng Drawer khi chuyển trang
  useEffect(() => {
    setIsMobileMenuOpen(false);
  }, [location.pathname]);

  const isAuthPage = ['/login', '/register'].includes(location.pathname);
  // Trang Welcome / Placement Test: ẩn toàn bộ sidebar, hiện full-screen
  const isWelcomePage = location.pathname === '/welcome';
  const isAdminPage = location.pathname.startsWith('/admin');

  // 1. Trang Welcome / Placement Test => Full-screen không sidebar
  if (isWelcomePage) {
    return (
      <div className="min-h-screen bg-white w-full">
        <AppRoutes />
      </div>
    );
  }

  // 2. Trang Đăng nhập / Đăng ký => Căn giữa không sidebar
  if (isAuthPage) {
    return (
      <div className="min-h-screen bg-white w-full">
        <AppRoutes />
      </div>
    );
  }

  // 3. Trang Admin => Hiển thị Sidebar Admin
  if (isAdminPage) {
    return (
      <div className="admin-shell bg-[#f8fafc]">
        <div
          className={`drawer-backdrop ${isMobileMenuOpen ? 'is-open' : ''}`}
          onClick={() => setIsMobileMenuOpen(false)}
          aria-hidden="true"
        />
        <SidebarAdmin
          isOpen={isMobileMenuOpen}
          onClose={() => setIsMobileMenuOpen(false)}
        />
        <main className="admin-main bg-[#f8fafc]">
          <div className="admin-mobile-topbar">
            <button
              type="button"
              onClick={() => setIsMobileMenuOpen(true)}
              className="mobile-menu-btn w-10 h-10 rounded-xl border border-slate-200 text-slate-700 hover:bg-slate-100 cursor-pointer"
              aria-label="Mở menu quản trị"
            >
              <Bars3Icon className="w-6 h-6" />
            </button>
            <span className="font-display font-extrabold text-base text-primary tracking-wide">
              ENjoy Admin
            </span>
            <div className="w-10" />
          </div>
          <div className="admin-content">
            <AppRoutes />
          </div>
        </main>
      </div>
    );
  }

  // 4. Các trang người dùng: SidebarLeft bên trái + TopHeader trên đỉnh + Main content
  return (
    <div className="app-shell bg-[#f8fafc]">
      <div
        className={`drawer-backdrop ${isMobileMenuOpen ? 'is-open' : ''}`}
        onClick={() => setIsMobileMenuOpen(false)}
        aria-hidden="true"
      />

      {/* Sidebar Left Navigation Menu */}
      <SidebarLeft
        isOpen={isMobileMenuOpen}
        onClose={() => setIsMobileMenuOpen(false)}
      />

      {/* Main Container Content Area with Top Header */}
      <div className="app-main-wrap bg-[#f8fafc]">
        {/* Thanh Top Header chứa Streak, Gems, Hearts, Khóa học, Avatar */}
        <TopHeader onOpenMenu={() => setIsMobileMenuOpen(true)} />

        {/* Nội dung trang */}
        <main className="app-main-content flex flex-col">
          <AppRoutes />
        </main>
      </div>

      {/* Widget Chat Cộng Đồng luôn nổi cố định ở góc dưới bên phải */}
      <CommunityChatWidget />
    </div>
  );
}

export default App;
