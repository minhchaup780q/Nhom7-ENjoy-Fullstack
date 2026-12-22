import React, { useState, useEffect, useRef, useMemo, useCallback } from 'react';
import { useLearningStore } from '../store/useLearningStore';
import { SessionType } from '../types';
import type { Session, Vocabulary } from '../types';
import { mistakeApi, type MistakeCreatePayload } from '../services/mistakeApi';
import { FlashcardExercise } from './exercises/FlashcardExercise';
import { MatchWordExercise } from './exercises/MatchWordExercise';
import { SpeakingExercise } from './exercises/SpeakingExercise';
import { ReorderExercise } from './exercises/ReorderExercise';
import { DragDropExercise } from './exercises/DragDropExercise';
import { GrammarExercise } from './exercises/GrammarExercise';
import { FillInBlankExercise } from './exercises/FillInBlankExercise';
import { ReorderSentenceExercise } from './exercises/ReorderSentenceExercise';
import { SpeakingSentenceExercise } from './exercises/SpeakingSentenceExercise';
import { ConversationExercise } from './exercises/ConversationExercise';
import { CongratulationScreen } from './ui/CongratulationScreen';
import { XMarkIcon } from '@heroicons/react/24/solid';

interface SessionPlayerProps {
  session: Session;
  onClose: () => void;
  isPreview?: boolean;
}

