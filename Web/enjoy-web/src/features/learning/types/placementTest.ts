// ============================================================
// Types cho tính năng Bài Kiểm Tra Đầu Vào (Placement Test)
// Nội dung đề thi được backend trả từ classpath
// ============================================================

// ------ CẤU TRÚC ĐỀ THI TỪ CLASSPATH API ------

export interface Round1Option {
  id: string;
  imageUrl: string;
}

export interface Round1Question {
  questionId: string;
  topic: string;
  audioUrl: string;
  options: Round1Option[];
}

export interface Round2Question {
  questionId: string;
  topic: string;
  word: string;
}

export interface Round2Meaning {
  id: string;
  meaning: string;
}

export interface Round3Question {
  questionId: string;
  topic: string;
  partTitle?: string;
  grammarName: string;
  type: 'FILL_IN_BLANK' | 'RE_ORDER_SENTENCE';
  prompt: string;
  imageUrl?: string;
  options?: string[];
  words?: string[];
}

export interface PlacementTestData {
  testId: string;
  title: string;
  listeningQuestions: Round1Question[];
  matchingQuestions: Round2Question[];
  matchingMeanings: Round2Meaning[];
  grammarQuestions: Round3Question[];
}

// ------ DTO GỬI LÊN KHI NỘP BÀI (SUBMIT) ------

export interface Round1Answer {
  question_id: string;
  topic: string;
  selected_option_id: string;
}

export interface Round2Answer {
  question_id: string;
  topic: string;
  word: string;
  selected_meaning: string;
}

export interface Round3Answer {
  question_id: string;
  topic: string;
  user_sentence: string;
}

export interface PlacementTestSubmitRequest {
  testId?: string;
  round1Answers: Round1Answer[];
  round2Answers: Round2Answer[];
  round3Answers: Round3Answer[];
}

export interface UserExamTarget {
  id?: number;
  userId?: number;
  listeningShields: number;
  readingShields: number;
  listeningMinScore: number;
  readingMinScore: number;
  updatedAt?: string;
}

// ------ KẾT QUẢ TRẢ VỀ SAU KHI NỘP BÀI ------

export interface Round1Mistake {
  questionId: string;
  topic: string;
  word?: string;
  selectedOptionId: string;
  correctOptionId: string;
}

export interface Round1Result {
  correct: number;
  total: number;
  mistakes: Round1Mistake[];
}

export interface Round2Mistake {
  questionId: string;
  topic: string;
  word: string;
  selectedMeaning: string;
  correctMeaning: string;
}

export interface Round2Result {
  correct: number;
  total: number;
  mistakes: Round2Mistake[];
}

export interface Round3Mistake {
  questionId: string;
  topic: string;
  userSentence: string;
  correctSentence: string;
}

export interface Round3Result {
  correct: number;
  total: number;
  mistakes: Round3Mistake[];
}

export interface PlacementTestResult {
  historyId: number;
  totalQuestions: number;
  totalCorrect: number;
  skippedTopics: string[];
  round1Result?: Round1Result;
  round2Result?: Round2Result;
  round3Result?: Round3Result;
  // Fallback tương thích ngược
  vocabResult?: {
    correct: number;
    total: number;
    mistakes: any[];
  };
  grammarResult?: {
    correct: number;
    total: number;
    mistakes: any[];
  };
  speakingResult?: {
    correct: number;
    total: number;
    wrongRate: number;
    overallComment: string;
    mistakes: any[];
  };
}

// ------ TOPIC WITH PROGRESS ------

export type LearningStatus = 'FULL' | 'GRAMMAR_ONLY' | 'VOCAB_ONLY' | 'HIDDEN';

export interface TopicWithProgress {
  id: number;
  title: string;
  description: string;
  thumbnailUrl: string;
  orderIndex: number;
  grammarName: string | null;
  learningStatus: LearningStatus;
  displayTitle: string;
  totalSessions?: number;
  totalActiveSessions?: number;
  completedSessions?: number;
  progressPercent?: number;
}
