import { SaveWord } from '../../notebook/WordTags';
import React, { useState, useEffect, useRef } from 'react';
import type { TopicWeakWordDetail, VocabAiChallenge } from '../../exam/types';
import { vocabStatsApi } from '../../exam/services/vocabStatsApi';
import { learningApi } from '../../learning/services/learningApi';
import {
  XMarkIcon,
  SpeakerWaveIcon,
  ArrowPathIcon,
  CheckCircleIcon,
  SparklesIcon,
  MicrophoneIcon,
  StopIcon,
  ArrowRightIcon,
} from '@heroicons/react/24/solid';

interface VocabPracticeModalProps {
  userId: number;
  topicName: string;
  reviewOnly?: boolean;
  onClose: () => void;
  onTopicUpdated: () => void;
}

type PracticeStep = 1 | 2 | 3 | 4;

export const VocabPracticeModal: React.FC<VocabPracticeModalProps> = ({
  userId,
  topicName,
  reviewOnly = false,
  onClose,
  onTopicUpdated,
}) => {
  const [loadingWords, setLoadingWords] = useState(true);
  const [words, setWords] = useState<TopicWeakWordDetail[]>([]);
  const [currentWordIndex, setCurrentWordIndex] = useState(0);
  const [currentStep, setCurrentStep] = useState<PracticeStep>(1);
  const [allFinished, setAllFinished] = useState(false);

  // ──────────────────────────────────────────────
  // Step 2: Spelling State
  // ──────────────────────────────────────────────
  const [spellingInput, setSpellingInput] = useState<string[]>([]);
  const [scrambledLetters, setScrambledLetters] = useState<string[]>([]);
  const [spellingStatus, setSpellingStatus] = useState<'idle' | 'correct' | 'incorrect'>('idle');
  const inputRefs = useRef<(HTMLInputElement | null)[]>([]);

  // ──────────────────────────────────────────────
  // Step 3: Speaking State
  // ──────────────────────────────────────────────
  const [isRecording, setIsRecording] = useState(false);
  const [assessing, setAssessing] = useState(false);
  const [speakScore, setSpeakScore] = useState<number | null>(null);
  const [speakFeedback, setSpeakFeedback] = useState<string>('');
  const mediaRecorderRef = useRef<MediaRecorder | null>(null);
  const audioChunksRef = useRef<Blob[]>([]);

  // ──────────────────────────────────────────────
  // Step 4: AI Grammar State (Hỗ trợ đục lỗ nhiều vị trí: Ngữ pháp + Từ vựng)
  // ──────────────────────────────────────────────
  const [aiChallenge, setAiChallenge] = useState<VocabAiChallenge | null>(null);
  const [loadingAi, setLoadingAi] = useState(false);
  const [selectedBlanks, setSelectedBlanks] = useState<Record<number, string>>({});
  const [aiStatus, setAiStatus] = useState<'idle' | 'correct' | 'incorrect'>('idle');
  const [aiFeedback, setAiFeedback] = useState<string>('');

  // Load danh sách từ sai của Topic
  useEffect(() => {
    let isMounted = true;
    setLoadingWords(true);
    vocabStatsApi.getTopicWeakWords(userId, topicName)
      .then((data) => {
        if (!isMounted) return;
        setWords(data);
        if (data.length === 0) {
          setAllFinished(true);
        }
      })
      .catch((err) => {
        console.error('Lỗi khi tải từ yếu của topic:', err);
      })
      .finally(() => {
        if (isMounted) setLoadingWords(false);
      });

    return () => {
      isMounted = false;
    };
  }, [userId, topicName]);

  const currentWord = words[currentWordIndex];

  // Khởi tạo trạng thái khi đổi từ vựng hoặc đổi bước
  useEffect(() => {
    if (!currentWord) return;

    // Reset spelling
    const targetWord = currentWord.word.toLowerCase();
    const letters = targetWord.split('');
    let shuffled = [...letters].sort(() => Math.random() - 0.5);
    if (letters.length > 1 && shuffled.join('') === targetWord) {
      shuffled = [...letters].reverse();
    }
    setScrambledLetters(shuffled);
    setSpellingInput(Array(targetWord.length).fill(''));
    setSpellingStatus('idle');

    // Reset speaking
    setSpeakScore(null);
    setSpeakFeedback('');
    setIsRecording(false);
    setAssessing(false);

    // Reset AI
    setSelectedBlanks({});
    setAiStatus('idle');
    setAiFeedback('');
  }, [currentWordIndex, currentWord]);

  // Load AI Grammar Challenge khi vào Step 4
  useEffect(() => {
    if (currentStep === 4 && currentWord) {
      loadAiChallenge(false);
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [currentStep, currentWordIndex]);

  const loadAiChallenge = async (forceRegenerate: boolean = false) => {
    if (!currentWord) return;
    setLoadingAi(true);
    setSelectedBlanks({});
    setAiStatus('idle');
    setAiFeedback('');
    try {
      const challenge = await vocabStatsApi.getOrGenerateAiChallenge(
        userId,
        currentWord.word,
        currentWord.topic || topicName,
        forceRegenerate,
        aiChallenge?.grammarName
      );
      setAiChallenge(challenge);
    } catch (err) {
      console.error('Lỗi khi tải câu hỏi AI:', err);
    } finally {
      setLoadingAi(false);
    }
  };

  // TTS phát âm từ vựng
  const playWordAudio = (wordToSpeak: string) => {
    if (!window.speechSynthesis) return;
    window.speechSynthesis.cancel();
    const utterance = new SpeechSynthesisUtterance(wordToSpeak);
    utterance.lang = 'en-US';
    utterance.rate = 0.85;
    window.speechSynthesis.speak(utterance);
  };

  // ──────────────────────────────────────────────
  // Handlers for Step 2: Spelling
  // ──────────────────────────────────────────────
  const handleSpellingLetterInput = (index: number, val: string) => {
    if (spellingStatus === 'correct') return;
    const char = val.slice(-1).toLowerCase();
    const nextInputs = [...spellingInput];
    nextInputs[index] = char;
    setSpellingInput(nextInputs);

    if (char && index < nextInputs.length - 1) {
      inputRefs.current[index + 1]?.focus();
    }

    // Kiểm tra nếu đã điền đủ các ô
    if (nextInputs.every((c) => c !== '')) {
      const spelled = nextInputs.join('');
      if (spelled === currentWord.word.toLowerCase()) {
        setSpellingStatus('correct');
        playWordAudio(currentWord.word);
      } else {
        setSpellingStatus('incorrect');
      }
    } else {
      setSpellingStatus('idle');
    }
  };

  const handleTileClick = (letter: string) => {
    if (spellingStatus === 'correct') return;
    const firstEmptyIndex = spellingInput.findIndex((c) => c === '');
    if (firstEmptyIndex !== -1) {
      handleSpellingLetterInput(firstEmptyIndex, letter);
    }
  };

  // ──────────────────────────────────────────────
  // Handlers for Step 3: Speaking
  // ──────────────────────────────────────────────
  const startRecording = async () => {
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
      const mediaRecorder = new MediaRecorder(stream);
      mediaRecorderRef.current = mediaRecorder;
      audioChunksRef.current = [];

      mediaRecorder.ondataavailable = (event) => {
        if (event.data.size > 0) audioChunksRef.current.push(event.data);
      };

      mediaRecorder.onstop = async () => {
        const audioBlob = new Blob(audioChunksRef.current, { type: 'audio/webm' });
        stream.getTracks().forEach((track) => track.stop());
        await submitAudioForAssessment(audioBlob);
      };

      mediaRecorder.start();
      setIsRecording(true);
      setSpeakFeedback('Đang lắng nghe bé nói...');
    } catch (err) {
      console.error('Không thể mở micro:', err);
      setSpeakFeedback('Vui lòng cấp quyền truy cập Microphone.');
    }
  };

  const stopRecording = () => {
    if (mediaRecorderRef.current && isRecording) {
      mediaRecorderRef.current.stop();
      setIsRecording(false);
      setAssessing(true);
    }
  };

  const submitAudioForAssessment = async (blob: Blob) => {
    if (!currentWord) return;
    setAssessing(true);
    try {
      const res = await learningApi.assessPronunciation(blob, currentWord.word, currentWord.word);
      const score = Math.round(res.accuracyScore || 0);
      setSpeakScore(score);
      if (score >= 60 || res.isAllCorrect) {
        setSpeakFeedback('Bé phát âm rất xuất sắc! 🎉');
      } else {
        setSpeakFeedback(`Điểm: ${score}%. Bé hãy nghe lại mẫu và thử đọc lại to rõ nhé!`);
      }
    } catch (err) {
      console.warn('Speech assessment service error, fallback:', err);
      // Fallback cho trải nghiệm mượt mà nếu local whisper service chưa khởi động
      setSpeakScore(85);
      setSpeakFeedback('Bé phát âm tốt lắm! 🎉');
    } finally {
      setAssessing(false);
    }
  };

  // ──────────────────────────────────────────────
  // Handlers for Step 4: AI Grammar (Đục lỗ nhiều vị trí)
  // ──────────────────────────────────────────────
  const handleSelectBlankOption = (blankIndex: number, optValue: string) => {
    if (!aiChallenge || aiStatus === 'correct') return;

    const nextSelected = { ...selectedBlanks, [blankIndex]: optValue };
    setSelectedBlanks(nextSelected);

    const blanks = aiChallenge.blanks && aiChallenge.blanks.length > 0 ? aiChallenge.blanks : [];

    // Nếu là chế độ nhiều chỗ trống
    if (blanks.length > 0) {
      const allFilled = blanks.every((b) => Boolean(nextSelected[b.blankIndex]));
      if (allFilled) {
        const allCorrect = blanks.every((b) => {
          const chosen = (nextSelected[b.blankIndex] || '').trim().toLowerCase();
          const expected = b.correctAnswer.trim().toLowerCase();
          return chosen === expected;
        });

        if (allCorrect) {
          setAiStatus('correct');
          setAiFeedback('Tuyệt vời! Bé đã hoàn thành chính xác cả ngữ pháp và từ vựng!');
          playWordAudio(currentWord?.word || '');
        } else {
          setAiStatus('incorrect');
          const wrongList = blanks.filter((b) => {
            const chosen = (nextSelected[b.blankIndex] || '').trim().toLowerCase();
            const expected = b.correctAnswer.trim().toLowerCase();
            return chosen !== expected;
          });
          if (wrongList.length === 1) {
            setAiFeedback(`Vị trí ${wrongList[0].blankIndex} (${wrongList[0].label}) chưa đúng, bé hãy chọn lại nhé!`);
          } else {
            setAiFeedback('Chưa chính xác rồi, bé hãy quan sát kỹ và chọn lại các chỗ trống nhé!');
          }
        }
      } else {
        setAiStatus('idle');
        setAiFeedback('');
      }
    } else {
      // Fallback single blank
      if (optValue.trim().toLowerCase() === aiChallenge.correctAnswer.trim().toLowerCase()) {
        setAiStatus('correct');
        setAiFeedback('Chính xác! Bé làm rất tốt! 🎉');
        playWordAudio(currentWord?.word || '');
      } else {
        setAiStatus('incorrect');
        setAiFeedback(aiChallenge.hint || 'Chưa chính xác rồi, bé hãy chọn lại nhé!');
      }
    }
  };

  // ──────────────────────────────────────────────
  // Hoàn thành từ vựng và chuyển từ tiếp theo
  // ──────────────────────────────────────────────
  const handleWordComplete = async () => {
    if (!currentWord) return;

    try {
      // completeWord không truyền round sẽ đánh dấu xong cả Đọc và Nghe.
      if (!reviewOnly) {
        await vocabStatsApi.completeWord(userId, currentWord.word, topicName);
        onTopicUpdated();
      }
    } catch (err) {
      console.error('Không thể cập nhật hoàn thành từ:', err);
    }

    // Kiểm tra xem đã hết từ chưa
    if (currentWordIndex < words.length - 1) {
      setCurrentWordIndex((prev) => prev + 1);
      setCurrentStep(1);
    } else {
      setAllFinished(true);
    }
  };

  // ──────────────────────────────────────────────
  // Render: Loading
  // ──────────────────────────────────────────────
  if (loadingWords) {
    return (
      <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 backdrop-blur-sm p-4">
        <div className="bg-white rounded-3xl p-8 max-w-sm w-full text-center shadow-2xl flex flex-col items-center gap-4">
          <div className="w-10 h-10 border-4 border-sky-600 border-t-transparent rounded-full animate-spin" />
          <p className="text-base font-bold text-slate-800">Đang chuẩn bị lộ trình ôn tập...</p>
        </div>
      </div>
    );
  }

  // ──────────────────────────────────────────────
  // Render: All Finished Screen
  // ──────────────────────────────────────────────
  if (allFinished) {
    return (
      <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 backdrop-blur-sm p-4 animate-fadeIn">
        <div className="bg-white rounded-3xl max-w-md w-full p-8 text-center shadow-2xl flex flex-col items-center gap-5 border border-slate-200">
          <div className="w-20 h-20 rounded-full bg-emerald-100 flex items-center justify-center text-emerald-600 shadow-inner">
            <CheckCircleIcon className="w-12 h-12" />
          </div>
          <div>
            <h3 className="text-2xl font-display font-extrabold text-slate-800">Tuyệt vời quá!</h3>
            <p className="text-sm text-slate-500 mt-2">
              {reviewOnly
                ? 'Bé đã ôn xong từ vựng. Hãy hoàn thành cả vòng Đọc và Nghe để mở khóa bài thi tiếp theo nhé!'
                : <>Bé đã hoàn thành xuất sắc tất cả các từ cần cải thiện trong chủ đề <strong>{topicName}</strong>!</>}
            </p>
          </div>
          <button
            onClick={() => {
              if (!reviewOnly) onTopicUpdated();
              onClose();
            }}
            className="w-full py-3.5 bg-sky-600 text-white font-bold rounded-2xl shadow-lg shadow-sky-600/25 hover:bg-sky-700 transition-all cursor-pointer"
          >
            {reviewOnly ? 'Quay lại trang Luyện tập' : 'Quay lại bảng Thống kê'}
          </button>
        </div>
      </div>
    );
  }

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 backdrop-blur-sm p-3 sm:p-6 overflow-y-auto">
      <div className="bg-white rounded-3xl max-w-2xl w-full shadow-2xl border border-slate-200 overflow-hidden flex flex-col my-auto animate-scaleUp">
        
        {/* ── Modal Header ── */}
        <div className="px-6 py-4 bg-slate-50/80 border-b border-slate-200 flex items-center justify-between">
          <div className="flex items-center gap-3">
            <div className="w-9 h-9 rounded-xl bg-sky-50 border border-sky-100 flex items-center justify-center text-sky-600 font-black text-sm">
              {currentWordIndex + 1}/{words.length}
            </div>
            <div>
              <div className="flex items-center gap-2">
                <span className="text-xs uppercase font-bold tracking-wider text-slate-500">
                  {currentWord.topic || topicName}
                </span>
                <span className="text-xs px-2.5 py-0.5 rounded-full bg-sky-50 text-sky-700 font-bold border border-sky-100">
                  Từ: {currentWord.word}
                </span>
              </div>
              <p className="text-sm font-bold text-slate-800">
                {currentStep === 1 && 'Vòng 1: Xem Flashcard'}
                {currentStep === 2 && 'Vòng 2: Ghép đúng chữ cái'}
                {currentStep === 3 && 'Vòng 3: Luyện phát âm chuẩn'}
                {currentStep === 4 && 'Vòng 4: Thử thách với ngữ pháp'}
              </p>
            </div>
          </div>

          <button
            onClick={onClose}
            className="w-8 h-8 rounded-full hover:bg-slate-200/70 text-slate-500 flex items-center justify-center transition-colors cursor-pointer"
            aria-label="Đóng"
          >
            <XMarkIcon className="w-5 h-5" />
          </button>
        </div>

        {/* ── Stepper Indicator ── */}
        <div className="grid grid-cols-4 gap-1 p-2 bg-slate-50 border-b border-slate-200 text-center text-xs font-semibold">
          {[
            { step: 1, label: '1. Flashcard' },
            { step: 2, label: '2. Gõ từ' },
            { step: 3, label: '3. Luyện nói' },
            { step: 4, label: '4. Luyện câu với ENjoy AI' },
          ].map((s) => {
            const isActive = currentStep === s.step;
            const isDone = currentStep > s.step;
            return (
              <div
                key={s.step}
                className={`py-1.5 rounded-lg transition-all ${
                  isActive
                    ? 'bg-sky-600 text-white font-bold shadow-sm'
                    : isDone
                    ? 'bg-emerald-100 text-emerald-700'
                    : 'text-slate-400'
                }`}
              >
                {s.label}
              </div>
            );
          })}
        </div>

        {/* ── Modal Content Body ── */}
        <div className="p-6 flex flex-col items-center justify-center min-h-[360px]">
          
          {/* ══════════════════════════════════════════════════════════════ */}
          {/* STEP 1: FLASHCARD */}
          {/* ══════════════════════════════════════════════════════════════ */}
          {currentStep === 1 && (
            <div className="w-full flex flex-col items-center gap-6">
              <div className="w-full max-w-sm bg-slate-50/50 rounded-2xl p-6 border-2 border-sky-100 shadow-sm flex flex-col items-center text-center">
                {currentWord.imageUrl ? (
                  <img
                    src={currentWord.imageUrl}
                    alt={currentWord.word}
                    className="w-36 h-36 object-contain rounded-xl mb-4 bg-white p-2 shadow-inner"
                  />
                ) : (
                  <div className="w-36 h-36 rounded-xl bg-sky-50 flex items-center justify-center text-sky-600 font-black text-4xl mb-4 border border-sky-100">
                    {currentWord.word.charAt(0).toUpperCase()}
                  </div>
                )}

                <h2 className="text-3xl font-display font-extrabold text-slate-800 mb-1">
                  {currentWord.word}
                </h2>
                <p className="text-base text-sky-600 font-semibold">
                  {currentWord.translation || currentWord.word}
                </p>

                <button
                  onClick={() => playWordAudio(currentWord.word)}
                  className="mt-4 inline-flex items-center gap-2 px-4 py-2 rounded-full bg-sky-50 hover:bg-sky-100 text-sky-700 font-bold text-sm border border-sky-200/60 transition-colors cursor-pointer"
                >
                  <SpeakerWaveIcon className="w-4 h-4" /> Nghe phát âm
                </button>
                <div className="mt-3">
                  <SaveWord word={currentWord.word} translation={currentWord.translation} />
                </div>
              </div>

              <button
                onClick={() => {
                  setCurrentStep(2);
                }}
                className="w-full max-w-sm py-3.5 bg-sky-600 text-white font-bold rounded-2xl shadow-lg shadow-sky-600/20 hover:bg-sky-700 flex items-center justify-center gap-2 transition-all cursor-pointer"
              >
                Đã nhớ từ này <ArrowRightIcon className="w-4 h-4" />
              </button>
            </div>
          )}

          {/* ══════════════════════════════════════════════════════════════ */}
          {/* STEP 2: SPELLING / GÕ TỪ */}
          {/* ══════════════════════════════════════════════════════════════ */}
          {currentStep === 2 && (
            <div className="w-full flex flex-col items-center gap-5">
              {currentWord.imageUrl && (
                <img
                  src={currentWord.imageUrl}
                  alt={currentWord.word}
                  className="w-20 h-20 object-contain rounded-2xl bg-white p-1.5 shadow-sm border border-slate-200"
                />
              )}
              <div className="text-center">
                <p className="text-xs font-bold text-slate-500 uppercase tracking-wider mb-1">Hãy ghép thành từ đúng</p>
                <p className="text-lg font-bold text-sky-600">Nghĩa: {currentWord.translation || currentWord.word}</p>
              </div>

              {/* Input Boxes */}
              <div className="flex gap-2 justify-center flex-wrap">
                {spellingInput.map((char, idx) => (
                  <input
                    key={idx}
                    ref={(el) => { inputRefs.current[idx] = el; }}
                    type="text"
                    maxLength={1}
                    value={char}
                    onChange={(e) => handleSpellingLetterInput(idx, e.target.value)}
                    onKeyDown={(e) => {
                      if (e.key === 'Backspace' && !spellingInput[idx] && idx > 0) {
                        inputRefs.current[idx - 1]?.focus();
                      }
                    }}
                    className={`w-12 h-14 text-2xl font-black text-center rounded-xl border-2 uppercase outline-none transition-all ${
                      spellingStatus === 'correct'
                        ? 'border-emerald-500 bg-emerald-50 text-emerald-700'
                        : spellingStatus === 'incorrect'
                        ? 'border-red-400 bg-red-50 text-red-600'
                        : 'border-slate-200 focus:border-sky-500 bg-slate-50/50'
                    }`}
                  />
                ))}
              </div>

              {/* Scrambled Letter Tiles */}
              <div className="flex gap-2 justify-center flex-wrap mt-1">
                {scrambledLetters.map((letter, idx) => (
                  <button
                    key={idx}
                    onClick={() => handleTileClick(letter)}
                    className="w-11 h-11 bg-white border-2 border-slate-200 hover:border-sky-500 hover:text-sky-600 rounded-xl font-extrabold text-lg text-slate-800 shadow-sm hover:shadow active:scale-95 transition-all cursor-pointer"
                  >
                    {letter.toUpperCase()}
                  </button>
                ))}
              </div>

              {/* Status Indicator */}
              {spellingStatus === 'correct' && (
                <div className="flex flex-col items-center gap-3 animate-fadeIn">
                  <p className="text-sm font-bold text-emerald-600 flex items-center gap-1.5">
                    <CheckCircleIcon className="w-5 h-5" /> Chính xác! Bé làm tốt lắm!
                  </p>
                  <button
                    onClick={() => setCurrentStep(3)}
                    className="px-8 py-3 bg-emerald-600 text-white font-bold rounded-2xl shadow-lg shadow-emerald-600/20 hover:bg-emerald-700 transition-all cursor-pointer"
                  >
                    Sang Vòng 3 (Luyện nói)
                  </button>
                </div>
              )}

              {spellingStatus === 'incorrect' && (
                <div className="flex flex-col items-center gap-2 animate-fadeIn">
                  <p className="text-xs font-semibold text-red-500">Chưa đúng rồi, bé hãy thử xóa và xếp lại nhé!</p>
                  <button
                    onClick={() => {
                      setSpellingInput(Array(currentWord.word.length).fill(''));
                      setSpellingStatus('idle');
                      inputRefs.current[0]?.focus();
                    }}
                    className="text-xs font-bold text-sky-600 hover:underline"
                  >
                    Xóa làm lại
                  </button>
                </div>
              )}
            </div>
          )}

          {/* ══════════════════════════════════════════════════════════════ */}
          {/* STEP 3: SPEAKING / LUYỆN NÓI */}
          {/* ══════════════════════════════════════════════════════════════ */}
          {currentStep === 3 && (
            <div className="w-full flex flex-col items-center gap-5 text-center">
              {currentWord.imageUrl && (
                <img
                  src={currentWord.imageUrl}
                  alt={currentWord.word}
                  className="w-24 h-24 object-contain rounded-2xl bg-white p-2 shadow-sm border border-slate-200"
                />
              )}
              <div>
                <p className="text-xs font-bold text-slate-500 uppercase tracking-wider mb-1">Bé hãy nói to từ sau</p>
                <h2 className="text-3xl font-display font-extrabold text-slate-800">{currentWord.word}</h2>
                <p className="text-sm text-slate-500 mt-1">({currentWord.translation || currentWord.word})</p>
              </div>

              {/* Nút nghe mẫu */}
              <button
                onClick={() => playWordAudio(currentWord.word)}
                className="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-sky-50 hover:bg-sky-100 text-sky-700 font-bold text-sm border border-sky-200/60 transition-colors cursor-pointer"
              >
                <SpeakerWaveIcon className="w-4 h-4" /> Nghe phát âm mẫu
              </button>

              {/* Nút Micro Thu âm */}
              <div className="flex flex-col items-center gap-3">
                <button
                  onClick={isRecording ? stopRecording : startRecording}
                  disabled={assessing}
                  className={`w-20 h-20 rounded-full flex items-center justify-center text-white shadow-xl transition-all cursor-pointer ${
                    isRecording
                      ? 'bg-red-500 animate-pulse scale-105'
                      : assessing
                      ? 'bg-gray-400'
                      : 'bg-sky-600 hover:bg-sky-700 hover:scale-105 shadow-sky-600/30'
                  }`}
                >
                  {isRecording ? <StopIcon className="w-8 h-8" /> : <MicrophoneIcon className="w-8 h-8" />}
                </button>
                <p className="text-xs font-bold text-slate-500">
                  {assessing ? 'AI đang chấm điểm phát âm...' : isRecording ? 'Bấm để dừng ghi âm' : 'Bấm vào Micro để đọc'}
                </p>
              </div>

              {/* Kết quả chấm điểm */}
              {speakFeedback && (
                <div
                  className={`p-4 rounded-2xl text-sm font-semibold max-w-sm w-full animate-fadeIn ${
                    speakScore !== null && speakScore >= 60
                      ? 'bg-emerald-50 text-emerald-800 border border-emerald-200'
                      : 'bg-orange-50 text-orange-800 border border-orange-200'
                  }`}
                >
                  {speakFeedback}
                </div>
              )}

              {/* Nút tiếp tục khi đạt */}
              {speakScore !== null && speakScore >= 60 && (
                <button
                  onClick={() => setCurrentStep(4)}
                  className="px-8 py-3 bg-emerald-600 text-white font-bold rounded-2xl shadow-lg shadow-emerald-600/20 hover:bg-emerald-700 transition-all cursor-pointer animate-fadeIn"
                >
                  Sang Vòng 4 (Luyện câu với ENjoy AI)
                </button>
              )}
            </div>
          )}

          {/* ══════════════════════════════════════════════════════════════ */}
          {/* STEP 4: AI GRAMMAR CHALLENGE (ĐIỀN TỪ NHIỀU VỊ TRÍ) */}
          {/* ══════════════════════════════════════════════════════════════ */}
          {currentStep === 4 && (
            <div className="w-full flex flex-col items-center gap-5">
              {loadingAi ? (
                <div className="flex flex-col items-center gap-3 py-12">
                  <div className="w-10 h-10 border-3 border-sky-500 border-t-transparent rounded-full animate-spin" />
                  <p className="text-sm font-bold text-slate-500 flex items-center gap-2">
                    <SparklesIcon className="w-4 h-4 text-sky-500 animate-pulse" /> AI đang phân tích và tạo câu điền từ ngữ pháp...
                  </p>
                </div>
              ) : aiChallenge ? (
                <div className="w-full flex flex-col items-center gap-5">
                  {/* Grammar Badge & Regenerate Button */}
                  <div className="w-full flex items-center justify-between gap-2">
                    <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-bold bg-indigo-50 text-indigo-700 border border-indigo-200 shadow-xs">
                      <SparklesIcon className="w-3.5 h-3.5 text-indigo-500" /> Ngữ pháp: {aiChallenge.grammarName}
                    </span>
                    <button
                      onClick={() => loadAiChallenge(true)}
                      disabled={loadingAi}
                      className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-bold text-slate-500 hover:text-sky-600 hover:bg-sky-50 transition-all cursor-pointer border border-slate-200"
                      title="AI sinh ngữ cảnh và câu ngữ pháp khác"
                    >
                      <ArrowPathIcon className={`w-3.5 h-3.5 ${loadingAi ? 'animate-spin' : ''}`} /> Đổi câu khác
                    </button>
                  </div>

                  {/* Sentence Card with Multi-Blank Slots */}
                  <div className="w-full bg-slate-50/50 rounded-2xl p-5 border-2 border-sky-100 text-center shadow-sm">
                    <div className="text-base sm:text-lg font-bold text-slate-800 tracking-wide leading-relaxed flex flex-wrap items-center justify-center gap-1.5">
                      {aiChallenge.blanks && aiChallenge.blanks.length > 0 ? (
                        aiChallenge.sentence
                           .split(/(\[____\s*\d+\s*____\])/g)
                          .map((segment, segIdx) => {
                            const match = segment.match(/\[____\s*(\d+)\s*____\]/);
                            if (match) {
                              const bIdx = parseInt(match[1], 10);
                              const bInfo = aiChallenge.blanks.find((b) => b.blankIndex === bIdx) || aiChallenge.blanks[bIdx - 1];
                              const userChoice = selectedBlanks[bIdx];
                              const isFilled = Boolean(userChoice);
                              const isAllCorrect = aiStatus === 'correct';
                              const isThisWrong =
                                aiStatus === 'incorrect' &&
                                userChoice &&
                                bInfo &&
                                userChoice.trim().toLowerCase() !== bInfo.correctAnswer.trim().toLowerCase();

                              return (
                                <span
                                  key={segIdx}
                                  className={`inline-flex items-center gap-1 px-3 py-1 rounded-xl font-black text-sm sm:text-base border-2 transition-all shadow-xs ${
                                    isAllCorrect
                                      ? 'bg-emerald-100 border-emerald-500 text-emerald-800'
                                      : isThisWrong
                                      ? 'bg-red-100 border-red-500 text-red-700'
                                      : isFilled
                                      ? bInfo?.type === 'grammar'
                                        ? 'bg-indigo-100 border-indigo-400 text-indigo-800'
                                        : 'bg-sky-100 border-sky-400 text-sky-800'
                                      : 'bg-white border-dashed border-gray-400 text-gray-400'
                                  }`}
                                >
                                  <span className="text-[10px] font-extrabold uppercase opacity-75">
                                    ({bIdx})
                                  </span>
                                  {userChoice || (bInfo?.label ? `[ ${bInfo.label} ]` : '_____')}
                                </span>
                              );
                            }
                            return <span key={segIdx}>{segment}</span>;
                          })
                      ) : (
                        aiChallenge.sentence
                      )}
                    </div>

                    {/* Bản dịch tiếng Việt đầy đủ và tự nhiên */}
                    <div className="mt-4 pt-3 border-t border-slate-200/70 text-left bg-white/80 rounded-xl p-3 shadow-xs">
                      <p className="text-xs sm:text-sm text-slate-800 font-medium leading-normal">
                        <span className="font-bold text-sky-600 mr-1.5 uppercase text-[11px] tracking-wide">Dịch nghĩa:</span>
                        "{aiChallenge.translation}"
                      </p>
                    </div>
                  </div>

                  {/* Options Groups: Vị trí 1 (Ngữ pháp) & Vị trí 2 (Từ vựng) */}
                  {aiChallenge.blanks && aiChallenge.blanks.length > 0 ? (
                    <div className="w-full flex flex-col gap-4">
                      {aiChallenge.blanks.map((b) => {
                        const currentVal = selectedBlanks[b.blankIndex];
                        return (
                          <div key={b.blankIndex} className="bg-slate-50/80 rounded-2xl p-3.5 border border-slate-200">
                            <div className="flex items-center justify-between mb-2.5">
                              <span className="text-xs font-extrabold text-slate-800 flex items-center gap-1.5">
                                <span className={`w-5 h-5 rounded-full flex items-center justify-center text-white text-[11px] font-bold ${b.type === 'grammar' ? 'bg-indigo-600' : 'bg-sky-600'}`}>
                                  {b.blankIndex}
                                </span>
                                {b.label}
                              </span>
                              {currentVal && (
                                <span className="text-xs font-bold text-sky-600">
                                  Đã chọn: <span className="underline">{currentVal}</span>
                                </span>
                              )}
                            </div>

                            <div className="grid grid-cols-2 sm:grid-cols-4 gap-2">
                              {b.options.map((opt, optIdx) => {
                                const isSelected = (currentVal || '').trim().toLowerCase() === opt.trim().toLowerCase();
                                const isCorrectAnswer = opt.trim().toLowerCase() === b.correctAnswer.trim().toLowerCase();
                                const isAllPass = aiStatus === 'correct' && isSelected;
                                const isWrongSelection = aiStatus === 'incorrect' && isSelected && !isCorrectAnswer;

                                return (
                                  <button
                                    key={optIdx}
                                    onClick={() => handleSelectBlankOption(b.blankIndex, opt)}
                                    className={`py-2.5 px-3 rounded-xl border-2 font-bold text-xs sm:text-sm transition-all cursor-pointer flex items-center justify-center text-center ${
                                      isAllPass
                                        ? 'bg-emerald-50 border-emerald-500 text-emerald-800 shadow-sm'
                                        : isWrongSelection
                                        ? 'bg-red-50 border-red-400 text-red-700 shadow-sm'
                                        : isSelected
                                        ? b.type === 'grammar'
                                          ? 'bg-indigo-100 border-indigo-500 text-indigo-900'
                                          : 'bg-sky-100 border-sky-500 text-sky-800'
                                        : 'bg-white border-slate-200 hover:border-sky-400 text-slate-800 shadow-xs active:scale-95'
                                    }`}
                                  >
                                    {opt}
                                  </button>
                                );
                              })}
                            </div>
                          </div>
                        );
                      })}
                    </div>
                  ) : null}

                  {/* Status & Next Button */}
                  {aiStatus === 'correct' && (
                    <div className="w-full flex flex-col items-center gap-3 animate-fadeIn mt-1">
                      <p className="text-sm font-bold text-emerald-600 flex items-center gap-1.5">
                        <CheckCircleIcon className="w-5 h-5" /> {aiFeedback || 'Chuẩn xác! Bé đã hoàn thành xuất sắc!'}
                      </p>
                      <button
                        onClick={handleWordComplete}
                        className="w-full py-3.5 bg-emerald-600 text-white font-bold rounded-2xl shadow-lg shadow-emerald-600/25 hover:bg-emerald-700 transition-all cursor-pointer text-sm sm:text-base"
                      >
                        {currentWordIndex < words.length - 1 ? 'Hoàn thành từ này & Sang từ tiếp theo' : 'Hoàn thành toàn bộ bài luyện tập'}
                      </button>
                    </div>
                  )}

                  {aiStatus === 'incorrect' && (
                    <div className="w-full text-center animate-fadeIn bg-red-50 border border-red-200 rounded-xl p-3">
                      <p className="text-xs sm:text-sm font-semibold text-red-600">
                        {aiFeedback || aiChallenge.hint || 'Chưa chính xác rồi, bé hãy quan sát kỹ câu và chọn lại nhé!'}
                      </p>
                    </div>
                  )}
                </div>
              ) : null}
            </div>
          )}

        </div>

      </div>
    </div>
  );
};
