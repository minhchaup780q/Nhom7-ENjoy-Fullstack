import React, { useState, useEffect, useRef } from 'react';
import {
  PencilIcon,
  CameraIcon,
  PhotoIcon,
  ArrowUpTrayIcon,
  ArrowPathIcon,
  CheckCircleIcon,
  XMarkIcon,
  UserIcon,
  EnvelopeIcon,
  ShieldCheckIcon,
  CalendarDaysIcon,
  ClockIcon,
} from '@heroicons/react/24/solid';
import { useAuthStore } from '../../auth/store/useAuthStore';
import { profileApi, type AdminUserProfile } from '../api/profileApi';

const AVATAR_PRESETS = [
  'https://api.dicebear.com/7.x/bottts/svg?seed=AdminOwl',
  'https://api.dicebear.com/7.x/bottts/svg?seed=AdminFalcon',
  'https://api.dicebear.com/7.x/bottts/svg?seed=AdminWolf',
  'https://api.dicebear.com/7.x/bottts/svg?seed=AdminEagle',
  'https://api.dicebear.com/7.x/bottts/svg?seed=AdminHawk',
  'https://api.dicebear.com/7.x/bottts/svg?seed=AdminBear',
  'https://api.dicebear.com/7.x/bottts/svg?seed=AdminLion',
  'https://api.dicebear.com/7.x/bottts/svg?seed=AdminTiger',
];

const formatJoinDate = (dateStr?: string) => {
  if (!dateStr) return '—';
  try {
    const d = new Date(dateStr);
    const months = [
      'Tháng 1', 'Tháng 2', 'Tháng 3', 'Tháng 4', 'Tháng 5', 'Tháng 6',
      'Tháng 7', 'Tháng 8', 'Tháng 9', 'Tháng 10', 'Tháng 11', 'Tháng 12',
    ];
    return `${months[d.getMonth()]} ${d.getFullYear()}`;
  } catch {
    return '—';
  }
};

const formatBirthday = (dateStr?: string) => {
  if (!dateStr) return '—';
  try {
    const d = new Date(dateStr);
    return d.toLocaleDateString('vi-VN', { day: '2-digit', month: '2-digit', year: 'numeric' });
  } catch {
    return '—';
  }
};

