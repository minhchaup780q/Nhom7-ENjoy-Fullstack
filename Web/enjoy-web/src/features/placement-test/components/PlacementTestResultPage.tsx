import React from 'react';
import {
  TrophyIcon,
  RocketLaunchIcon,
  LightBulbIcon,
  CheckCircleIcon,
  SpeakerWaveIcon,
  BookOpenIcon,
  PencilSquareIcon,
} from '@heroicons/react/24/solid';
import type { PlacementTestData, PlacementTestResult } from '../../learning/types/placementTest';

interface PlacementTestResultPageProps {
  result: PlacementTestResult;
  testData: PlacementTestData | null;
  onStartLearning: () => void;
}

export const PlacementTestResultPage: React.FC<PlacementTestResultPageProps> = ({
  result,
  testData,
  onStartLearning,
}) => {
  const {
    totalCorrect = 0,
    totalQuestions = 0,
    skippedTopics = [],
    round1Result,
    round2Result,
    round3Result,
    vocabResult,
    grammarResult,
    speakingResult,
  } = result;

  const r1 = round1Result || (vocabResult ? { correct: vocabResult.correct, total: vocabResult.total, mistakes: [] } : null);
  const r2 = round2Result || (grammarResult ? { correct: grammarResult.correct, total: grammarResult.total, mistakes: [] } : null);
  const r3 = round3Result || (speakingResult ? { correct: speakingResult.correct, total: speakingResult.total, mistakes: [] } : null);

  const displayTotalCorrect = totalCorrect || (
    (r1?.correct || 0) + (r2?.correct || 0) + (r3?.correct || 0)
  );
  const displayTotalQuestions = totalQuestions || (
    (r1?.total || 0) + (r2?.total || 0) + (r3?.total || 0)
  );

  const skippedTopicDetails = skippedTopics.map((entry) => ({
    topic: entry.replace(/ \(Đã miễn[^)]*\)$/, ''),
    skipsVocabulary: !entry.endsWith('(Đã miễn phần Ngữ pháp)'),
    skipsGrammar: !entry.endsWith('(Đã miễn phần Từ vựng)'),
  }));
  const skippedVocabularyTopics = [...new Set(
    skippedTopicDetails.filter((entry) => entry.skipsVocabulary).map((entry) => entry.topic)
  )];
  const skippedGrammarNames = [...new Set(
    skippedTopicDetails
      .filter((entry) => entry.skipsGrammar)
      .flatMap(({ topic }) => {
        const grammarQuestions = testData?.grammarQuestions || [];
        const matchingTopicQuestions = grammarQuestions
          .filter((question) => question.topic.toLowerCase() === topic.toLowerCase());
        const matchingPartQuestions = matchingTopicQuestions.length > 0
          ? matchingTopicQuestions
          : grammarQuestions.filter((question) => question.partTitle?.trim().toLowerCase() === topic.toLowerCase());
        const grammarNames = matchingPartQuestions.map((question) => question.grammarName);
        // Nếu không tìm được grammarName, không hiển thị fallback tên topic (tránh hiện "Color", "Animals"...)
        return grammarNames;
      })
  )];

  // Tất cả vocab topics trong đề thi
  const allVocabTopics = [...new Set(
    (testData?.listeningQuestions || []).map((q) => q.topic)
  )];
  // Tất cả grammar names trong đề thi
  const allGrammarNames = [...new Set(
    (testData?.grammarQuestions || []).map((q) => q.grammarName).filter(Boolean)
  )];
  // Chủ đề cần học = tất cả - đã miễn
  const needStudyVocabTopics = allVocabTopics.filter(
    (t) => !skippedVocabularyTopics.includes(t)
  );
  const needStudyGrammarNames = allGrammarNames.filter(
    (g) => !skippedGrammarNames.includes(g)
  );

  // Nếu 1 topic xuất hiện ở cả 2 danh sách (do part logic), chỉ hiện ở "cần học"
  const displaySkippedVocabTopics = skippedVocabularyTopics.filter(
    (t) => !needStudyVocabTopics.includes(t)
  );
  const displaySkippedGrammarNames = skippedGrammarNames.filter(
    (g) => !needStudyGrammarNames.includes(g)
  );

  return (
    <div className="pt-result-page">
      {/* ---- HEADER ---- */}
      <div className="pt-result-header">
        <div className="pt-result-trophy-wrap">
          <TrophyIcon className="w-10 h-10 text-amber-500" />
        </div>
        <h1 className="pt-result-title">Kết quả kiểm tra đầu vào</h1>
        <p className="pt-result-subtitle">
          Bé đã hoàn thành bài thi với kết quả{' '}
          <strong>{displayTotalCorrect} / {displayTotalQuestions} câu đúng</strong>!
        </p>
      </div>

      {/* ---- CHÚ THÍCH MÀU SẮC ---- */}
      <div className="pt-color-legend-bar">
        <span className="pt-color-legend-label">Chú thích:</span>
        <span className="pt-color-legend-item pt-color-legend-correct">Đáp án đúng</span>
        <span className="pt-color-legend-item pt-color-legend-wrong">Đáp án sai bé đã chọn</span>
      </div>

      {/* ---- VÒNG 1: NGHE CHỌN ẢNH ---- */}
      {r1 && (
        <div className="pt-result-section">
          <h2 className="pt-result-section-title">
            <span className="flex items-center gap-2">
              <SpeakerWaveIcon className="w-5 h-5 text-sky-600 shrink-0" />
              <span>Vòng 1 · Nghe và chọn hình ảnh</span>
            </span>
            <span className="pt-result-score">{r1.correct}/{r1.total} đúng</span>
          </h2>

          {r1.mistakes.length === 0 ? (
            <p className="pt-result-all-correct flex items-center gap-1.5">
              <CheckCircleIcon className="w-5 h-5 text-emerald-500 shrink-0" />
              <span>Bé đã làm đúng toàn bộ phần nghe chọn ảnh! 🎉</span>
            </p>
          ) : (
            <div className="pt-result-mistakes">
              {r1.mistakes.map((m, i) => {
                const question = testData?.listeningQuestions.find((item) => item.questionId === m.questionId);
                const selectedImageUrl = question?.options.find((option) => option.id === m.selectedOptionId)?.imageUrl;
                const correctImageUrl = question?.options.find((option) => option.id === m.correctOptionId)?.imageUrl;

                return (
                  <div key={i} className="pt-result-mistake-item">
                    <p className="pt-mistake-detail">
                      Từ đúng: <strong>{m.word || 'Không có dữ liệu từ'}</strong>
                    </p>
                    <div className="pt-result-image-choices">
                      <div className="pt-result-image-choice pt-image-choice-wrong">
                        {selectedImageUrl ? (
                          <img src={selectedImageUrl} alt={`Ảnh bé chọn sai cho từ ${m.word || m.topic}`} />
                        ) : (
                          <span className="text-red-500 text-xs">Không tìm thấy ảnh</span>
                        )}
                      </div>
                      <div className="pt-result-image-choice pt-image-choice-correct">
                        {correctImageUrl ? (
                          <img src={correctImageUrl} alt={`Ảnh đúng cho từ ${m.word || m.topic}`} />
                        ) : (
                          <span className="text-red-500 text-xs">Không tìm thấy ảnh</span>
                        )}
                      </div>
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>
      )}

      {/* ---- VÒNG 2: NỐI TỪ VỚI NGHĨA ---- */}
      {r2 && r2.total > 0 && (
        <div className="pt-result-section">
          <h2 className="pt-result-section-title">
            <span className="flex items-center gap-2">
              <BookOpenIcon className="w-5 h-5 text-indigo-600 shrink-0" />
              <span>Vòng 2 · Nối từ với nghĩa</span>
            </span>
            <span className="pt-result-score">{r2.correct}/{r2.total} đúng</span>
          </h2>

          {r2.mistakes.length === 0 ? (
            <p className="pt-result-all-correct flex items-center gap-1.5">
              <CheckCircleIcon className="w-5 h-5 text-emerald-500 shrink-0" />
              <span>Bé đã nối chính xác toàn bộ các từ vựng! 🎉</span>
            </p>
          ) : (
            <div className="pt-r2-mistake-list">
              {r2.mistakes.map((m, i) => {
                const selectedMeaning = testData?.matchingMeanings
                  .find((meaning) => meaning.id === m.selectedMeaning)?.meaning;

                return (
                  <div key={i} className="pt-r2-mistake-card">
                    <p className="pt-mistake-detail">Từ đúng: <strong>{m.word}</strong></p>

                    {/* Nghĩa bé nối sai */}
                    <div className="pt-r2-meaning-row pt-r2-wrong">
                      <span className="pt-r2-meaning-text">
                        {selectedMeaning || '(không chọn)'}
                      </span>
                    </div>

                    {/* Nghĩa đúng */}
                    <div className="pt-r2-meaning-row pt-r2-correct">
                      <span className="pt-r2-meaning-text">{m.correctMeaning}</span>
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>
      )}

      {/* ---- VÒNG 3: SẮP XẾP CÂU / ĐIỀN TỪ ---- */}
      {r3 && (
        <div className="pt-result-section">
          <h2 className="pt-result-section-title">
            <span className="flex items-center gap-2">
              <PencilSquareIcon className="w-5 h-5 text-amber-600 shrink-0" />
              <span>Vòng 3 · Sắp xếp câu</span>
            </span>
            <span className="pt-result-score">{r3.correct}/{r3.total} đúng</span>
          </h2>

          {r3.mistakes.length === 0 ? (
            <p className="pt-result-all-correct flex items-center gap-1.5">
              <CheckCircleIcon className="w-5 h-5 text-emerald-500 shrink-0" />
              <span>Bé đã sắp xếp chính xác toàn bộ các câu! 🎉</span>
            </p>
          ) : (
            <div className="pt-r3-mistake-list">
              {r3.mistakes.map((m, i) => {
                const originalQ = testData?.grammarQuestions.find(q => q.questionId === m.questionId);
                const isFillInBlank = originalQ?.type === 'FILL_IN_BLANK';
                const imageUrl = originalQ?.imageUrl;
                const prompt = originalQ?.prompt;

                // Với fill-in-blank: hiển thị câu đầy đủ bằng cách thay __ bằng từ
                const userFullSentence = isFillInBlank && prompt
                  ? prompt.replace(/_{2,}/g, m.userSentence || '___')
                  : m.userSentence;
                const correctFullSentence = isFillInBlank && prompt
                  ? prompt.replace(/_{2,}/g, m.correctSentence)
                  : m.correctSentence;

                return (
                  <div key={i} className="pt-r3-mistake-card">
                    {/* Ảnh bên trái (nếu có) */}
                    {imageUrl && (
                      <img
                        className="pt-r3-image"
                        src={imageUrl}
                        alt={`Hình minh họa: ${m.topic}`}
                        onError={(e) => { (e.target as HTMLImageElement).style.display = 'none'; }}
                      />
                    )}

                    {/* Nội dung bên phải */}
                    <div className="pt-r3-content">
                      <p className="pt-mistake-detail">Chủ đề: <strong>{m.topic}</strong></p>

                      {/* Câu của bé (sai) */}
                      <div className="pt-r3-sentence-row pt-r3-wrong">
                        <div className="pt-r3-sentence-chips">
                          {(userFullSentence || '(để trống)').split(' ').map((word, wi) => (
                            <span key={wi} className="pt-r3-chip pt-r3-chip-wrong">{word}</span>
                          ))}
                        </div>
                      </div>

                      {/* Câu đúng */}
                      <div className="pt-r3-sentence-row pt-r3-correct">
                        <div className="pt-r3-sentence-chips">
                          {correctFullSentence.split(' ').map((word, wi) => (
                            <span key={wi} className="pt-r3-chip pt-r3-chip-correct">{word}</span>
                          ))}
                        </div>
                      </div>
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>
      )}

      {/* ---- CHỦ ĐỀ ĐƯỢC MIỄN HỌC ---- */}
      {(displaySkippedVocabTopics.length > 0 || displaySkippedGrammarNames.length > 0) ? (
        <div className="pt-result-section">
          <div className="pt-skipped-box">
            <div className="pt-skipped-title flex items-center gap-2">
              <RocketLaunchIcon className="w-5 h-5 text-emerald-600 shrink-0" />
              <span>Chủ đề được miễn học:</span>
            </div>
            <p className="text-sm text-text-muted mb-3">
              Các phần dưới đây đã được mở khóa dựa trên kết quả bài kiểm tra.
            </p>
            <div className="space-y-4">
              {displaySkippedVocabTopics.length > 0 && (
                <div>
                  <h3 className="text-sm font-bold text-text-main mb-2">Từ vựng</h3>
                  <div className="pt-skipped-tags">
                    {displaySkippedVocabTopics.map((topic) => (
                      <span key={topic} className="pt-skipped-tag">{topic}</span>
                    ))}
                  </div>
                </div>
              )}
              {displaySkippedGrammarNames.length > 0 && (
                <div>
                  <h3 className="text-sm font-bold text-text-main mb-2">Ngữ pháp</h3>
                  <div className="pt-skipped-tags">
                    {displaySkippedGrammarNames.map((grammarName) => (
                      <span key={grammarName} className="pt-skipped-tag">{grammarName}</span>
                    ))}
                  </div>
                </div>
              )}
            </div>
          </div>
        </div>
      ) : (
        <div className="pt-result-section">
          <p className="text-sm text-text-muted italic flex items-center gap-2">
            <LightBulbIcon className="w-4 h-4 text-amber-500 shrink-0" />
            <span>Bé chưa hoàn thành tối đa điểm một chủ đề trọn vẹn nào, lộ trình học sẽ giữ đầy đủ tất cả bài học để bé luyện tập từ đầu nhé!</span>
          </p>
        </div>
      )}

      {/* ---- CHỦ ĐỀ CẦN HỌC ---- */}
      {(needStudyVocabTopics.length > 0 || needStudyGrammarNames.length > 0) && (
        <div className="pt-result-section">
          <div className="pt-skipped-box pt-need-study-box">
            <div className="pt-skipped-title flex items-center gap-2">
              <LightBulbIcon className="w-5 h-5 text-amber-500 shrink-0" />
              <span>Chủ đề cần học:</span>
            </div>
            <p className="text-sm text-text-muted mb-3">
              Những phần dưới đây bé sẽ được luyện tập trong lộ trình học.
            </p>
            <div className="space-y-4">
              {needStudyVocabTopics.length > 0 && (
                <div>
                  <h3 className="text-sm font-bold text-text-main mb-2">Từ vựng</h3>
                  <div className="pt-skipped-tags">
                    {needStudyVocabTopics.map((topic) => (
                      <span key={topic} className="pt-need-study-tag">{topic}</span>
                    ))}
                  </div>
                </div>
              )}
              {needStudyGrammarNames.length > 0 && (
                <div>
                  <h3 className="text-sm font-bold text-text-main mb-2">Ngữ pháp</h3>
                  <div className="pt-skipped-tags">
                    {needStudyGrammarNames.map((name) => (
                      <span key={name} className="pt-need-study-tag">{name}</span>
                    ))}
                  </div>
                </div>
              )}
            </div>
          </div>
        </div>
      )}

      {/* ---- CTA ---- */}
      <div className="pt-result-cta">
        <button
          id="btn-start-learning-path"
          className="pt-start-btn"
          onClick={onStartLearning}
        >
          <RocketLaunchIcon className="w-5 h-5 shrink-0" />
          <span>Bắt đầu Lộ Trình Học Của Bé</span>
        </button>
      </div>
    </div>
  );
};
