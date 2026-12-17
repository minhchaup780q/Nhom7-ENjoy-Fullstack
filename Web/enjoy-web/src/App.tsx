import { useEffect, useState } from 'react';
import { useLocation } from 'react-router-dom';
import { SidebarLeft } from './layouts/SidebarLeft';
import { TopHeader } from './layouts/TopHeader';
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
  const isWelcomePage = location.pathname === '/welcome';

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

  // 3. Các trang người dùng: SidebarLeft bên trái + TopHeader trên đỉnh + Main content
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
