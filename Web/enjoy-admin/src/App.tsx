import { useEffect, useState } from 'react';
import { useLocation, Navigate } from 'react-router-dom';
import { Bars3Icon } from '@heroicons/react/24/outline';
import { SidebarAdmin } from './layouts/SidebarAdmin';
import { AdminRoutes } from './routes/AdminRoutes';
import { useAuthStore } from './features/auth/store/useAuthStore';
import { isAdminRole } from './features/auth/types';

function App() {
  const location = useLocation();
  const [isMobileMenuOpen, setIsMobileMenuOpen] = useState(false);
  const { isAuthenticated, user } = useAuthStore();

  useEffect(() => {
    setIsMobileMenuOpen(false);
  }, [location.pathname]);

  const isLoginPage = location.pathname === '/login';

  if (isLoginPage) {
    return (
      <div className="min-h-screen bg-white w-full">
        <AdminRoutes />
      </div>
    );
  }

  if (!isAuthenticated || !isAdminRole(user?.role)) {
    return <Navigate to="/login" replace />;
  }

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
          <AdminRoutes />
        </div>
      </main>
    </div>
  );
}

export default App;
