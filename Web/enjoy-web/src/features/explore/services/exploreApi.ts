import axios from 'axios';
import { BASE_URL } from '../../../services/apiClient';

export interface DetectionItem {
  box: [number, number, number, number]; // [x1, y1, x2, y2]
  confidence: number;
  class_id: number;
  class_name: string;
  bbox?: [number, number, number, number]; // [x, y, w, h] normalized coordinates (0 to 1)
}

export interface DetectionResponse {
  detections: DetectionItem[];
}

// Cache endpoint hoạt động để không phải chờ timeout ở mỗi frame quét tự động
let cachedActiveUrl: string | null = null;

export const exploreApi = {
  detectObject: async (imageBlob: Blob): Promise<DetectionResponse> => {
    const formData = new FormData();
    formData.append('image', imageBlob, 'capture.jpg');

    const urls = [`${BASE_URL}/api/v1/object/detect`];
    if (import.meta.env.DEV) urls.push('http://localhost:8002/api/v1/object/detect');
    if (urls[1] && cachedActiveUrl === urls[1]) urls.reverse();

    for (const url of urls) {
      try {
        const response = await axios.post<DetectionResponse>(url, formData, {
          headers: { 'Content-Type': 'multipart/form-data' },
          timeout: import.meta.env.DEV ? 2000 : 15000,
        });
        cachedActiveUrl = url; // Lưu URL hoạt động thành công
        return response.data;
      } catch (err) {
        // Thử URL tiếp theo nếu có
        cachedActiveUrl = null;
      }
    }

    throw new Error('Could not connect to Object Detection service');
  },
};

