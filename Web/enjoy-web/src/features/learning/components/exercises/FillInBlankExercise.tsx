import React, { useState, useEffect } from 'react';
import type { SessionPayload, FillInBlankItem, Vocabulary } from '../../types';
import type { MistakeCreatePayload } from '../../services/mistakeApi';
import { Button3D } from '../../../../components/ui/Button3D';
import { SpeakerWaveIcon } from '@heroicons/react/24/solid';
import { ExerciseFooter } from '../ui/ExerciseFooter';
import type { FooterStatus } from '../ui/ExerciseFooter';

interface Props {
  payload: SessionPayload;
  vocabularies?: Vocabulary[];
  onComplete: () => void;
  onMistake?: (data: MistakeCreatePayload) => void;
  onProgress?: (current: number, total: number) => void;
}

function fallbackToSpeechSynthesis(text: string) {
  if (!window.speechSynthesis) return;
  window.speechSynthesis.cancel();
  const utterance = new SpeechSynthesisUtterance(text);
  utterance.lang = 'en-US';
  utterance.rate = 0.9;
  window.speechSynthesis.speak(utterance);
}

function playAudio(url: string, fallbackText?: string): void {
  if (!url && fallbackText) {
    fallbackToSpeechSynthesis(fallbackText);
    return;
  }
  const safeUrl = url.replace(/ /g, '%20');
  const audio = new Audio(safeUrl);
  audio.play().catch(e => {
    console.warn('Primary audio failed, falling back to Web Speech API...', e);
    if (fallbackText) {
      fallbackToSpeechSynthesis(fallbackText);
    }
  });
}

function shuffleOptions(options: string[], seed: string): string[] {
  const shuffled = [...new Set(options)];
  let randomSeed = 0;
  for (let index = 0; index < seed.length; index += 1) {
    randomSeed = (randomSeed * 31 + seed.charCodeAt(index)) >>> 0;
  }
  for (let index = shuffled.length - 1; index > 0; index -= 1) {
    randomSeed = (Math.imul(randomSeed, 1664525) + 1013904223) >>> 0;
    const swapIndex = randomSeed % (index + 1);
    [shuffled[index], shuffled[swapIndex]] = [shuffled[swapIndex], shuffled[index]];
  }
  return shuffled;
}

