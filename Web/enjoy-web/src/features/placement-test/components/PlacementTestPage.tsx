import React, { useState, useEffect, useRef } from 'react';
import { useNavigate } from 'react-router-dom';
import { learningApi } from '../../learning/services/learningApi';
import { useAuthStore } from '../../auth/store/useAuthStore';
import { WelcomeScreen } from './WelcomeScreen';
import {
  ListenAndChooseImageRound,
  MatchPairRound,
  SentenceBuilderRound,
} from './PlacementTestRounds';
import { PlacementTestResultPage } from './PlacementTestResultPage';
import { TargetSelectionScreen } from './TargetSelectionScreen';
import type {
  PlacementTestData,
  PlacementTestResult,
  Round1Answer,
  Round2Answer,
  Round3Answer,
} from '../../learning/types/placementTest';

// ================================================================
// 🚩 DEV FLAG: Bật để fake kết quả ngay, không cần làm bài
// ================================================================
const DEV_SKIP_TO_RESULT = false;

const DEV_FAKE_RESULT: PlacementTestResult = {
  historyId: 9999,
  totalQuestions: 15,
  totalCorrect: 9,
  skippedTopics: ['Animals', 'Colors (Đã miễn phần Ngữ pháp)'],
  round1Result: {
    correct: 3,
    total: 5,
    mistakes: [
      { questionId: 'fake-r1-q1', topic: 'Animals', word: 'elephant', selectedOptionId: 'fake-opt-b', correctOptionId: 'fake-opt-a' },
      { questionId: 'fake-r1-q2', topic: 'Colors', word: 'purple', selectedOptionId: 'fake-opt-c', correctOptionId: 'fake-opt-b' },
    ],
  },
  round2Result: {
    correct: 4,
    total: 6,
    mistakes: [
      { questionId: 'fake-r2-q1', topic: 'Animals', word: 'giraffe', selectedMeaning: 'meaning-fake-r2-q3', correctMeaning: 'con hươu cao cổ' },
      { questionId: 'fake-r2-q2', topic: 'Food', word: 'apple', selectedMeaning: 'meaning-fake-r2-q5', correctMeaning: 'quả táo' },
    ],
  },
  round3Result: {
    correct: 2,
    total: 4,
    mistakes: [
      { questionId: 'fake-r3-q1', topic: 'Present Simple', userSentence: 'He go to school every day', correctSentence: 'He goes to school every day' },
      { questionId: 'fake-r3-q2', topic: 'Past Simple', userSentence: 'She buyed a new dress', correctSentence: 'She bought a new dress' },
    ],
  },
};

type Step =
  | 'welcome'
  | 'loading-test'
  | 'round-1'
  | 'round-2'
  | 'round-3'
  | 'submitting'
  | 'result'
  | 'target-selection';

