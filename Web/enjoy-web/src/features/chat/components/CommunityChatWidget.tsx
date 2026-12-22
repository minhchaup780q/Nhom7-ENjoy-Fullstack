import { resolveAvatar } from '../../../utils/avatar';
import React, { useState, useEffect, useRef, useCallback } from 'react';
import {
  ChatBubbleLeftRightIcon,
  XMarkIcon,
  ExclamationCircleIcon,
  ExclamationTriangleIcon,
  PaperAirplaneIcon,
  ChatBubbleOvalLeftEllipsisIcon,
} from '@heroicons/react/24/solid';
import { useAuthStore } from '../../auth/store/useAuthStore';
import { getChatSocket } from '../services/chatSocket';
import { ApiError, apiClient } from '../../../services/apiClient';
import type { ChatMessage, ChatPageResponse } from '../types';

export const CommunityChatWidget: React.FC = () => {
  const { user, isAuthenticated } = useAuthStore();
  const [isOpen, setIsOpen] = useState(false);
  const [messages, setMessages] = useState<ChatMessage[]>([]);
  const [reportKey, setReportKey] = useState<string | null>(null);
  const [sendingReport, setSendingReport] = useState(false);
  const [reported, setReported] = useState<string[]>([]);
  const [reportError, setReportError] = useState('');
  const [reason, setReason] = useState('');
  const reportTarget = messages.find(msg => (msg.publicId || String(msg.id)) === reportKey);

  const submitReport = async (event: React.FormEvent<HTMLFormElement>, key: string) => {
    event.preventDefault();
    if (!reason.trim() || sendingReport) return;
    setSendingReport(true);
    setReportError('');
    try {
      await apiClient.post(`/api/community-chat/messages/${encodeURIComponent(key)}/reports`, { reason: reason.trim() });
      setReported(prev => [...prev, key]);
      setReportKey(null);
    } catch (error) {
      const status = error instanceof ApiError ? error.status : 0;
      if (status === 410) setReportError('Tin nhắn không còn trong lịch sử trò chuyện.');
      else if (status === 404) setReportError('Dịch vụ báo cáo chưa sẵn sàng. Vui lòng thử lại sau.');
      else if (status === 401) setReportError('Bạn cần đăng nhập lại để báo cáo.');
      else setReportError('Chưa gửi được báo cáo. Vui lòng thử lại.');
    } finally {
      setSendingReport(false);
    }
  };
  const [unreadCount, setUnreadCount] = useState(0);
  const [inputText, setInputText] = useState('');
  const [onlineCount, setOnlineCount] = useState(1);
  const [hasMore, setHasMore] = useState(true);
  const [oldestId, setOldestId] = useState<number | null>(null);
  const [loadingHistory, setLoadingHistory] = useState(false);
  const [loadingMore, setLoadingMore] = useState(false);
  const [typingUsers, setTypingUsers] = useState<string[]>([]);
  const [cooldown, setCooldown] = useState(0);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);

  const scrollRef = useRef<HTMLDivElement>(null);
  const typingTimeoutRef = useRef<ReturnType<typeof setTimeout> | null>(null);
  const isScrolledToBottomRef = useRef(true);

  // Cuộn xuống cuối danh sách tin nhắn
  const scrollToBottom = useCallback((smooth = false) => {
    if (scrollRef.current) {
      scrollRef.current.scrollTo({
        top: scrollRef.current.scrollHeight,
        behavior: smooth ? 'smooth' : 'auto',
      });
    }
  }, []);

  // 1. Tải 30 tin nhắn mới nhất ban đầu
  const loadInitialMessages = useCallback(async () => {
    setLoadingHistory(true);
    try {
      const res = await apiClient.get<ChatPageResponse>('/api/community-chat/messages', {
        params: { limit: 30 },
      });

      if (res?.messages?.length) {
        setMessages(res.messages);
        setHasMore(res.hasMore);
        setOldestId(res.oldestId);
        setTimeout(() => scrollToBottom(false), 50);
        return;
      }
    } catch (err) {
      console.warn('[Chat] Lỗi khi tải tin nhắn từ REST API, thử lấy qua Socket...', err);
    } finally {
      setLoadingHistory(false);
    }
    // Tin cũ có thể chỉ còn trong Redis khi DB chưa có lịch sử.
    setHasMore(false);
    getChatSocket().emit('community:get_history', { limit: 30 }, (response: { success: boolean; messages?: ChatMessage[] }) => {
      const history = response?.messages;
      if (!response?.success || !history?.length) return;
      setMessages(current => [...history, ...current.filter(m => !history.some(h => h.id === m.id))]);
      setTimeout(() => scrollToBottom(false), 50);
    });
  }, [scrollToBottom]);

  // 2. Tải thêm 30 tin nhắn cũ hơn khi cuộn lên trên cùng
  const loadMoreOlderMessages = useCallback(async () => {
    if (!hasMore || loadingMore || !oldestId || !scrollRef.current) return;

    setLoadingMore(true);
    const container = scrollRef.current;
    const prevScrollHeight = container.scrollHeight;

    try {
      const res = await apiClient.get<ChatPageResponse>('/api/community-chat/messages', {
        params: { beforeId: oldestId, limit: 30 },
      });

      if (res && res.messages && res.messages.length > 0) {
        setMessages((prev) => [...res.messages, ...prev]);
        setHasMore(res.hasMore);
        setOldestId(res.oldestId);

        // Khôi phục vị trí cuộn mượt mà để tránh bị giật màn hình
        requestAnimationFrame(() => {
          if (scrollRef.current) {
            scrollRef.current.scrollTop = scrollRef.current.scrollHeight - prevScrollHeight;
          }
        });
      } else {
        setHasMore(false);
      }
    } catch (err) {
      console.error('[Chat] Lỗi khi tải thêm tin nhắn cũ:', err);
    } finally {
      setLoadingMore(false);
    }
  }, [hasMore, loadingMore, oldestId]);

  // 3. Xử lý sự kiện cuộn
  const handleScroll = () => {
    if (!scrollRef.current) return;
    const { scrollTop, scrollHeight, clientHeight } = scrollRef.current;

    // Kiểm tra xem người dùng có đang ở sát đáy không
    isScrolledToBottomRef.current = scrollHeight - (scrollTop + clientHeight) < 80;

    // Nếu cuộn lên gần đỉnh (<= 30px) thì tự động load thêm 30 tin cũ hơn
    if (scrollTop <= 30 && hasMore && !loadingMore && oldestId) {
      loadMoreOlderMessages();
    }
  };

  // 4. Kết nối và Lắng nghe Socket.IO
  useEffect(() => {
    const socket = getChatSocket();

    // Nhận tin nhắn mới broadcast từ server
    const handleNewMessage = (newMsg: ChatMessage) => {
      setMessages((prev) => {
        // Tránh trùng lặp tin nhắn nếu id giống nhau
        if (prev.some(m => newMsg.publicId ? m.publicId === newMsg.publicId : m.id === newMsg.id)) return prev;
        return [...prev, newMsg];
      });

      setIsOpen((open) => {
        if (!open) {
          setUnreadCount((count) => count + 1);
        } else if (isScrolledToBottomRef.current) {
          setTimeout(() => scrollToBottom(true), 50);
        }
        return open;
      });
    };

    // Cập nhật số người online
    const handleOnlineCount = (data: { onlineCount: number }) => {
      if (data?.onlineCount) setOnlineCount(data.onlineCount);
    };

    // Nhận thông báo người đang soạn tin
    const handleUserTyping = (data: { userId: number; username: string }) => {
      if (data.userId !== user?.id && data.username) {
        setTypingUsers((prev) => Array.from(new Set([...prev, data.username])));
      }
    };

    const handleUserStopTyping = (data: { userId: number }) => {
      if (data.userId !== user?.id) {
        setTypingUsers([]);
      }
    };

    const handleError = (data: { message: string }) => {
      setErrorMessage(data.message);
      setTimeout(() => setErrorMessage(null), 3500);
    };

    socket.on('community:new_message', handleNewMessage);
    socket.on('community:online_count', handleOnlineCount);
    socket.on('community:user_typing', handleUserTyping);
    socket.on('community:user_stop_typing', handleUserStopTyping);
    socket.on('community:error', handleError);

    return () => {
      socket.off('community:new_message', handleNewMessage);
      socket.off('community:online_count', handleOnlineCount);
      socket.off('community:user_typing', handleUserTyping);
      socket.off('community:user_stop_typing', handleUserStopTyping);
      socket.off('community:error', handleError);
    };
  }, [user, scrollToBottom]);

  // Khi mở cửa sổ chat
  const handleToggleOpen = () => {
    if (!isOpen) {
      setIsOpen(true);
      setUnreadCount(0);
      if (messages.length === 0) {
        loadInitialMessages();
      } else {
        setTimeout(() => scrollToBottom(false), 50);
      }
    } else {
      setIsOpen(false);
    }
  };

  // Cooldown timer đếm ngược 1s
  useEffect(() => {
    if (cooldown <= 0) return;
    const timer = setInterval(() => {
      setCooldown((prev) => Math.max(0, prev - 1));
    }, 1000);
    return () => clearInterval(timer);
  }, [cooldown]);

  // Gửi tin nhắn
  const handleSendMessage = (e?: React.FormEvent) => {
    if (e) e.preventDefault();
    if (!inputText.trim() || cooldown > 0) return;

    if (!isAuthenticated || !user) {
      setErrorMessage('Vui lòng đăng nhập để tham gia chat cộng đồng!');
      return;
    }

    const socket = getChatSocket();
    const payload = {
      userId: user.id,
      username: user.username || `Người dùng #${user.id}`,
      avatarUrl: (user as any).avatarUrl || null,
      content: inputText.trim(),
    };

    socket.emit('community:send_message', payload);
    socket.emit('community:stop_typing', { userId: user.id });

    setInputText('');
    setCooldown(1); // Cooldown 1 giây chống spam
    setTimeout(() => scrollToBottom(true), 50);
  };

  // Xử lý Typing Indicator
  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setInputText(e.target.value);

    if (user) {
      const socket = getChatSocket();
      socket.emit('community:typing', {
        userId: user.id,
        username: user.username || `Người dùng #${user.id}`,
      });

      if (typingTimeoutRef.current) clearTimeout(typingTimeoutRef.current);
      typingTimeoutRef.current = setTimeout(() => {
        socket.emit('community:stop_typing', { userId: user.id });
      }, 1500);
    }
  };

  // Định dạng giờ gửi tin nhắn (VD: 14:35)
  const formatTime = (isoString?: string) => {
    if (!isoString) return '';
    try {
      const date = new Date(isoString);
      return date.toLocaleTimeString('vi-VN', { hour: '2-digit', minute: '2-digit' });
    } catch {
      return '';
    }
  };

  return (
    <div className="chat-widget-anchor select-none font-sans">
      {/* 1. CỬA SỔ CHAT MỞ RỘNG (TINH GỌN) */}
      {isOpen && (
        <div className="chat-widget-panel w-[340px] sm:w-[350px] h-[460px] max-w-[calc(100vw-2rem)] max-h-[calc(100vh-4rem)] bg-white rounded-2xl shadow-2xl border border-slate-200/90 flex flex-col overflow-hidden animate-in fade-in slide-in-from-bottom-3 duration-200">
          {/* HEADER TINH GỌN */}
          <div className="bg-gradient-to-r from-sky-600 via-sky-500 to-indigo-600 text-white px-3.5 py-2.5 flex items-center justify-between shadow-xs">
            <div className="flex items-center gap-2">
              <div className="w-7 h-7 rounded-xl bg-white/15 backdrop-blur-xs flex items-center justify-center text-white shadow-inner">
                <ChatBubbleLeftRightIcon className="w-4 h-4" />
              </div>
              <div>
                <h3 className="text-[13px] font-extrabold tracking-tight flex items-center gap-1.5 leading-none">
                  Cộng đồng ENjoy
                  <span className="inline-flex items-center gap-1 text-[10px] font-bold bg-emerald-500/25 text-emerald-200 px-1.5 py-0.5 rounded-full border border-emerald-400/30">
                    <span className="w-1.5 h-1.5 rounded-full bg-emerald-400 animate-pulse" />
                    {onlineCount}
                  </span>
                </h3>
                <p className="text-[10px] text-sky-100/80 font-medium mt-0.5">Trò chuyện trực tuyến</p>
              </div>
            </div>

            {/* CÁC NÚT ĐIỀU KHIỂN TRÊN THANH TIÊU ĐỀ */}
            <div className="flex items-center gap-1">
              <button
                onClick={() => setIsOpen(false)}
                className="w-7 h-7 rounded-lg hover:bg-white/20 active:bg-white/30 flex items-center justify-center text-white/90 hover:text-white transition-all cursor-pointer"
                title="Đóng chat"
              >
                <XMarkIcon className="w-4 h-4" />
              </button>
            </div>
          </div>

          {/* BODY: DANH SÁCH TIN NHẮN */}
          <div
            ref={scrollRef}
            onScroll={handleScroll}
            className="flex-1 p-3.5 overflow-y-auto space-y-3 bg-slate-50/70"
          >
            {/* VÙNG THÔNG BÁO TẢI THÊM 30 TIN CŨ */}
            <div className="text-center py-1">
              {loadingMore ? (
                <div className="inline-flex items-center gap-2 px-3 py-1 bg-white border border-slate-200 rounded-full text-xs font-semibold text-slate-500 shadow-2xs">
                  <span className="w-3.5 h-3.5 border-2 border-sky-500 border-t-transparent rounded-full animate-spin" />
                  Đang tải 30 tin nhắn cũ hơn...
                </div>
              ) : hasMore ? (
                <button
                  onClick={loadMoreOlderMessages}
                  className="text-[11px] font-bold text-sky-600 hover:text-sky-700 bg-sky-50 hover:bg-sky-100 px-3 py-1 rounded-full border border-sky-200 transition-all cursor-pointer"
                >
                  ↑ Kéo lên hoặc nhấn để tải tin cũ hơn
                </button>
              ) : (
                <div className="text-[11px] font-medium text-slate-400">
                  🎉 Đây là điểm bắt đầu của cuộc trò chuyện cộng đồng
                </div>
              )}
            </div>

            {/* SKELETON KHI TẢI LẦN ĐẦU */}
            {loadingHistory && messages.length === 0 && (
              <div className="space-y-3 py-4 animate-pulse">
                {[...Array(4)].map((_, i) => (
                  <div key={i} className={`flex gap-2 ${i % 2 === 0 ? 'justify-start' : 'justify-end'}`}>
                    {i % 2 === 0 && <div className="w-7 h-7 rounded-full bg-slate-200" />}
                    <div className="h-9 w-44 bg-slate-200 rounded-2xl" />
                  </div>
                ))}
              </div>
            )}

            {/* DANH SÁCH TIN NHẮN */}
            {messages.map((msg, index) => {
              const key = msg.publicId || String(msg.id);
              const isMe = user?.id && Number(msg.userId) === Number(user.id);
              const showAvatar =
                !isMe && (index === 0 || messages[index - 1].userId !== msg.userId);

              return (
                <div
                  key={key}
                  className={`flex flex-col ${isMe ? 'items-end' : 'items-start'}`}
                >
                  {/* Tên người gửi nếu là tin nhắn của người khác */}
                  {!isMe && showAvatar && (
                    <span className="text-[11px] font-bold text-slate-500 ml-9 mb-1">
                      {msg.username}
                    </span>
                  )}

                  <div className={`flex items-end gap-1.5 max-w-[85%] ${isMe ? 'flex-row-reverse' : 'flex-row'}`}>
                    {/* Avatar người khác */}
                    {!isMe && (
                      <div className="w-6 h-6 rounded-full bg-gradient-to-tr from-sky-400 to-indigo-500 text-white font-bold text-[10px] flex items-center justify-center shrink-0 overflow-hidden shadow-2xs">
                        {msg.avatarUrl ? (
                          <img
                            src={resolveAvatar(msg.avatarUrl, Number(msg.userId))}
                            alt={msg.username}
                            className="w-full h-full object-cover"
                            referrerPolicy="no-referrer"
                          />
                        ) : (
                          (msg.username || 'U')[0].toUpperCase()
                        )}
                      </div>
                    )}

                    {/* Bong bóng tin nhắn tinh gọn */}
                    <div
                      className={`min-w-0 px-3 py-1.5 text-[13px] leading-relaxed break-words shadow-2xs ${
                        isMe
                          ? 'bg-sky-600 text-white rounded-2xl rounded-tr-xs font-normal'
                          : 'bg-white border border-slate-200 text-slate-800 rounded-2xl rounded-tl-xs'
                      }`}
                    >
                      {msg.content}
                    </div>
                    {!isMe && user?.id && !reported.includes(key) && (
                      <button type="button" title="Báo cáo tin nhắn" aria-label="Báo cáo tin nhắn"
                        aria-expanded={reportKey === key} disabled={sendingReport}
                        className={`shrink-0 cursor-pointer rounded-full p-1.5 transition-colors hover:bg-orange-50 hover:text-orange-600 focus-visible:ring-2 focus-visible:ring-orange-400 ${reportKey === key ? 'bg-orange-100 text-orange-700' : 'text-slate-400'}`}
                        onClick={() => {
                          setReportError('');
                          setReason('');
                          setReportKey(reportKey === key ? null : key);
                        }}>
                        <ExclamationCircleIcon className="h-4 w-4" />
                      </button>
                    )}
                  </div>

                  {/* Thời gian gửi */}
                  <span
                    className={`text-[9px] text-slate-400 mt-0.5 font-medium ${
                      isMe ? 'mr-1' : 'ml-8'
                    }`}
                  >
                    {formatTime(msg.createdAt)}
                    {reported.includes(key) && <span role="status" className="ml-2 text-emerald-700">Đã gửi báo cáo</span>}
                  </span>
                </div>
              );
            })}

            {/* TYPING INDICATOR */}
            {typingUsers.length > 0 && (
              <div className="flex items-center gap-1.5 text-[11px] font-medium text-slate-400 italic py-0.5">
                <span className="flex gap-0.5 items-center">
                  <span className="w-1 h-1 rounded-full bg-slate-400 animate-bounce" />
                  <span className="w-1 h-1 rounded-full bg-slate-400 animate-bounce [animation-delay:0.2s]" />
                  <span className="w-1 h-1 rounded-full bg-slate-400 animate-bounce [animation-delay:0.4s]" />
                </span>
                <span>{typingUsers.join(', ')} đang soạn tin...</span>
              </div>
            )}
          </div>

          {/* BANNER THÔNG BÁO LỖI / RATE LIMIT */}
          {errorMessage && (
            <div className="bg-rose-50 text-rose-600 text-[11px] font-bold px-3 py-1.5 border-t border-rose-100 flex items-center gap-1.5 animate-shake">
              <ExclamationTriangleIcon className="w-4 h-4 shrink-0" />
              {errorMessage}
            </div>
          )}

          {/* FOOTER: THANH NHẬP TIN NHẮN TINH GỌN */}
          {reportKey && reportTarget ? (
            <form className="shrink-0 border-t border-slate-200 bg-white p-3 text-xs text-slate-700"
              onKeyDown={event => { if (event.key === 'Escape' && !sendingReport) setReportKey(null); }}
              onSubmit={event => submitReport(event, reportKey)}>
              <div className="flex items-center gap-1.5 font-bold text-slate-800">
                <ExclamationCircleIcon className="h-4 w-4 text-orange-500" />
                Báo cáo tin nhắn
              </div>
              <p className="my-2 truncate rounded-md border-l-2 border-orange-300 bg-slate-50 px-2 py-1.5">
                <strong>{reportTarget.username}</strong> · {reportTarget.content}
              </p>
              <div className="mb-2 flex flex-wrap gap-1.5">
                {['Spam', 'Xúc phạm', 'Nội dung xấu'].map(label => (
                  <button key={label} type="button" disabled={sendingReport} aria-pressed={reason === label}
                    onClick={() => setReason(label)}
                    className="cursor-pointer rounded-full bg-slate-100 px-2.5 py-1.5 hover:bg-orange-50 aria-pressed:bg-orange-100 aria-pressed:text-orange-800">
                    {label}
                  </button>
                ))}
              </div>
              <input autoFocus maxLength={200} value={reason} disabled={sendingReport}
                onChange={event => setReason(event.target.value)} aria-label="Lý do báo cáo"
                placeholder="Chọn ở trên hoặc nhập lý do khác"
                className="w-full rounded-lg border border-slate-200 px-2.5 py-2 outline-none focus:border-sky-500" />
              {reportError && <p role="alert" className="mt-2 text-red-600">{reportError}</p>}
              <div className="mt-2 flex justify-end gap-2 font-semibold">
                <button type="button" className="cursor-pointer rounded-lg px-3 py-2 hover:bg-slate-100"
                  disabled={sendingReport} onClick={() => setReportKey(null)}>Hủy</button>
                <button type="submit" disabled={sendingReport || !reason.trim()}
                  className="cursor-pointer rounded-lg bg-rose-600 px-3 py-2 text-white hover:bg-rose-700 disabled:cursor-not-allowed disabled:opacity-50">
                  {sendingReport ? 'Đang gửi…' : 'Gửi báo cáo'}
                </button>
              </div>
            </form>
          ) : (
          <form onSubmit={handleSendMessage} className="p-2 bg-white border-t border-slate-200 flex items-center gap-1.5">
            <input
              type="text"
              value={inputText}
              onChange={handleInputChange}
              placeholder={isAuthenticated ? 'Nhắn gì đó... (Enter để gửi)' : 'Đăng nhập để chat...'}
              disabled={!isAuthenticated}
              maxLength={500}
              className="flex-1 bg-slate-100 hover:bg-slate-100/80 focus:bg-white text-slate-800 text-xs px-3 py-2 rounded-xl border border-transparent focus:border-sky-500 focus:outline-none transition-all placeholder:text-slate-400 font-medium"
            />

            <button
              type="submit"
              disabled={!inputText.trim() || cooldown > 0 || !isAuthenticated}
              className="w-8 h-8 rounded-xl bg-sky-600 hover:bg-sky-700 disabled:bg-slate-200 disabled:text-slate-400 text-white flex items-center justify-center transition-all cursor-pointer disabled:cursor-not-allowed shadow-xs active:scale-95 shrink-0"
              title={cooldown > 0 ? `Chờ ${cooldown}s` : 'Gửi tin nhắn'}
            >
              {cooldown > 0 ? (
                <span className="text-[10px] font-bold">{cooldown}s</span>
              ) : (
                <PaperAirplaneIcon className="w-4 h-4" />
              )}
            </button>
          </form>
          )}
        </div>
      )}

      {/* 2. NÚT BONG BÓNG CHAT THU NHỎ (CHỈ HIỆN KHI CHƯA MỞ HỘP CHAT) */}
      {!isOpen && (
        <button
          onClick={handleToggleOpen}
          className="w-13 h-13 rounded-full flex items-center justify-center text-white shadow-xl transition-all duration-300 cursor-pointer active:scale-90 bg-gradient-to-tr from-sky-600 via-sky-500 to-indigo-600 hover:shadow-sky-500/40 hover:scale-105 group relative"
          title="Chat cộng đồng ENjoy"
        >
          <ChatBubbleOvalLeftEllipsisIcon className="w-6 h-6 group-hover:scale-110 transition-transform" />

          {/* HUY HIỆU TIN NHẮN CHƯA ĐỌC */}
          {unreadCount > 0 && (
            <span className="absolute -top-1 -right-1 min-w-[20px] h-[20px] px-1 bg-rose-500 text-white text-[10px] font-black rounded-full flex items-center justify-center border-2 border-white shadow-md animate-bounce">
              {unreadCount > 99 ? '99+' : unreadCount}
            </span>
          )}
        </button>
      )}
    </div>
  );
};
