import { useEffect, useState } from 'react';
import { useLocation, Navigate } from 'react-router-dom';
import { SidebarAdmin } from './layouts/SidebarAdmin';
import { AdminHeader } from './layouts/AdminHeader';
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
        <AdminHeader onOpenMenu={() => setIsMobileMenuOpen(true)} />
        <div className="admin-content">
          <AdminRoutes />
        </div>
      </main>
    </div>
  );
}

export default App;
