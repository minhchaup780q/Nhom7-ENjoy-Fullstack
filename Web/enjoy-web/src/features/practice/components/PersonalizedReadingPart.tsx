import React, { useState, useEffect } from 'react';
import type { ReadingExerciseData } from '../services/personalizedPracticeService';
import {
  CheckCircleIcon,
  XCircleIcon,
  ArrowRightIcon,
  ArrowPathIcon,
  SparklesIcon,
} from '@heroicons/react/24/solid';

interface Props {
  data: ReadingExerciseData;
  currentPage: number;
  totalPages: number;
  onPageComplete: () => void;
  onRegenerate?: () => void;
  isRegenerating?: boolean;
}

export const PersonalizedReadingPart: React.FC<Props> = ({
  data,
  currentPage,
  totalPages,
  onPageComplete,
  onRegenerate,
  isRegenerating = false,
}) => {
  // Đáp án user đã điền cho từng position: { [position]: selectedWord }
  const [filledAnswers, setFilledAnswers] = useState<Record<number, string>>({});
  // Từ đang được chọn từ Word Bank
  const [selectedWord, setSelectedWord] = useState<string | null>(null);
  // Trạng thái đã kiểm tra kết quả chưa
  const [isSubmitted, setIsSubmitted] = useState<boolean>(false);
  const [isCorrectAll, setIsCorrectAll] = useState<boolean>(false);
  const [showTranslation, setShowTranslation] = useState<boolean>(false);

  useEffect(() => {
    setFilledAnswers({});
    setSelectedWord(null);
    setIsSubmitted(false);
    setIsCorrectAll(false);
    setShowTranslation(false);
  }, [currentPage, data]);

  const words = data.words;
  const blanks = data.blanks;

  // Xử lý khi click vào 1 từ trong Word Bank
  const handleSelectWord = (word: string) => {
    if (isSubmitted) return;
    if (selectedWord === word) {
      setSelectedWord(null);
    } else {
      setSelectedWord(word);
    }
  };

  // Xử lý khi click vào ô trống trong đoạn văn
  const handleSlotClick = (position: number) => {
    if (isSubmitted) return;
    if (selectedWord) {
      // Điền từ đang chọn vào ô này
      setFilledAnswers((prev) => ({ ...prev, [position]: selectedWord }));
      setSelectedWord(null);
    } else if (filledAnswers[position]) {
      // Click vào ô đã có từ -> gỡ từ ra
      setFilledAnswers((prev) => {
        const next = { ...prev };
        delete next[position];
        return next;
      });
    }
  };

  // Kiểm tra đáp án
  const handleCheckAnswers = () => {
    let allCorrect = true;
    for (const blank of blanks) {
      const userAns = (filledAnswers[blank.position] || '').trim().toLowerCase();
      const expected = blank.answer.trim().toLowerCase();
      if (userAns !== expected) {
        allCorrect = false;
        break;
      }
    }
    setIsCorrectAll(allCorrect);
    setIsSubmitted(true);
  };

  // Làm lại trang này
  const handleRetry = () => {
    setFilledAnswers({});
    setSelectedWord(null);
    setIsSubmitted(false);
    setIsCorrectAll(false);
  };

  // Kiểm tra xem tất cả các ô trống đã được điền chưa
  const isAllFilled = blanks.length > 0 && blanks.every((b) => !!filledAnswers[b.position]);

  // Render câu chuyện có chèn các slot đục lỗ chuẩn Cambridge Part 4
  const renderStoryWithSlots = () => {
    // Tách bằng token chuẩn __SLOT_1__, __SLOT_2__...
    const parts = data.blankStory.split(/(__SLOT_\d+__)/g);

    return parts.map((part, index) => {
      const match = part.match(/__SLOT_(\d+)__/);
      if (match) {
        const position = parseInt(match[1], 10);
        const blankInfo = blanks.find((b) => b.position === position);

        // NẾU KHÔNG CÓ TRONG DANH SÁCH BLANKS THÌ KHÔNG RENDER
        if (!blankInfo) {
          return null;
        }

        const currentAns = filledAnswers[position];

        let slotStyle = 'border-dashed border-2 border-sky-400 bg-sky-50/50 text-sky-700';
        if (isSubmitted && blankInfo) {
          const isCorrect = (currentAns || '').trim().toLowerCase() === blankInfo.answer.trim().toLowerCase();
          slotStyle = isCorrect
            ? 'border-solid border-2 border-emerald-500 bg-emerald-50 text-emerald-800 font-bold'
            : 'border-solid border-2 border-red-500 bg-red-50 text-red-800 font-bold';
        } else if (currentAns) {
          slotStyle = 'border-solid border-2 border-indigo-400 bg-indigo-50 text-indigo-900 font-bold shadow-sm';
        }

        return (
          <span
            key={index}
            onClick={() => handleSlotClick(position)}
            className={`inline-flex items-center gap-1.5 px-3 py-1 my-1 mx-1.5 rounded-xl text-sm md:text-base font-extrabold cursor-pointer transition-all duration-150 select-none ${slotStyle} ${
              !currentAns && selectedWord ? 'animate-pulse ring-2 ring-sky-500 ring-offset-1' : ''
            }`}
            title={currentAns ? 'Click để gỡ từ này' : 'Click để điền từ đang chọn'}
          >
            <span className="text-xs text-sky-700 font-black">({position})</span>
            {currentAns ? (
              <span>{currentAns}</span>
            ) : (
              <span className="text-gray-400 font-normal px-2">______</span>
            )}
            {isSubmitted && blankInfo && (
              <span>
                {(currentAns || '').trim().toLowerCase() === blankInfo.answer.trim().toLowerCase() ? (
                  <CheckCircleIcon className="w-4 h-4 text-emerald-600 inline ml-1" />
                ) : (
                  <span className="text-xs text-red-600 inline ml-1 font-bold">
                    <XCircleIcon className="w-4 h-4 text-red-500 inline mr-0.5" />
                    ({blankInfo.answer})
                  </span>
                )}
              </span>
            )}
          </span>
        );
      }
      return <span key={index}>{part}</span>;
    });
  };

  return (
    <div className="flex flex-col gap-5 w-full max-w-6xl mx-auto">
      <div className="flex items-center justify-between gap-3 flex-wrap">
        <p className="text-sm text-slate-600 font-medium">
          Chọn từ thích hợp trong <strong>Word Bank</strong> rồi bấm vào ô trống để điền vào đoạn văn.
        </p>
        {onRegenerate && (
          <button
            type="button"
            disabled={isRegenerating}
            onClick={onRegenerate}
            className="inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-xl border border-slate-200 bg-white hover:bg-slate-50 text-xs font-bold text-slate-600 hover:text-sky-700 transition-colors cursor-pointer disabled:opacity-50"
          >
            <ArrowPathIcon className={`w-3.5 h-3.5 ${isRegenerating ? 'animate-spin' : ''}`} />
            <span>Đổi câu khác</span>
          </button>
        )}
      </div>

      {/* ── Khu vực chính 2 cột: Word Bank bên trái, Đoạn văn bên phải ── */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        {/* CỘT TRÁI: Word Bank (Chiếm 4-5 phần) */}
        <div className="lg:col-span-5 bg-white rounded-3xl border-2 border-gray-200 p-5 shadow-sm flex flex-col gap-4">
          <div className="flex items-center justify-between pb-2 border-b border-gray-100">
            <span className="text-sm font-bold text-gray-700 tracking-wider">Word Bank:</span>
            <span className="text-xs text-text-muted">Click chọn từ rồi click vào ô trống</span>
          </div>

          <div className="grid grid-cols-2 gap-4">
            {words.map((w) => {
              const isSelected = selectedWord === w.word;
              const isUsed = Object.values(filledAnswers).includes(w.word);

              return (
                <div
                  key={w.word}
                  onClick={() => handleSelectWord(w.word)}
                  className={`relative flex flex-col items-center p-3 rounded-2xl border-2 transition-all duration-200 cursor-pointer select-none group ${
                    isSelected
                      ? 'border-sky-500 bg-sky-50 shadow-lg -translate-y-1 ring-2 ring-sky-500'
                      : isUsed
                      ? 'border-slate-200 bg-slate-50 opacity-60 hover:opacity-100'
                      : 'border-slate-200 hover:border-sky-400 bg-white hover:shadow-md'
                  }`}
                >
                  {/* Ảnh từ vựng từ CSDL (nếu không có thì không hiện ảnh) */}
                  {w.imageUrl ? (
                    <div className="w-full aspect-square rounded-xl overflow-hidden bg-slate-100 mb-2 border border-slate-100 flex items-center justify-center">
                      <img
                        src={w.imageUrl}
                        alt={w.word}
                        className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-200"
                        onError={(e) => {
                          console.error(`[PersonalizedReading] Lỗi tải ảnh từ CSDL của từ "${w.word}":`, w.imageUrl);
                          (e.target as HTMLElement).style.display = 'none';
                        }}
                      />
                    </div>
                  ) : (
                    <div className="w-full aspect-square rounded-xl bg-slate-50 border border-dashed border-slate-200 mb-2 flex flex-col items-center justify-center text-slate-400 p-2 text-center">
                      <span className="text-2xl mb-1">📖</span>
                      <span className="text-[10px] text-slate-400">Không có ảnh</span>
                    </div>
                  )}

                  {/* Chữ in đậm tiếng Anh chuẩn Cambridge Part 4 */}
                  <span className="font-display font-extrabold text-sm md:text-base text-slate-800 capitalize">
                    {w.word}
                  </span>
                </div>
              );
            })}
          </div>
        </div>

        {/* CỘT PHẢI: Khung Đoạn văn điền từ (Chiếm 7-8 phần) */}
        <div className="lg:col-span-7 flex flex-col gap-4">
          <div className="bg-white rounded-3xl border-2 border-indigo-200/80 p-6 md:p-8 shadow-sm flex flex-col gap-6">
            <div className="flex items-center justify-between gap-2">
              <div className="flex items-center gap-2">
                <SparklesIcon className="w-5 h-5 text-amber-500" />
                <h3 className="font-display font-extrabold text-base md:text-lg text-indigo-950">
                  {data.title || `Chủ đề: ${data.topic}`}
                </h3>
              </div>
              {data.vietnameseTranslation && (
                <button
                  type="button"
                  onClick={() => setShowTranslation((prev) => !prev)}
                  className="px-3 py-1 rounded-xl border border-slate-200 bg-slate-50 hover:bg-slate-100 text-xs font-bold text-slate-600 transition-colors cursor-pointer shrink-0"
                >
                  {showTranslation ? 'Ẩn dịch' : 'Xem dịch'}
                </button>
              )}
            </div>

            {/* Nội dung đoạn văn */}
            <div className="text-base md:text-lg text-slate-800 leading-loose font-medium">
              {renderStoryWithSlots()}
            </div>

            {showTranslation && data.vietnameseTranslation && (
              <p className="text-xs text-slate-500 italic bg-slate-50 rounded-xl px-3.5 py-2.5 border border-slate-100 leading-relaxed">
                <span className="font-semibold not-italic text-slate-600 mr-1">Dịch nghĩa:</span>
                {data.vietnameseTranslation}
              </p>
            )}

            {/* Bảng điều khiển kiểm tra kết quả */}
            <div className="pt-4 border-t border-slate-100 flex items-center justify-between gap-4 flex-wrap">
              {!isSubmitted ? (
                <button
                  disabled={!isAllFilled}
                  onClick={handleCheckAnswers}
                  className={`px-6 py-3 rounded-2xl font-display font-extrabold text-sm uppercase tracking-wider transition-all cursor-pointer shadow-md ${
                    isAllFilled
                      ? 'bg-sky-600 text-white hover:bg-sky-700 active:scale-95'
                      : 'bg-slate-200 text-slate-400 cursor-not-allowed'
                  }`}
                >
                  Kiểm tra đáp án
                </button>
              ) : (
                <div className="flex items-center gap-3 w-full justify-between flex-wrap">
                  <div className="flex items-center gap-2">
                    {isCorrectAll ? (
                      <span className="flex items-center gap-1.5 text-sm font-extrabold text-emerald-700 bg-emerald-50 px-3 py-1.5 rounded-xl border border-emerald-200">
                        <CheckCircleIcon className="w-5 h-5 text-emerald-600" />
                        Chính xác hoàn toàn! Bé làm tốt lắm!
                      </span>
                    ) : (
                      <span className="flex items-center gap-1.5 text-sm font-extrabold text-red-700 bg-red-50 px-3 py-1.5 rounded-xl border border-red-200">
                        <XCircleIcon className="w-5 h-5 text-red-600" />
                        Còn vị trí chưa đúng, bé hãy làm lại đúng hết để qua nhé!
                      </span>
                    )}
                  </div>

                  <div className="flex items-center gap-2">
                    <button
                      onClick={handleRetry}
                      className="flex items-center gap-1.5 px-4 py-2 border-2 border-gray-200 hover:bg-gray-50 text-gray-700 font-extrabold rounded-2xl text-xs transition-colors cursor-pointer"
                    >
                      <ArrowPathIcon className="w-4 h-4 text-gray-500" />
                      Làm lại
                    </button>
                    {isCorrectAll && (
                      <button
                        onClick={onPageComplete}
                        className="flex items-center gap-2 px-5 py-2.5 bg-emerald-600 hover:bg-emerald-700 text-white font-extrabold rounded-2xl text-xs uppercase tracking-wider shadow-md transition-all active:scale-95 cursor-pointer"
                      >
                        <span>{currentPage + 1 < totalPages ? 'Tiếp tục' : 'Hoàn thành'}</span>
                        <ArrowRightIcon className="w-4 h-4" />
                      </button>
                    )}
                  </div>
                </div>
              )}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};