export const SessionPlayer: React.FC<SessionPlayerProps> = ({ session, onClose, isPreview = false }) => {
  const {
    activePart,
    selectSession,
    completeSession,
    fetchPartVocabularies,
    resetSessionState,
  } = useLearningStore();

  const [completion, setCompletion] = useState<'playing' | 'saving' | 'failed' | 'finished'>('playing');
  const submitting = useRef(false);
  const elapsed = useRef<number | null>(null);
  const [showExitModal, setShowExitModal] = useState(false);
  const [progress, setProgress] = useState(0);
  const [partVocabs, setPartVocabs] = useState<Vocabulary[]>([]);
  const [loadingVocabs, setLoadingVocabs] = useState(false);
  const [recordedMistakes, setRecordedMistakes] = useState<MistakeCreatePayload[]>([]);

  const sessionStartTime = useRef(Date.now());

  // Đăng ký session vào store (đồng bộ vì payload đã nằm trong session)
  useEffect(() => {
    selectSession(session);
    sessionStartTime.current = Date.now();
    setRecordedMistakes([]);
  }, [session.id]);

  // Fetch từ vựng của Part cho tất cả các vòng cần thông tin từ vựng / ghi nhận lỗi sai
  useEffect(() => {
    const partId = session.part?.id ?? session.partId ?? activePart?.id ?? 0;
    if (!partId) return;
    let cancelled = false;
    setLoadingVocabs(true);
    fetchPartVocabularies(partId).then(vocabs => {
      if (cancelled) return;
      setPartVocabs(vocabs);
      setLoadingVocabs(false);
    });
    return () => { cancelled = true; };
  }, [session.id, session.part?.id, session.partId, activePart?.id, fetchPartVocabularies]);

  const handleMistake = (mistakeData?: MistakeCreatePayload) => {
    if (isPreview) return; // Không ghi nhận lỗi khi đang Preview
    if (mistakeData && mistakeData.questionId) {
      setRecordedMistakes(prev => {
        const existingIdx = prev.findIndex(
          m => m.questionId === mistakeData.questionId && m.roundType === mistakeData.roundType
        );
        if (existingIdx >= 0) {
          const updated = [...prev];
          updated[existingIdx] = mistakeData;
          return updated;
        }
        return [...prev, mistakeData];
      });
    }
  };

  const handleSessionComplete = async () => {
    if (submitting.current) return;
    submitting.current = true;
    elapsed.current ??= Math.round((Date.now() - sessionStartTime.current) / 1000);

    if (isPreview) {
      setCompletion('finished');
      return;
    }

    setCompletion('saving');
    try {
      await completeSession(session.id, elapsed.current);
    } catch (err) {
      console.error('Không thể lưu tiến độ bài học:', err);
      submitting.current = false;
      setCompletion('failed');
      return;
    }
    setCompletion('finished');

    // Gửi toàn bộ danh sách câu làm sai khi hoàn thành bài học (không trùng lặp)
    if (recordedMistakes.length > 0) {
      try {
        await mistakeApi.logBatchMistakes(recordedMistakes);
      } catch (err) {
        console.error('Failed to log batch mistakes upon session completion:', err);
      }
    }
  };

  const handleClose = () => {
    resetSessionState();
    onClose();
  };

  const handleProgress = useCallback((current: number, total: number) => {
    setProgress(total > 0 ? (current / total) * 100 : 0);
  }, []);

  const payload = useMemo<NonNullable<Session['payload']>>(() => {
    if (typeof session.payload !== 'string') return session.payload ?? {};
    try {
      const parsed = JSON.parse(session.payload);
      return parsed && typeof parsed === 'object' ? parsed : {};
    } catch (e) {
      console.error('Failed to parse payload', e);
      return {};
    }
  }, [session.payload]);

  // Ưu tiên danh sách từ đã lưu trong payload của session (cả khi học thật lẫn khi Admin xem trước).
  // Nếu session chưa có payload từ vựng (bài cũ) thì fallback về từ vựng gốc của Part.
  const isVocabSession = [
    SessionType.FLASHCARD,
    SessionType.MATCH_WORD,
    SessionType.SPEAKING,
    SessionType.RE_ORDER,
  ].includes(session.sessionType);
  const vocabs = useMemo<Vocabulary[]>(() => {
    const payloadVocabs = ('vocabularies' in payload ? payload.vocabularies : null) || payload.items;
    return isVocabSession && Array.isArray(payloadVocabs) && payloadVocabs.length > 0
      ? payloadVocabs
          .filter((v) => v?.word?.trim())
          .map((v, i) => ({
            id: partVocabs.find((pv) => pv.word === v.word)?.id ?? -(i + 1),
            word: v.word,
            translation: v.translation || '',
            imageUrl: v.imageUrl || undefined,
            audioUrl: v.audioUrl || undefined,
          }))
      : partVocabs;
  }, [payload, isVocabSession, partVocabs]);

  if (completion === 'finished') {
    return <CongratulationScreen onNext={handleClose} />;
  }
  if (completion === 'saving') {
    return <div className="session-loading" role="status">Đang lưu tiến độ…</div>;
  }
  if (completion === 'failed') {
    return (
      <div className="flex h-full flex-col items-center justify-center gap-4 p-6 text-center">
        <p role="alert">Chưa lưu được tiến độ. Bạn có thể thử lại mà không cần làm lại bài.</p>
        <button className="rounded-xl bg-sky-600 px-5 py-3 font-bold text-white" onClick={handleSessionComplete}>Thử lưu lại</button>
        <button className="text-slate-600" onClick={handleClose}>Thoát không lưu</button>
      </div>
    );
  }
  // Header chung
  // ──────────────────────────────────────────────
  const Header = () => (
    <div className="session-player-header">
      {!isPreview && (
        <button
          id="session-player-exit-btn"
          className="session-exit-btn"
          onClick={() => setShowExitModal(true)}
          aria-label="Thoát bài học"
        >
          <XMarkIcon className="w-5 h-5" />
        </button>
      )}

      <div className="session-progress-bar">
        <div className="session-progress-fill" style={{ width: `${progress}%` }} />
      </div>
    </div>
  );

  // ──────────────────────────────────────────────
  // Chọn Exercise Component theo sessionType
  // ──────────────────────────────────────────────
  const renderExercise = () => {
    if (loadingVocabs) {
      return <div className="session-loading"><div className="spinner" />Đang tải bài học...</div>;
    }

    switch (session.sessionType) {
      case SessionType.FLASHCARD:
        if (!vocabs.length) return <div className="session-loading">Không có từ vựng để học.</div>;
        return (
          <FlashcardExercise
            vocabularies={vocabs}
            onComplete={handleSessionComplete}
            onProgress={handleProgress}
          />
        );

      case SessionType.MATCH_WORD:
        if (!vocabs.length) {
          return <div className="session-loading">Không có từ vựng để học.</div>;
        }
        return (
          <MatchWordExercise
            partId={session.part?.id ?? activePart?.id ?? 0}
            vocabularies={vocabs}
            onComplete={handleSessionComplete}
            onMistake={handleMistake}
            onProgress={handleProgress}
          />
        );

      case SessionType.SPEAKING:
        if (!vocabs.length) return <div className="session-loading">Không có từ vựng để học.</div>;
        return (
          <SpeakingExercise
            vocabularies={vocabs}
            onComplete={handleSessionComplete}
            onMistake={handleMistake}
            onProgress={handleProgress}
          />
        );

      case SessionType.RE_ORDER:
        if (!vocabs.length) return <div className="session-loading">Không có từ vựng để học.</div>;
        return (
          <ReorderExercise
            vocabularies={vocabs}
            onComplete={handleSessionComplete}
            onMistake={handleMistake}
            onProgress={handleProgress}
          />
        );

      case SessionType.DRAG_DROP:
        if (!payload || Object.keys(payload).length === 0) return <div className="session-placeholder"><p>Dữ liệu bài tập trống.</p></div>;
        return (
          <DragDropExercise
            payload={payload}
            vocabularies={vocabs}
            onComplete={handleSessionComplete}
            onMistake={handleMistake}
            onProgress={handleProgress}
          />
        );

      case SessionType.GRAMMAR:
        if (!payload || Object.keys(payload).length === 0) return <div className="session-placeholder"><p>Dữ liệu bài tập trống.</p></div>;
        return (
          <GrammarExercise
            payload={payload}
            vocabularies={vocabs}
            onComplete={handleSessionComplete}
            onMistake={handleMistake}
            onProgress={handleProgress}
          />
        );

      case SessionType.FILL_IN_BLANK:
        if (!payload || !payload.items || payload.items.length === 0) return <div className="session-placeholder"><p>Dữ liệu bài tập trống.</p></div>;
        return (
          <FillInBlankExercise
            payload={payload}
            vocabularies={vocabs}
            onComplete={handleSessionComplete}
            onMistake={handleMistake}
            onProgress={handleProgress}
          />
        );

      case SessionType.RE_ORDER_SENTENCE:
        if (!payload || !payload.items || payload.items.length === 0) return <div className="session-placeholder"><p>Dữ liệu bài tập trống.</p></div>;
        return (
          <ReorderSentenceExercise
            payload={payload}
            vocabularies={vocabs}
            onComplete={handleSessionComplete}
            onMistake={handleMistake}
            onProgress={handleProgress}
          />
        );

      case SessionType.SPEAKING_SENTENCE:
        if (!payload || !payload.items || payload.items.length === 0) return <div className="session-placeholder"><p>Dữ liệu bài tập trống.</p></div>;
        return (
          <SpeakingSentenceExercise
            payload={payload}
            vocabularies={vocabs}
            onComplete={handleSessionComplete}
            onMistake={handleMistake}
            onProgress={handleProgress}
          />
        );

      case SessionType.CONVERSATION:
        if (!session.payload) return <div>Không có dữ liệu bài học Conversation.</div>;
        return (
          <ConversationExercise
            payload={payload}
            vocabularies={vocabs}
            onComplete={handleSessionComplete}
            onMistake={handleMistake}
            onProgress={handleProgress}
          />
        );

      default:
        return (
          <div className="session-placeholder">
            <p>⚠️ Loại bài học không xác định.</p>
            <button className="btn-next-exercise" onClick={handleClose}>Quay lại</button>
          </div>
        );
    }
  };

  // ──────────────────────────────────────────────
  // Exit Modal
  // ──────────────────────────────────────────────
  const ExitModal = () => (
    <div className="exit-modal-overlay" onClick={() => setShowExitModal(false)}>
      <div className="exit-modal" onClick={e => e.stopPropagation()}>
        <h3>Thoát bài học?</h3>
        <p>Tiến độ hiện tại của bạn sẽ không được lưu.</p>
        <div className="exit-modal-actions">
          <button id="exit-modal-stay-btn" className="btn-secondary" onClick={() => setShowExitModal(false)}>
            Tiếp tục học
          </button>
          <button id="exit-modal-leave-btn" className="btn-danger" onClick={handleClose}>
            Thoát
          </button>
        </div>
      </div>
    </div>
  );

  return (
    <div className="session-player">
      <Header />

      {session.sessionType !== SessionType.FILL_IN_BLANK && 
       session.sessionType !== SessionType.RE_ORDER_SENTENCE && 
       session.sessionType !== SessionType.CONVERSATION && 
       session.sessionType !== SessionType.FLASHCARD && 
       session.sessionType !== SessionType.MATCH_WORD && 
       session.sessionType !== SessionType.SPEAKING && 
       session.sessionType !== SessionType.RE_ORDER && 
       session.sessionType !== SessionType.DRAG_DROP && (
        <div className="session-player-title">
          <h2>{session.title}</h2>
        </div>
      )}

      <div className="session-exercise-area">
        {renderExercise()}
      </div>

      {showExitModal && <ExitModal />}
    </div>
  );
};
