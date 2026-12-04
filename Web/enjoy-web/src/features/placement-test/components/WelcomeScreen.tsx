import React from 'react';
import {
  BookOpenIcon,
  SparklesIcon,
  ArrowRightIcon,
  RocketLaunchIcon,
} from '@heroicons/react/24/outline';

interface WelcomeScreenProps {
  onStartFromBasic: () => void;
  onTakePlacementTest: () => void;
}

export const WelcomeScreen: React.FC<WelcomeScreenProps> = ({
  onStartFromBasic,
  onTakePlacementTest,
}) => {
  return (
    <div className="welcome-screen">
      <div className="welcome-content">
        {/* Heading */}
        <h1 className="welcome-title">Chào mừng đến với ENjoy!</h1>

        {/* Choices */}
        <div className="welcome-choices">
          {/* Option 1: Start from basic */}
          <button
            id="btn-start-basic"
            className="welcome-choice-btn welcome-choice-basic"
            onClick={onStartFromBasic}
          >
            <div className="choice-icon flex items-center justify-center">
              <BookOpenIcon className="w-8 h-8 text-sky-600 stroke-[2]" />
            </div>
            <div className="choice-content">
              <h3 className="choice-title">Bắt đầu từ cơ bản</h3>
              <p className="choice-desc">
                Học từng bước từ đầu với lộ trình đầy đủ, phù hợp cho người mới bắt đầu.
              </p>
            </div>
            <div className="choice-arrow flex items-center justify-center">
              <ArrowRightIcon className="w-5 h-5" />
            </div>
          </button>

          {/* Option 2: Placement test */}
          <button
            id="btn-placement-test"
            className="welcome-choice-btn welcome-choice-test"
            onClick={onTakePlacementTest}
          >
            <div className="choice-icon flex items-center justify-center">
              <RocketLaunchIcon className="w-8 h-8 text-amber-500 stroke-[2]" />
            </div>
            <div className="choice-content">
              <h3 className="choice-title">Xác định trình độ hiện tại</h3>
              <p className="choice-desc">
                Làm bài kiểm tra nhanh để chúng tôi tạo lộ trình học tối ưu, bỏ qua phần đã biết.
              </p>
              <p className="choice-note flex items-center gap-1.5">
                <SparklesIcon className="w-4 h-4 text-amber-500 shrink-0" />
                <span>Bài kiểm tra gồm 3 vòng ngắn (từ vựng, ngữ pháp, phát âm) — khoảng 5–10 phút</span>
              </p>
            </div>
            <div className="choice-arrow flex items-center justify-center">
              <ArrowRightIcon className="w-5 h-5" />
            </div>
          </button>
        </div>
      </div>
    </div>
  );
};
