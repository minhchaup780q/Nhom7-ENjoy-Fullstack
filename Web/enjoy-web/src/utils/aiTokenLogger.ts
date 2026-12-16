/**
 * Tiện ích ước lượng và ghi log số token AI tiêu tốn ra Console (F12 DevTools)
 * cho toàn bộ các chức năng sử dụng AI trong ứng dụng.
 */

let sessionCallCount = 0;
let sessionTotalTokens = 0;

/**
 * Ước lượng số token từ chuỗi văn bản (hỗ trợ cả tiếng Anh và tiếng Việt có dấu).
 */
export function estimateTokens(text: string): number {
  if (!text) return 0;
  // Trung bình ~3.8 ký tự / token cho văn bản hỗn hợp Anh-Việt & JSON
  return Math.max(1, Math.ceil(text.trim().length / 3.8));
}

export interface AiTokenLogParams {
  feature: string;
  inputText: string;
  outputText: string;
  durationMs?: number;
}

export function logAiTokenUsage({ feature, inputText, outputText, durationMs }: AiTokenLogParams): void {
  const promptTokens = estimateTokens(inputText);
  const completionTokens = estimateTokens(outputText);
  const totalTokens = promptTokens + completionTokens;

  sessionCallCount += 1;
  sessionTotalTokens += totalTokens;

  const timeStr = durationMs !== undefined ? ` | ⏱️ ${Math.round(durationMs)}ms` : '';

  console.info(
    `%c[AI Token Debug] %c${feature}%c → Input: ~${promptTokens} tokens | Output: ~${completionTokens} tokens | Tổng lần này: ~${totalTokens} tokens${timeStr} | Tổng phiên (${sessionCallCount} lần): ~${sessionTotalTokens} tokens`,
    'color: #0284c7; font-weight: bold;',
    'color: #7c3aed; font-weight: bold;',
    'color: inherit; font-weight: normal;'
  );
}