export const PlacementTestPage: React.FC = () => {
  const navigate = useNavigate();
  const { user } = useAuthStore();
  const userId = Number(user?.id);

  const [step, setStep] = useState<Step>('welcome');
  const [testData, setTestData] = useState<PlacementTestData | null>(null);
  const [result, setResult] = useState<PlacementTestResult | null>(null);
  const [error, setError] = useState<string | null>(null);

  // ---- Đồng hồ đếm ngược 20 phút ----
  const TEST_DURATION_SECONDS = 20 * 60;
  const [timeLeft, setTimeLeft] = useState(TEST_DURATION_SECONDS);
  const [timerActive, setTimerActive] = useState(false);
  const [showTimeUpModal, setShowTimeUpModal] = useState(false);
  const timerRef = useRef<ReturnType<typeof setInterval> | null>(null);

  // ---- Khởi chạy / dừng timer ----
  useEffect(() => {
    if (timerActive) {
      timerRef.current = setInterval(() => {
        setTimeLeft(prev => {
          if (prev <= 1) {
            clearInterval(timerRef.current!);
            setTimerActive(false);
            setShowTimeUpModal(true);
            return 0;
          }
          return prev - 1;
        });
      }, 1000);
    }
    return () => {
      if (timerRef.current) clearInterval(timerRef.current);
    };
  }, [timerActive]);

  const formatTime = (seconds: number) => {
    const m = Math.floor(seconds / 60).toString().padStart(2, '0');
    const s = (seconds % 60).toString().padStart(2, '0');
    return `${m}:${s}`;
  };

  const isTimerWarning = timeLeft <= 60 && timerActive;

  // Tự động chuyển hướng vào lộ trình nếu user đã hoàn thành bài test trước đó
  useEffect(() => {
    if (userId) {
      learningApi.hasInitializedLearningPath(userId).then((hasInitializedPath) => {
        if (hasInitializedPath) {
          navigate('/learn', { replace: true });
        }
      }).catch(() => {});
    }
  }, [userId, navigate]);

  // Câu trả lời của 3 vòng
  const [round1Answers, setRound1Answers] = useState<Round1Answer[]>([]);
  const [round2Answers, setRound2Answers] = useState<Round2Answer[]>([]);

  const round1Questions = testData?.listeningQuestions || [];
  const round2Questions = testData?.matchingQuestions || [];
  const round2Meanings = testData?.matchingMeanings || [];
  const round3Questions = testData?.grammarQuestions || [];

  // ---- Bắt đầu từ cơ bản (bỏ qua bài test) ----
  const handleStartBasic = async () => {
    try {
      await learningApi.submitPlacementTest(userId, {
        testId: testData?.testId,
        round1Answers: [],
        round2Answers: [],
        round3Answers: [],
      });
    } catch (err) {
      console.error('Error saving basic learning path choice:', err);
      setError('Không thể lưu lựa chọn học từ cơ bản. Bé vui lòng thử lại nhé!');
      return;
    }
    setStep('target-selection');
  };

  // ---- Bắt đầu kiểm tra: tải đề đã loại answer key từ backend ----
  const handleStartTest = async () => {
    // 🚩 DEV: Fake kết quả ngay
    if (DEV_SKIP_TO_RESULT) {
      setResult(DEV_FAKE_RESULT);
      setStep('result');
      return;
    }

    setStep('loading-test');
    setError(null);
    try {
      const res = await learningApi.fetchPlacementTestFromClasspath();
      if (!res || (!res.listeningQuestions?.length && !res.matchingQuestions?.length && !res.grammarQuestions?.length)) {
        setError('Hệ thống bài kiểm tra hiện chưa có câu hỏi. Bé vui lòng thử lại sau nhé!');
        setStep('welcome');
        return;
      }

      setTestData(res);
      setTimeLeft(TEST_DURATION_SECONDS);
      setTimerActive(true);

      if (res.listeningQuestions?.length) {
        setStep('round-1');
      } else if (res.matchingQuestions?.length) {
        setStep('round-2');
      } else if (res.grammarQuestions?.length) {
        setStep('round-3');
      } else {
        setError('Các vòng thi trong đề thi hiện chưa có câu hỏi. Bé vui lòng thử lại sau!');
        setStep('welcome');
      }
    } catch (err) {
      console.error('Error fetching placement test content:', err);
      setError('Không thể tải bài kiểm tra từ máy chủ. Bé vui lòng thử lại nhé!');
      setStep('welcome');
    }
  };

  // ---- Hoàn thành vòng 1: Nghe chọn ảnh ----
  const handleRound1Complete = (answers: Round1Answer[]) => {
    setRound1Answers(answers);
    if (round2Questions.length > 0) {
      setStep('round-2');
    } else if (round3Questions.length > 0) {
      setStep('round-3');
    } else {
      handleSubmit(answers, [], []);
    }
  };

  // ---- Hoàn thành vòng 2: Nối từ với nghĩa ----
  const handleRound2Complete = (answers: Round2Answer[]) => {
    setRound2Answers(answers);
    if (round3Questions.length > 0) {
      setStep('round-3');
    } else {
      handleSubmit(round1Answers, answers, []);
    }
  };

  // ---- Hoàn thành vòng 3: Sắp xếp câu -> Nộp bài ----
  const handleRound3Complete = (answers: Round3Answer[]) => {
    handleSubmit(round1Answers, round2Answers, answers);
  };

  // ---- Nộp bài lên backend để chấm điểm & tạo lộ trình ----
  const handleSubmit = async (
    r1: Round1Answer[],
    r2: Round2Answer[],
    r3: Round3Answer[]
  ) => {
    setTimerActive(false);
    setShowTimeUpModal(false);
    setStep('submitting');
    try {
      const res = await learningApi.submitPlacementTest(userId, {
        testId: testData?.testId,
        round1Answers: r1,
        round2Answers: r2,
        round3Answers: r3,
      });
      setResult((res as any)?.data || res);
      setStep('result');
    } catch (err) {
      console.error('Error submitting placement test:', err);
      setError('Có lỗi xảy ra khi nộp bài thi. Bé vui lòng thử lại nhé!');
      setStep('round-3');
    }
  };

  // ---- Nộp bài khi hết giờ (câu chưa trả lời = sai) ----
  const handleTimeUpSubmit = () => {
    handleSubmit(round1Answers, round2Answers, []);
  };

  const handleStartLearning = () => {
    setStep('target-selection');
  };

  const handleTargetConfirm = () => {
    navigate('/learn', { replace: true });
  };

  // ---- RENDER ----
  if (step === 'loading-test' || step === 'submitting') {
    return (
      <div className="pt-loading">
        <div className="pt-spinner-large" />
        <p>
          {step === 'loading-test'
            ? 'Đang tải bài kiểm tra từ hệ thống...'
            : 'Đang chấm điểm và tạo lộ trình tối ưu cho bé...'}
        </p>
      </div>
    );
  }

  if (error) {
    return (
      <div className="pt-error">
        <p>{error}</p>
        <button onClick={() => {
          setError(null);
          setStep('welcome');
        }}>Quay lại</button>
      </div>
    );
  }

  return (
    <div className="placement-test-page">
      {/* ---- Đồng hồ đếm ngược ---- */}
      {timerActive && (
        <div
          className={`pt-timer-badge ${isTimerWarning ? 'pt-timer-warning' : ''}`}
          aria-live="polite"
        >
          <span className="pt-timer-icon">⏱</span>
          <span className="pt-timer-value">{formatTime(timeLeft)}</span>
        </div>
      )}

      {/* ---- Modal hết giờ ---- */}
      {showTimeUpModal && (
        <div className="pt-modal-overlay">
          <div className="pt-modal-box">
            <div className="pt-modal-icon">⏰</div>
            <h2 className="pt-modal-title">Hết giờ làm bài!</h2>
            <p className="pt-modal-desc">
              Thời gian 20 phút đã kết thúc. Những câu chưa trả lời sẽ được tính là sai.
            </p>
            <button
              className="pt-start-btn w-full"
              onClick={handleTimeUpSubmit}
            >
              Nộp bài ngay
            </button>
          </div>
        </div>
      )}

      {step === 'welcome' && (
        <WelcomeScreen
          onStartFromBasic={handleStartBasic}
          onTakePlacementTest={handleStartTest}
        />
      )}

      {step === 'round-1' && (
        <ListenAndChooseImageRound
          questions={round1Questions}
          onComplete={handleRound1Complete}
        />
      )}

      {step === 'round-2' && (
        <MatchPairRound
          questions={round2Questions}
          meanings={round2Meanings}
          onComplete={handleRound2Complete}
        />
      )}

      {step === 'round-3' && (
        <SentenceBuilderRound
          questions={round3Questions}
          onComplete={handleRound3Complete}
        />
      )}

      {step === 'result' && result && (
        <PlacementTestResultPage
          result={result}
          testData={testData}
          onStartLearning={handleStartLearning}
        />
      )}

      {step === 'target-selection' && (
        <TargetSelectionScreen
          userId={userId}
          onConfirm={handleTargetConfirm}
        />
      )}
    </div>
  );
};
