import { apiClient } from '../../../services/apiClient';

export interface AdminUserProfile {
  id: number;
  accountId: number;
  email: string;
  username: string;
  avatarUrl?: string;
  backgroundUrl?: string;
  role: string;
  birthday?: string;
  createAt?: string;
}

export interface UpdateProfilePayload {
  username?: string;
  birthday?: string;
  avatarUrl?: string;
  backgroundUrl?: string;
}

export const profileApi = {
  getProfile: () => apiClient.get<AdminUserProfile>('/api/user/profile'),

  updateProfile: (payload: UpdateProfilePayload) =>
    apiClient.put<AdminUserProfile>('/api/user/profile', payload),

  uploadAvatar: (file: File) => {
    const formData = new FormData();
    formData.append('file', file);
    return apiClient.postForm<{ url: string }>('/api/progress/uploads/avatar', formData);
  },

  uploadBackground: (file: File) => {
    const formData = new FormData();
    formData.append('file', file);
    return apiClient.postForm<{ url: string }>('/api/progress/uploads/background', formData);
  },
};