export const AdminProfile: React.FC = () => {
  const { user, setAuth, accessToken } = useAuthStore();

  const [profile, setProfile] = useState<AdminUserProfile | null>(null);
  const [loading, setLoading] = useState(true);

  const [username, setUsername] = useState('');
  const [birthday, setBirthday] = useState('');
  const [avatarUrl, setAvatarUrl] = useState('');
  const [backgroundUrl, setBackgroundUrl] = useState('');

  const [saving, setSaving] = useState(false);
  const [saveSuccess, setSaveSuccess] = useState(false);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);

  const [uploadingAvatar, setUploadingAvatar] = useState(false);
  const [uploadingBackground, setUploadingBackground] = useState(false);
  const [uploadError, setUploadError] = useState<string | null>(null);

  const avatarInputRef = useRef<HTMLInputElement>(null);
  const backgroundInputRef = useRef<HTMLInputElement>(null);

  const [showEditModal, setShowEditModal] = useState(false);
  const [showAvatarPicker, setShowAvatarPicker] = useState(false);

  useEffect(() => {
    fetchProfile();
  }, []);

  const fetchProfile = async () => {
    setLoading(true);
    try {
      const data = await profileApi.getProfile();
      setProfile(data);
      setUsername(data.username || '');
      setBirthday(data.birthday || '');
      setAvatarUrl(data.avatarUrl || AVATAR_PRESETS[0]);
      setBackgroundUrl(data.backgroundUrl || '');
    } catch {
      if (user) {
        setUsername(user.username || user.email?.split('@')[0] || '');
        setAvatarUrl(AVATAR_PRESETS[0]);
      }
    } finally {
      setLoading(false);
    }
  };

  const handleSaveProfile = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!username.trim()) {
      setErrorMessage('Tên hiển thị không được để trống.');
      return;
    }
    setSaving(true);
    setErrorMessage(null);
    setSaveSuccess(false);
    try {
      const updated = await profileApi.updateProfile({
        username: username.trim(),
        birthday: birthday || undefined,
        avatarUrl: avatarUrl || undefined,
        backgroundUrl: backgroundUrl || undefined,
      });
      setProfile(updated);
      setSaveSuccess(true);
      if (user && accessToken) {
        setAuth({ ...user, username: updated.username }, accessToken);
      }
      setTimeout(() => {
        setSaveSuccess(false);
        setShowEditModal(false);
      }, 1200);
    } catch (err: any) {
      setErrorMessage(err.message || 'Không thể lưu thông tin. Vui lòng thử lại sau.');
    } finally {
      setSaving(false);
    }
  };

  const handleSelectAvatarPreset = async (preset: string) => {
    setUploadError(null);
    setAvatarUrl(preset);
    setShowAvatarPicker(false);
    try {
      const updated = await profileApi.updateProfile({ avatarUrl: preset });
      setProfile(updated);
    } catch (err: any) {
      setUploadError(err?.message || 'Không thể cập nhật ảnh đại diện.');
    }
  };

  const handleUploadAvatarFile = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    e.target.value = '';
    if (!file) return;
    setUploadingAvatar(true);
    setUploadError(null);
    try {
      const { url } = await profileApi.uploadAvatar(file);
      const updated = await profileApi.updateProfile({ avatarUrl: url });
      setAvatarUrl(url);
      setProfile(updated);
      setShowAvatarPicker(false);
    } catch (err: any) {
      setUploadError(err?.message || 'Không thể tải ảnh lên.');
    } finally {
      setUploadingAvatar(false);
    }
  };

  const handleUploadBackgroundFile = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    e.target.value = '';
    if (!file) return;
    setUploadingBackground(true);
    setUploadError(null);
    try {
      const { url } = await profileApi.uploadBackground(file);
      const updated = await profileApi.updateProfile({ backgroundUrl: url });
      setBackgroundUrl(url);
      setProfile(updated);
    } catch (err: any) {
      setUploadError(err?.message || 'Không thể tải ảnh bìa lên.');
    } finally {
      setUploadingBackground(false);
    }
  };

  const displayAvatar = avatarUrl || AVATAR_PRESETS[0];
  const displayName = username || user?.username || user?.email?.split('@')[0] || 'Admin';
  const displayEmail = profile?.email || user?.email || '—';

  return (
    <div className="flex-1 flex flex-col space-y-6">
      {/* Page Header */}
      <div>
        <h2 className="text-3xl font-display font-extrabold text-slate-800 tracking-tight">
          Hồ sơ Admin
        </h2>
        <p className="text-slate-500 font-medium mt-1">
          Thông tin quản trị viên và cài đặt tài khoản
        </p>
      </div>

      {loading ? (
        <div className="flex items-center justify-center py-24">
          <ArrowPathIcon className="w-8 h-8 text-indigo-500 animate-spin" />
        </div>
      ) : (
        <div className="max-w-2xl mx-auto w-full flex flex-col gap-5">
            {/* Hero Card */}
            <section className="bg-white rounded-3xl border border-slate-200 shadow-xs overflow-hidden">
              {/* Cover Banner */}
              <div className="relative h-44 w-full bg-gradient-to-tr from-indigo-600 via-violet-600 to-sky-500 overflow-hidden flex items-center justify-center">
                {backgroundUrl ? (
                  <>
                    <img src={backgroundUrl} alt="Ảnh bìa" className="absolute inset-0 w-full h-full object-cover" />
                    <div className="absolute inset-0 bg-slate-900/25 pointer-events-none" />
                  </>
                ) : (
                  <>
                    <div
                      className="absolute inset-0 opacity-15"
                      style={{ backgroundImage: 'radial-gradient(#ffffff 2px, transparent 2px)', backgroundSize: '22px 22px' }}
                    />
                    <div className="absolute -top-8 -right-8 w-40 h-40 bg-sky-300 rounded-full blur-2xl opacity-50 pointer-events-none" />
                    <div className="absolute -bottom-8 -left-8 w-40 h-40 bg-violet-400 rounded-full blur-2xl opacity-40 pointer-events-none" />
                  </>
                )}

                <input ref={backgroundInputRef} type="file" accept="image/jpeg,image/png,image/webp" className="hidden" onChange={handleUploadBackgroundFile} />

                <div className="absolute top-4 right-4 flex items-center gap-2 z-10">
                  <button
                    type="button"
                    onClick={() => backgroundInputRef.current?.click()}
                    disabled={uploadingBackground}
                    className="px-3 py-1.5 rounded-xl bg-white/90 backdrop-blur text-slate-800 shadow flex items-center gap-1.5 hover:bg-white transition text-xs font-semibold cursor-pointer disabled:opacity-60"
                  >
                    {uploadingBackground
                      ? <ArrowPathIcon className="w-3.5 h-3.5 text-indigo-600 animate-spin" />
                      : <PhotoIcon className="w-3.5 h-3.5 text-indigo-600" />}
                    <span>{uploadingBackground ? 'Đang tải...' : 'Đổi ảnh bìa'}</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => setShowEditModal(true)}
                    className="px-3 py-1.5 rounded-xl bg-white/90 backdrop-blur text-slate-800 shadow flex items-center gap-1.5 hover:bg-white transition text-xs font-semibold cursor-pointer"
                  >
                    <PencilIcon className="w-3.5 h-3.5 text-sky-600" />
                    <span>Chỉnh sửa</span>
                  </button>
                </div>
              </div>

              {/* Profile Body */}
              <div className="relative px-7 pb-7 pt-0 flex flex-col">
                {/* Avatar */}
                <div className="flex justify-center -mt-14 mb-4">
                  <div className="relative group">
                    <div className="w-28 h-28 rounded-full p-1 bg-gradient-to-tr from-indigo-500 via-violet-500 to-sky-400 shadow-lg flex items-center justify-center">
                      <div className="w-full h-full rounded-full bg-white p-0.5 flex items-center justify-center">
                        <div className="w-full h-full rounded-full bg-slate-50 overflow-hidden">
                          <img src={displayAvatar} alt="Avatar" className="w-full h-full object-cover" />
                        </div>
                      </div>
                    </div>
                    <button
                      type="button"
                      onClick={() => setShowAvatarPicker(true)}
                      className="absolute bottom-0.5 right-0.5 w-8 h-8 rounded-full bg-indigo-600 text-white shadow flex items-center justify-center hover:bg-indigo-700 ring-2 ring-white transition cursor-pointer"
                      title="Đổi ảnh đại diện"
                    >
                      <CameraIcon className="w-4 h-4" />
                    </button>
                  </div>
                </div>

                {/* Identity */}
                <div className="flex flex-col items-center text-center gap-1.5">
                  <div className="flex items-center gap-2.5 flex-wrap justify-center">
                    <h1 className="font-display text-2xl text-slate-900 font-extrabold tracking-tight">
                      {displayName}
                    </h1>
                    <span className="inline-flex items-center gap-1 px-3 py-1 rounded-full bg-gradient-to-r from-indigo-600 to-violet-600 text-white font-bold text-xs tracking-wider shadow-xs uppercase">
                      <ShieldCheckIcon className="w-3.5 h-3.5" />
                      Quản trị viên
                    </span>
                  </div>
                  <p className="text-sm text-slate-500 font-medium">
                    {displayEmail}
                    {profile?.createAt && (
                      <>
                        <span className="mx-2 text-slate-300">•</span>
                        Tham gia {formatJoinDate(profile.createAt)}
                      </>
                    )}
                  </p>
                </div>
              </div>
            </section>

            {/* Account Info Card */}
            <section className="bg-white rounded-3xl border border-slate-200 shadow-xs p-7">
              <div className="flex items-center justify-between mb-5">
                <h3 className="font-display text-lg font-extrabold text-slate-800">Thông tin tài khoản</h3>
                <button
                  type="button"
                  onClick={() => setShowEditModal(true)}
                  className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl bg-indigo-50 hover:bg-indigo-100 text-indigo-700 font-bold text-xs uppercase transition cursor-pointer"
                >
                  <PencilIcon className="w-3.5 h-3.5" />
                  Chỉnh sửa
                </button>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-5">
                {/* Tên hiển thị */}
                <div className="flex items-center gap-3.5 p-4 bg-slate-50 rounded-2xl border border-slate-100">
                  <div className="w-9 h-9 rounded-xl bg-indigo-100 text-indigo-600 flex items-center justify-center shrink-0">
                    <UserIcon className="w-[18px] h-[18px]" />
                  </div>
                  <div className="min-w-0">
                    <p className="text-[11px] font-bold text-slate-400 uppercase tracking-wide">Tên hiển thị</p>
                    <p className="text-sm font-bold text-slate-800 truncate">{displayName}</p>
                  </div>
                </div>

                {/* Email */}
                <div className="flex items-center gap-3.5 p-4 bg-slate-50 rounded-2xl border border-slate-100">
                  <div className="w-9 h-9 rounded-xl bg-sky-100 text-sky-600 flex items-center justify-center shrink-0">
                    <EnvelopeIcon className="w-[18px] h-[18px]" />
                  </div>
                  <div className="min-w-0">
                    <p className="text-[11px] font-bold text-slate-400 uppercase tracking-wide">Email</p>
                    <p className="text-sm font-bold text-slate-800 truncate">{displayEmail}</p>
                  </div>
                </div>

                {/* Ngày sinh */}
                <div className="flex items-center gap-3.5 p-4 bg-slate-50 rounded-2xl border border-slate-100">
                  <div className="w-9 h-9 rounded-xl bg-emerald-100 text-emerald-600 flex items-center justify-center shrink-0">
                    <CalendarDaysIcon className="w-[18px] h-[18px]" />
                  </div>
                  <div className="min-w-0">
                    <p className="text-[11px] font-bold text-slate-400 uppercase tracking-wide">Ngày sinh</p>
                    <p className="text-sm font-bold text-slate-800">{formatBirthday(profile?.birthday)}</p>
                  </div>
                </div>

                {/* Ngày tham gia */}
                <div className="flex items-center gap-3.5 p-4 bg-slate-50 rounded-2xl border border-slate-100">
                  <div className="w-9 h-9 rounded-xl bg-violet-100 text-violet-600 flex items-center justify-center shrink-0">
                    <ClockIcon className="w-[18px] h-[18px]" />
                  </div>
                  <div className="min-w-0">
                    <p className="text-[11px] font-bold text-slate-400 uppercase tracking-wide">Ngày tham gia</p>
                    <p className="text-sm font-bold text-slate-800">{formatJoinDate(profile?.createAt)}</p>
                  </div>
                </div>
              </div>
            </section>
        </div>
      )}

      {/* MODAL CHỈNH SỬA THÔNG TIN */}
      {showEditModal && (
        <div className="fixed inset-0 z-50 bg-black/50 backdrop-blur-sm flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl p-7 max-w-lg w-full space-y-5 shadow-2xl border border-slate-200 relative text-left">
            <button
              type="button"
              onClick={() => { setShowEditModal(false); setErrorMessage(null); }}
              className="absolute top-4 right-4 p-2 rounded-xl text-slate-400 hover:text-slate-600 hover:bg-slate-100 transition cursor-pointer"
            >
              <XMarkIcon className="w-5 h-5" />
            </button>

            <div className="flex items-center gap-3 border-b border-slate-100 pb-4">
              <div className="w-10 h-10 rounded-xl bg-indigo-100 text-indigo-600 flex items-center justify-center">
                <UserIcon className="w-5 h-5" />
              </div>
              <div>
                <h3 className="text-lg font-display font-extrabold text-slate-900">Chỉnh sửa hồ sơ</h3>
                <p className="text-xs font-semibold text-slate-500">Cập nhật tên hiển thị và ngày sinh</p>
              </div>
            </div>

            {errorMessage && (
              <div className="p-3 bg-red-50 border border-red-200 rounded-2xl text-xs font-bold text-red-600">
                {errorMessage}
              </div>
            )}

            {saveSuccess && (
              <div className="p-3 bg-emerald-50 border border-emerald-200 rounded-2xl text-xs font-bold text-emerald-700 flex items-center gap-2">
                <CheckCircleIcon className="w-4 h-4" />
                Cập nhật thành công!
              </div>
            )}

            <form onSubmit={handleSaveProfile} className="space-y-4">
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-600 uppercase tracking-wide">Tên hiển thị</label>
                <div className="relative">
                  <input
                    type="text"
                    value={username}
                    onChange={(e) => setUsername(e.target.value)}
                    placeholder="Nhập tên của bạn..."
                    className="w-full pl-10 pr-4 py-3 bg-slate-50 border border-slate-200 rounded-2xl text-sm font-semibold text-slate-900 focus:border-indigo-500 focus:bg-white outline-none transition"
                    required
                  />
                  <UserIcon className="w-[17px] h-[17px] text-slate-400 absolute left-3.5 top-3.5" />
                </div>
              </div>

              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-600 uppercase tracking-wide">Ngày sinh</label>
                <div className="relative">
                  <input
                    type="date"
                    value={birthday}
                    onChange={(e) => setBirthday(e.target.value)}
                    className="w-full pl-10 pr-4 py-3 bg-slate-50 border border-slate-200 rounded-2xl text-sm font-semibold text-slate-900 focus:border-indigo-500 focus:bg-white outline-none transition"
                  />
                  <CalendarDaysIcon className="w-[17px] h-[17px] text-slate-400 absolute left-3.5 top-3.5" />
                </div>
              </div>

              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-600 uppercase tracking-wide">Email (chỉ đọc)</label>
                <div className="relative">
                  <input
                    type="email"
                    value={displayEmail}
                    disabled
                    className="w-full pl-10 pr-4 py-3 bg-slate-100 border border-slate-200 rounded-2xl text-sm font-medium text-slate-500 cursor-not-allowed outline-none"
                  />
                  <EnvelopeIcon className="w-[17px] h-[17px] text-slate-400 absolute left-3.5 top-3.5" />
                </div>
              </div>

              <div className="flex justify-end gap-3 pt-2">
                <button
                  type="button"
                  onClick={() => { setShowEditModal(false); setErrorMessage(null); }}
                  className="px-5 py-2.5 rounded-xl border border-slate-200 hover:bg-slate-50 text-slate-700 font-bold text-xs uppercase cursor-pointer transition"
                >
                  Hủy
                </button>
                <button
                  type="submit"
                  disabled={saving}
                  className="px-6 py-2.5 rounded-xl bg-indigo-600 hover:bg-indigo-700 text-white font-bold text-xs uppercase shadow-sm active:scale-95 transition flex items-center gap-2 cursor-pointer disabled:opacity-60"
                >
                  {saving ? (
                    <><ArrowPathIcon className="w-4 h-4 animate-spin" /><span>Đang lưu...</span></>
                  ) : (
                    <><CheckCircleIcon className="w-4 h-4" /><span>Lưu thay đổi</span></>
                  )}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* MODAL CHỌN ẢNH ĐẠI DIỆN */}
      {showAvatarPicker && (
        <div className="fixed inset-0 z-50 bg-black/50 backdrop-blur-sm flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl p-7 max-w-md w-full space-y-5 shadow-2xl border border-slate-200 text-center">
            <div>
              <h3 className="text-lg font-display font-extrabold text-slate-900">Chọn ảnh đại diện</h3>
              <p className="text-xs font-semibold text-slate-500 mt-1">Tải ảnh từ thiết bị hoặc chọn avatar có sẵn</p>
            </div>

            {uploadError && (
              <div className="px-3 py-2 rounded-xl bg-rose-50 border border-rose-200 text-rose-700 text-xs font-semibold">
                {uploadError}
              </div>
            )}

            <input
              ref={avatarInputRef}
              type="file"
              accept="image/jpeg,image/png,image/webp"
              className="hidden"
              onChange={handleUploadAvatarFile}
            />

            <button
              type="button"
              onClick={() => avatarInputRef.current?.click()}
              disabled={uploadingAvatar}
              className="w-full py-2.5 px-4 rounded-2xl bg-indigo-600 hover:bg-indigo-700 disabled:opacity-60 text-white font-bold text-xs flex items-center justify-center gap-2 cursor-pointer transition"
            >
              {uploadingAvatar
                ? <ArrowPathIcon className="w-4 h-4 animate-spin" />
                : <ArrowUpTrayIcon className="w-4 h-4" />}
              <span>{uploadingAvatar ? 'Đang tải lên...' : 'Tải ảnh từ máy'}</span>
            </button>

            <div className="grid grid-cols-4 gap-3">
              {AVATAR_PRESETS.map((preset, idx) => (
                <button
                  key={idx}
                  type="button"
                  onClick={() => handleSelectAvatarPreset(preset)}
                  className={`p-2 rounded-2xl border-2 transition hover:scale-105 cursor-pointer ${
                    avatarUrl === preset
                      ? 'border-indigo-500 bg-indigo-50 ring-2 ring-indigo-300'
                      : 'border-slate-200 bg-slate-50 hover:border-slate-300'
                  }`}
                >
                  <img src={preset} alt={`Avatar ${idx + 1}`} className="w-full h-full object-contain aspect-square" />
                </button>
              ))}
            </div>

            <button
              type="button"
              onClick={() => setShowAvatarPicker(false)}
              className="w-full py-2.5 rounded-xl border border-slate-200 text-slate-600 font-bold text-xs hover:bg-slate-50 transition cursor-pointer uppercase"
            >
              Đóng
            </button>
          </div>
        </div>
      )}

    </div>
  );
};