export const FillInBlankExercise: React.FC<Props> = ({
  payload,
  vocabularies,
  onComplete,
  onMistake,
  onProgress
}) => {
  const items: FillInBlankItem[] = (payload.items || []) as FillInBlankItem[];
  const [currentIndex, setCurrentIndex] = useState(0);
  const [interaction, setInteraction] = useState<{
    itemKey: string;
    selectedAnswers: (string | null)[];
    status: FooterStatus;
  }>({ itemKey: '', selectedAnswers: [], status: 'idle' });
  
  const currentItem = items[currentIndex];
  const answers = currentItem
    ? Array.isArray(currentItem.answer) ? currentItem.answer : [currentItem.answer]
    : [];
  const currentItemKey = currentItem ? JSON.stringify([currentIndex, currentItem]) ?? '' : '';
  const isCurrentItemInteraction = interaction.itemKey === currentItemKey;
  const selectedAnswers = isCurrentItemInteraction
    ? interaction.selectedAnswers
    : Array(answers.length).fill(null);
  const footerStatus = isCurrentItemInteraction ? interaction.status : 'idle';
  const optionsByBlank = currentItem
    ? answers.map((answer, blankIndex) =>
        shuffleOptions(
          [answer, ...(currentItem.distractors || [])],
          `${currentItem.order}:${blankIndex}:${currentItem.sentence}`
        )
      )
    : [];

  useEffect(() => {
    let timeoutId: ReturnType<typeof setTimeout>;

    if (currentItem) {
      // Play audio automatically
      if (currentItem.audio_url) {
        timeoutId = setTimeout(() => playAudio(currentItem.audio_url, currentItem.sentence), 300);
      }
    }

    return () => {
      if (timeoutId) clearTimeout(timeoutId);
    };
  }, [currentIndex, currentItem]);

  useEffect(() => {
    if (onProgress && currentItem) {
      onProgress(currentIndex, items.length);
    }
  }, [currentIndex, items.length, onProgress, currentItem]);

  if (!currentItem) return null;

  const handleSelectOption = (blankIndex: number, option: string) => {
    if (footerStatus === 'correct' || footerStatus === 'incorrect') return;
    const updatedAnswers = [...selectedAnswers];
    updatedAnswers[blankIndex] = updatedAnswers[blankIndex] === option ? null : option;
    setInteraction({
      itemKey: currentItemKey,
      selectedAnswers: updatedAnswers,
      status: updatedAnswers.every(answer => answer !== null) ? 'selected' : 'idle',
    });
  };

  const handleCheck = () => {
    if (selectedAnswers.length !== answers.length || selectedAnswers.some(answer => answer === null)) return;
    
    const isCorrect = selectedAnswers.every((answer, index) => answer === answers[index]);
    if (isCorrect) {
      setInteraction({ ...interaction, status: 'correct' });
      // Có thể thêm âm thanh ting ở đây
    } else {
      setInteraction({ ...interaction, status: 'incorrect' });
      if (onMistake) {
        const submittedAnswer = selectedAnswers.join(', ');
        const vocabId = vocabularies?.[currentIndex]?.id
          || vocabularies?.find(v => v.word.toLowerCase() === answers[0]?.toLowerCase())?.id
          || vocabularies?.[0]?.id
          || 1;

        onMistake({
          questionId: vocabId,
          roundType: 7,
          wrongAnswerSubmitted: submittedAnswer,
          phonemeErrorType: JSON.stringify({
            sentence: currentItem.sentence,
            answer: currentItem.answer,
            distractors: currentItem.distractors,
            imageUrl: currentItem.image_url,
            audioUrl: currentItem.audio_url,
          }),
        });
      }
    }
  };

  const handleRetry = () => {
    setInteraction({
      itemKey: currentItemKey,
      selectedAnswers: Array(answers.length).fill(null),
      status: 'idle',
    });
  };

  const handleNext = () => {
    if (currentIndex < items.length - 1) {
      setCurrentIndex(prev => prev + 1);
    } else {
      if (onProgress) onProgress(items.length, items.length);
      onComplete();
    }
  };

  // split sentence by [...]
  const parts = currentItem.sentence.split(/\[(.*?)\]/);
  
  const renderSentence = () => {
    return (
      <div className="text-2xl md:text-3xl font-bold font-display text-text-main flex flex-wrap justify-center items-center gap-x-2 gap-y-4 leading-relaxed drop-shadow-sm">
        {parts.map((part, index) => {
          if (index % 2 === 1) {
            const blankIndex = (index - 1) / 2;
            const isFilled = footerStatus === 'correct';
            return (
              <span key={index} className={`inline-block border-b-4 pb-1 px-4 text-center min-w-[80px] transition-all duration-300 ${isFilled ? 'text-success border-success scale-110' : 'border-[#e5e5e5] text-transparent'}`}>
                {isFilled ? answers[blankIndex] : '_____'}
              </span>
            );
          }
          return <span key={index} className="text-text-main">{part}</span>;
        })}
      </div>
    );
  };

  return (
    <div className="flex flex-col h-full w-full justify-start items-center relative animate-fade-in pb-24">
      <div className="w-full max-w-4xl flex-grow flex flex-col items-center justify-start gap-4 md:gap-6 pt-2 px-4">
        
        <h2 className="text-xl md:text-2xl font-bold text-text-main text-center tracking-wide">
          Listen and choose the right word.
        </h2>

        {currentItem.image_url && (
          <div className="flex justify-center items-center">
            <img 
              src={currentItem.image_url} 
              alt="Fill in blank" 
              className="max-h-[28vh] md:max-h-[32vh] max-w-[90vw] md:max-w-xl w-auto h-auto object-contain rounded-2xl md:rounded-3xl shadow-xl border-4 border-white bg-white select-none" 
            />
          </div>
        )}

        {/* Câu hỏi có chỗ trống (hiển thị kèm loa) */}
        <div className="flex items-center justify-center gap-4 mt-2">
          <button 
            onClick={() => { if (currentItem.audio_url) playAudio(currentItem.audio_url, currentItem.sentence); }}
            className="text-primary hover:scale-110 active:scale-95 transition-transform"
          >
            <SpeakerWaveIcon className="w-8 h-8 drop-shadow-md" />
          </button>
          {renderSentence()}
        </div>

        {answers.length === 1 ? (
          <div className="w-full flex flex-row flex-wrap justify-center gap-4 mt-4">
            {optionsByBlank[0]?.map((opt, idx) => {
              let variant: 'gray' | 'green' | 'red' | 'blue' = 'gray';
              let btnClass = '!text-text-main hover:!border-primary/50';

              if (selectedAnswers[0] === opt) {
                if (footerStatus === 'correct') {
                  variant = 'green';
                  btnClass = '!text-white';
                } else if (footerStatus === 'incorrect') {
                  variant = 'red';
                  btnClass = '!text-white animate-[shake_0.4s_ease-in-out]';
                } else {
                  // Đã chọn tạm thời nhưng chưa kiểm tra -> Nền xám đậm, chữ trắng
                  variant = 'gray';
                  btnClass = '!bg-gray-700 hover:!bg-gray-800 !text-white !border-gray-700 !shadow-[0_4px_0_#1f2937] active:!shadow-none scale-105';
                }
              }

              return (
                <Button3D
                  key={idx}
                  variant={variant}
                  size="md"
                  className={`text-base md:text-lg font-bold font-display tracking-wide px-6 md:px-10 transition-all ${btnClass}`}
                  onClick={() => handleSelectOption(0, opt)}
                  disabled={footerStatus === 'correct' || footerStatus === 'incorrect'}
                >
                  {opt}
                </Button3D>
              );
            })}
          </div>
        ) : (
          <div className="w-full flex flex-col gap-4 mt-4">
            {optionsByBlank.map((blankOptions, blankIndex) => (
              <div key={blankIndex} className="flex flex-wrap items-center justify-center gap-3">
                <span className="font-bold text-text-main">Chỗ trống {blankIndex + 1}:</span>
                {blankOptions.map((option, optionIndex) => {
                  const isSelected = selectedAnswers[blankIndex] === option;
                  const variant = isSelected && footerStatus === 'correct'
                    ? 'green'
                    : isSelected && footerStatus === 'incorrect'
                      ? 'red'
                      : 'gray';
                  const btnClass = isSelected && (footerStatus === 'correct' || footerStatus === 'incorrect')
                    ? '!text-white'
                    : isSelected
                      ? '!bg-gray-700 hover:!bg-gray-800 !text-white !border-gray-700 !shadow-[0_4px_0_#1f2937] active:!shadow-none scale-105'
                      : '!text-text-main hover:!border-primary/50';

                  return (
                    <Button3D
                      key={optionIndex}
                      variant={variant}
                      size="md"
                      className={`text-base md:text-lg font-bold font-display tracking-wide px-6 md:px-10 transition-all ${btnClass}`}
                      onClick={() => handleSelectOption(blankIndex, option)}
                      disabled={footerStatus === 'correct' || footerStatus === 'incorrect'}
                    >
                      {option}
                    </Button3D>
                  );
                })}
              </div>
            ))}
          </div>
        )}
      </div>

      {/* Footer kiểm tra đáp án */}
      <div className="fixed bottom-0 left-0 w-full z-10 shadow-[0_-4px_10px_rgba(0,0,0,0.1)]">
        <ExerciseFooter
          status={footerStatus}
          onCheck={handleCheck}
          onNext={handleNext}
          onRetry={footerStatus === 'incorrect' ? handleRetry : undefined}
          hideNextButton={footerStatus === 'incorrect'}
          disabled={selectedAnswers.some(answer => answer === null)}
          correctAnswer={answers.join(', ')}
          nextLabel={currentIndex === items.length - 1 ? 'Hoàn thành' : 'Tiếp tục'}
        />
      </div>
    </div>
  );
};
