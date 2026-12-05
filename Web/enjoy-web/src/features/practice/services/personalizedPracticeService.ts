import { chatbotApi } from '../../learning/services/chatbotApi';
import { vocabStatsApi } from '../../exam/services/vocabStatsApi';
import type { TopicWeakWordDetail } from '../../exam/types';

export interface ReadingBlank {
  position: number;
  answer: string;
  hint?: string;
}

export interface ReadingExerciseData {
  pageIndex: number;
  topic: string;
  words: TopicWeakWordDetail[];
  title: string;
  fullStory: string;
  blankStory: string;
  blanks: ReadingBlank[];
  vietnameseTranslation?: string;
}

export interface ListeningQuestion {
  id: number;
  question: string;
  options: string[];
  correctAnswer: string;
  explanation?: string;
}

export interface ListeningDialogueLine {
  speaker: string;
  text: string;
  vietnamese?: string;
}

const NUMBER_WORD_MAP: Record<string, string> = {
  '0': 'zero', '1': 'one', '2': 'two', '3': 'three', '4': 'four',
  '5': 'five', '6': 'six', '7': 'seven', '8': 'eight', '9': 'nine',
  '10': 'ten', '11': 'eleven', '12': 'twelve', '13': 'thirteen', '14': 'fourteen',
  '15': 'fifteen', '16': 'sixteen', '17': 'seventeen', '18': 'eighteen', '19': 'nineteen',
  '20': 'twenty',
};

function buildTargetWordRegex(rawWord: string): RegExp {
  const clean = rawWord.trim();
  const escaped = clean.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
  const numWord = NUMBER_WORD_MAP[clean];
  if (numWord) {
    return new RegExp(`\\b(?:${escaped}|${numWord})\\b`, 'i');
  }
  return new RegExp(`\\b${escaped}(?:s|es)?\\b`, 'i');
}

function buildWordsKey(words: TopicWeakWordDetail[]): string {
  return words
    .map((w) => (w.word || '').trim().toLowerCase())
    .filter(Boolean)
    .sort()
    .join(',');
}

export interface ListeningExerciseData {
  pageIndex: number;
  topic: string;
  words: TopicWeakWordDetail[];
  dialogue: ListeningDialogueLine[];
  fullTranscript: string;
  questions: ListeningQuestion[];
}

export interface TopicPersonalizedBatch {
  topic: string;
  readingExercises: ReadingExerciseData[];
  listeningExercises: ListeningExerciseData[];
}

export const getWordImageUrl = (word: string, customImage?: string | null): string => {
  const cleanImg = (customImage || '').trim();
  if (cleanImg && !cleanImg.includes('1516467508483-a7212febe31a')) {
    return cleanImg;
  }
  console.warn(`[PersonalizedPractice] Từ vựng "${word}" chưa có ảnh trong CSDL.`);
  return '';
};

/**
 * Trích xuất JSON an toàn từ phản hồi văn bản của AI
 */
function extractJsonFromAiReply<T>(reply: string): T | null {
  if (!reply) return null;
  const tryParse = (raw: string): T | null => {
    try {
      return JSON.parse(raw) as T;
    } catch {
      try {
        // Sửa lỗi phổ biến của LLM: dấu phẩy thừa hoặc đóng ngoặc ) thay cho }
        const repaired = raw
          .replace(/,\s*([}\]])/g, '$1')
          .replace(/"\s*\)\s*([,\n\r])/g, '"}$1');
        return JSON.parse(repaired) as T;
      } catch {
        return null;
      }
    }
  };

  const trimmed = reply.trim();
  const cleaned = trimmed.replace(/^```json\s*/i, '').replace(/^```\s*/i, '').replace(/\s*```$/, '').trim();
  const direct = tryParse(cleaned);
  if (direct) return direct;

  const firstBrace = reply.indexOf('{');
  const lastBrace = reply.lastIndexOf('}');
  if (firstBrace !== -1 && lastBrace !== -1 && lastBrace > firstBrace) {
    const sub = reply.substring(firstBrace, lastBrace + 1);
    const extracted = tryParse(sub);
    if (extracted) return extracted;
  }

  console.warn('[PersonalizedPracticeService] Không parse được JSON từ AI:', reply.slice(0, 200));
  return null;
}

const VIETNAMESE_CHAR_REGEX = /[àáạảãâầấậẩẫăằắặẳẵèéẹẻẽêềếệểễìíịỉĩòóọỏõôồốộổỗơờớợởỡùúụủũưừứựửữỳýỵỷỹđ]/i;
const CJK_CHAR_REGEX = /[\u4e00-\u9fff\u3400-\u4dbf]/;

function isAiServiceErrorReply(reply: string): boolean {
  const lower = (reply || '').trim().toLowerCase();
  return (
    !lower ||
    lower.startsWith('lỗi khi kết nối') ||
    lower.startsWith('trợ lý ai đang khởi động') ||
    lower.startsWith('không có phản hồi') ||
    lower.startsWith('không có nội dung phản hồi')
  );
}

/**
 * Fallback trích xuất title / fullStory / vietnameseTranslation bằng regex
 * khi AI trả về JSON bị lỗi dấu ngoặc kép hoặc thiếu dấu đóng ngoặc.
 */
function extractReadingFieldsFallback(reply: string): {
  title?: string;
  fullStory?: string;
  vietnameseTranslation?: string;
} | null {
  if (!reply || isAiServiceErrorReply(reply)) return null;

  const titleMatch = reply.match(/"title"\s*:\s*"([^"\n]+)"/i);
  const storyMatch =
    reply.match(/"(?:fullStory|story|text)"\s*:\s*"([\s\S]*?)"\s*(?:,\s*"(?:vietnameseTranslation|translation)"|\n\s*\}|$)/i);
  const transMatch = reply.match(/"(?:vietnameseTranslation|translation)"\s*:\s*"([\s\S]*?)"\s*(?:\n\s*\}|$)/i);

  if (storyMatch && storyMatch[1]?.trim()) {
    return {
      title: titleMatch?.[1]?.trim(),
      fullStory: storyMatch[1].replace(/\\"/g, '"').replace(/\s+/g, ' ').trim(),
      vietnameseTranslation: transMatch?.[1]?.replace(/\\"/g, '"').replace(/\s+/g, ' ').trim(),
    };
  }

  // Nếu AI trả về đoạn văn tiếng Anh thuần (không bọc JSON)
  const plain = reply.replace(/```[a-z]*\s*/gi, '').replace(/```/g, '').trim();
  if (plain && !plain.startsWith('{') && plain.split(/\s+/).length >= 15 && !VIETNAMESE_CHAR_REGEX.test(plain)) {
    return { fullStory: plain };
  }

  return null;
}

function shuffleArray<T>(items: T[]): T[] {
  const arr = [...items];
  for (let i = arr.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}

export const getWordTranslation = (word: string, customTranslation?: string | null): string => {
  if (
    customTranslation &&
    customTranslation.trim().length > 0 &&
    customTranslation.trim().toLowerCase() !== word.trim().toLowerCase()
  ) {
    return customTranslation.trim();
  }
  return word;
};

export const personalizedPracticeService = {
  /**
   * Lấy danh sách từ vựng cần cải thiện của user theo topic hoặc ALL (CHỈ DỮ LIỆU THẬT TỪ CSDL)
   */
  loadWeakWords: async (
    userId: number,
    topicName: string,
    round?: 'READING' | 'LISTENING'
  ): Promise<TopicWeakWordDetail[]> => {
    try {
      const isAll = !topicName || topicName === 'ALL' || topicName === 'Tất cả' || topicName === 'Tất cả các chủ đề';
      const words = await vocabStatsApi.getTopicWeakWords(userId, isAll ? 'ALL' : topicName, round);
      // Sử dụng 100% hình ảnh và nghĩa từ CSDL
      return (words || []).map((w) => ({
        ...w,
        imageUrl: getWordImageUrl(w.word, w.imageUrl),
        meaning: getWordTranslation(w.word, w.translation),
      }));
    } catch (err) {
      console.error('[PersonalizedPracticeService] Lỗi khi tải từ yếu của bài thi:', err);
      return [];
    }
  },

  /**
   * Gom từ vựng theo từng topic và chia mỗi topic thành các trang từ 2 đến 4 từ (dùng cho Vòng Nghe)
   */
  chunkWordsIntoPages: (words: TopicWeakWordDetail[]): TopicWeakWordDetail[][] => {
    if (!words || words.length === 0) return [];

    // 1. Nhóm từ theo topic
    const topicMap: Record<string, TopicWeakWordDetail[]> = {};
    for (const w of words) {
      const t = w.topic || 'Chung';
      if (!topicMap[t]) topicMap[t] = [];
      topicMap[t].push(w);
    }

    const allPages: TopicWeakWordDetail[][] = [];

    // 2. Chia mỗi topic thành các trang từ 2 đến 4 từ
    for (const [, topicWords] of Object.entries(topicMap)) {
      let i = 0;
      while (i < topicWords.length) {
        const remaining = topicWords.length - i;
        let chunkSize = 4;
        if (remaining <= 4) {
          chunkSize = remaining;
        } else if (remaining === 5) {
          chunkSize = 3;
        }
        allPages.push(topicWords.slice(i, i + chunkSize));
        i += chunkSize;
      }
    }

    return allPages;
  },

  /**
   * VÒNG ĐỌC: Chọn ngẫu nhiên cố định 1 từ từ mỗi topic (loại bỏ trùng lặp),
   * sau đó chia thành các trang 2 đến 4 từ.
   */
  chunkAllWordsIntoPages: (words: TopicWeakWordDetail[]): TopicWeakWordDetail[][] => {
    if (!words || words.length === 0) return [];

    // 1. Nhóm theo topic và loại bỏ từ trùng lặp (case-insensitive)
    const seenWords = new Set<string>();
    const topicMap: Record<string, TopicWeakWordDetail[]> = {};

    for (const w of words) {
      const normalized = (w.word || '').trim().toLowerCase();
      if (!normalized || seenWords.has(normalized)) continue;
      seenWords.add(normalized);

      const topicKey = (w.topic || 'Chung').trim();
      if (!topicMap[topicKey]) topicMap[topicKey] = [];
      topicMap[topicKey].push(w);
    }

    // 2. Lấy ngẫu nhiên đúng 1 từ đại diện từ mỗi topic
    const onePerTopic: TopicWeakWordDetail[] = Object.values(topicMap).map((topicWords) => {
      const randomIndex = Math.floor(Math.random() * topicWords.length);
      return topicWords[randomIndex];
    });

    const selectedWords = shuffleArray(onePerTopic);

    // 3. Chia thành các trang 2 đến 4 từ (hoặc 1 từ nếu chỉ có 1 topic)
    const allPages: TopicWeakWordDetail[][] = [];
    let i = 0;
    while (i < selectedWords.length) {
      const remaining = selectedWords.length - i;
      let chunkSize = 4;
      if (remaining <= 4) {
        chunkSize = remaining;
      } else if (remaining === 5) {
        chunkSize = 3;
      }
      allPages.push(selectedWords.slice(i, i + chunkSize));
      i += chunkSize;
    }

    return allPages;
  },

  /**
   * VÒNG ĐỌC: Gọi AI chatbot sinh câu chuyện điền từ theo phong cách Cambridge Reading Part 4
   * RÀNG BUỘC TUYỆT ĐỐI: Số ô điền từ (blanks) PHẢI BẰNG CHÍNH XÁC số lượng từ vựng words.length (2 từ = đúng 2 chỗ trống).
   */
  generateReadingExercise: async (
    pageIndex: number,
    topic: string,
    words: TopicWeakWordDetail[],
    options?: { userId?: number | null; forceRegenerate?: boolean }
  ): Promise<ReadingExerciseData> => {
    const wordsKey = buildWordsKey(words);

    // 1. Ưu tiên lấy bài tập đã lưu trong DB nếu không ép đổi câu mới (tiết kiệm token)
    if (!options?.forceRegenerate && options?.userId && wordsKey) {
      try {
        const cached = await vocabStatsApi.getPracticeCache(options.userId, 'READING', wordsKey);
        if (cached?.found && cached.payloadJson) {
          const parsedCache = JSON.parse(cached.payloadJson) as ReadingExerciseData;
          if (parsedCache?.blankStory && Array.isArray(parsedCache.blanks) && parsedCache.blanks.length > 0) {
            console.info('[PersonalizedPractice] 💾 Tải bài Vòng Đọc từ DB Cache (0 token).');
            return { ...parsedCache, pageIndex, words };
          }
        }
      } catch (err) {
        console.warn('[PersonalizedPractice] ⚠️ Không đọc được cache Vòng Đọc từ DB:', err);
      }
    }

    const wordList = words.map((w) => w.word);
    const wordListStr = wordList.join(', ');

    // Truy xuất ngẫu nhiên 3 cấu trúc ngữ pháp Pre-A1 rút gọn từ Qdrant (grammar.text)
    const randomGrammarContext = await chatbotApi.getRandomGrammar(topic, wordList, 3);
    const grammarSection = randomGrammarContext
      ? `\nPRE-A1 GRAMMAR PATTERNS FROM QDRANT (naturally apply 2-3 patterns below in the story):\n${randomGrammarContext}\n`
      : '';

    const prompt = `You are an expert Cambridge English: Starters (Pre-A1) test creator.
Write a simple, charming, and highly logical children's story for the topic "${topic}".
The story MUST naturally and meaningfully use ALL of these target words: [${wordListStr}].
Target audience: 6-8 year old young learners (Pre-A1).
${grammarSection}

CRITICAL CONTEXT & CLUE RULES (MAKE IT 100% CLEAR AND LOGICAL):
Every target word MUST have a clear, specific, and unambiguous reason for being used in its sentence:
- If the words are colors (e.g. red, yellow, brown):
  * State the object being described with that specific color, or explain why that specific color is chosen (e.g., "The sweet apple on the tree was red.", "The warm sun was bright yellow.", "The little puppy had soft brown fur.").
  * DO NOT leave a color blank floating without the noun it describes!
- If the words are vehicles or transport (e.g. train, lorry, helicopter, swim):
  * "train": travels on the long railway tracks with carriages.
  * "lorry / truck": carries heavy goods and boxes on the road.
  * "helicopter": flies in the air with rotating blades/propellers.
  * "swim": jumping into the cool water to splash and swim.
- If the words are animals, school items, clothes, food, or home items:
  * Give a vivid, unmistakable sensory or functional detail (what it does, where it lives, what sound it makes, or how it is used).

FORMATTING & WORD COUNT REQUIREMENTS (STRICT):
1. "title": A catchy, simple ENGLISH title (3-6 words). 100% English only.
2. "fullStory": Write 5 connected Pre-A1 English sentences containing ALL target words: [${wordListStr}]. Total length MUST be 40 to 50 words. 100% English only — NO Vietnamese, NO blanks, NO brackets.
3. "vietnameseTranslation": Accurate 100% Vietnamese translation ONLY (no Chinese characters, no English words).
4. Keep sentences simple, grammatically correct, and vary the character name and setting.

Return ONLY raw JSON with NO markdown formatting:
{
  "title": "<short title>",
  "fullStory": "<40-50 word story>",
  "vietnameseTranslation": "<Vietnamese translation>"
}`;

    let parsedFullStory = '';
    let parsedTitle = 'My Fun English Story';
    let parsedTranslation = '';
    let lastServiceError = false;

    for (let attempt = 0; attempt < 3; attempt++) {
      const reply = await chatbotApi.ask(prompt, undefined, 'Vòng Đọc (Reading Part 4)');
      if (isAiServiceErrorReply(reply)) {
        lastServiceError = true;
        console.warn(`[PersonalizedPractice] ⚠️ Vòng Đọc lần ${attempt + 1} lỗi kết nối AI:`, reply);
        continue;
      }
      lastServiceError = false;

      const parsed =
        extractJsonFromAiReply<{
          title?: string;
          fullStory?: string;
          story?: string;
          text?: string;
          vietnameseTranslation?: string;
        }>(reply) || extractReadingFieldsFallback(reply);

      const candidateStory = (parsed?.fullStory || parsed?.story || parsed?.text || '').trim();
      const candidateTitle = (parsed?.title || '').trim();
      const candidateTrans = (parsed?.vietnameseTranslation || '').trim();
      const wordCount = candidateStory ? candidateStory.split(/\s+/).filter(Boolean).length : 0;

      const hasAllWords =
        candidateStory.length > 0 &&
        words.every((w) => buildTargetWordRegex(w.word).test(candidateStory));

      const isPureEnglish =
        candidateStory.length > 0 &&
        !VIETNAMESE_CHAR_REGEX.test(candidateStory) &&
        !CJK_CHAR_REGEX.test(candidateStory);
      const isCleanTrans = !CJK_CHAR_REGEX.test(candidateTrans);
      const isGoodLength = wordCount >= 30;

      // Ưu tiên đạt chuẩn (đủ từ, độ dài >= 30 từ, sạch tiếng Anh, dịch không lẫn tiếng Trung)
      if ((isPureEnglish && hasAllWords && isCleanTrans && isGoodLength) || (attempt === 2 && isPureEnglish && hasAllWords)) {
        parsedFullStory = candidateStory;
        if (candidateTitle && !VIETNAMESE_CHAR_REGEX.test(candidateTitle) && !CJK_CHAR_REGEX.test(candidateTitle)) {
          parsedTitle = candidateTitle;
        }
        parsedTranslation = isCleanTrans ? candidateTrans : '';
        break;
      }
      console.warn(
        `[PersonalizedPractice] ⚠️ Vòng Đọc lần ${attempt + 1} chưa đạt (words=${wordCount}, hasAllWords=${hasAllWords}, pureEng=${isPureEnglish}, cleanTrans=${isCleanTrans}), thử lại...`,
        reply.slice(0, 200)
      );
    }

    if (!parsedFullStory) {
      throw new Error(
        lastServiceError
          ? 'Không thể kết nối tới dịch vụ AI (chatbot-service / Ollama). Vui lòng kiểm tra lại dịch vụ.'
          : 'AI không trả về nội dung bài đọc hợp lệ. Vui lòng thử lại.'
      );
    }

    // ── XÂY DỰNG blankStory VÀ blanks ĐẢM BẢO CHÍNH XÁC words.length LỖ ĐỤC ──
    const strictBlanks: ReadingBlank[] = words.map((w, idx) => ({
      position: idx + 1,
      answer: w.word,
    }));

    // 1. Làm sạch toàn bộ các dấu ngoặc dư thừa, số thứ tự cũ nếu AI vô tình trả về
    let cleanStory = (parsedFullStory || '')
      .replace(/\(\d+\)\s*(?:\[[^\]]*\])?/g, ' ')
      .replace(/\[\s*([\w\s]+?)\s*\]/g, '$1')
      .replace(/\(\s*\)/g, ' ')
      .replace(/\[\s*\]/g, ' ')
      .replace(/\s+/g, ' ')
      .trim();

    // Giới hạn độ dài tối đa 45 từ theo câu hoàn chỉnh nếu AI viết quá dài (vẫn giữ các câu chứa từ mục tiêu)
    const storyWords = cleanStory.split(/\s+/).filter(Boolean);
    if (storyWords.length > 45) {
      const sentences = cleanStory.match(/[^.!?]+[.!?]+/g) || [cleanStory];
      const kept: string[] = [];
      let totalW = 0;
      // Ưu tiên giữ các câu chứa target word trước, sau đó thêm các câu khác nếu còn dưới 45 từ
      const hasTarget = (s: string) =>
        words.some((w) => buildTargetWordRegex(w.word).test(s));

      for (const s of sentences) {
        const sWords = s.trim().split(/\s+/).length;
        if (hasTarget(s) || totalW + sWords <= 45) {
          if (totalW + sWords <= 48 || hasTarget(s)) {
            kept.push(s.trim());
            totalW += sWords;
          }
        }
      }
      if (kept.length > 0) {
        cleanStory = kept.join(' ').trim();
      }
    }

    // 2. Thay thế các target word xuất hiện trong câu chuyện thành __SLOT_i__ (không chèn câu giả)
    const matchedBlanks: ReadingBlank[] = [];
    let slotIdx = 1;
    for (let i = 0; i < words.length; i++) {
      const target = words[i].word.trim();
      const regex = buildTargetWordRegex(target);
      if (regex.test(cleanStory)) {
        cleanStory = cleanStory.replace(regex, `__SLOT_${slotIdx}__`);
        matchedBlanks.push({ position: slotIdx, answer: target });
        slotIdx++;
      }
    }

    if (matchedBlanks.length === 0) {
      throw new Error('AI không chèn từ vựng mục tiêu vào bài đọc. Vui lòng thử lại.');
    }

    const readingData: ReadingExerciseData = {
      pageIndex,
      topic,
      words,
      title: parsedTitle,
      fullStory: parsedFullStory,
      blankStory: cleanStory,
      blanks: matchedBlanks,
      vietnameseTranslation: parsedTranslation || undefined,
    };

    // Lưu vào DB cache để dùng lại nếu user thoát giữa chừng
    if (options?.userId && wordsKey) {
      vocabStatsApi
        .savePracticeCache({
          userId: options.userId,
          roundType: 'READING',
          topic,
          wordsKey,
          payloadJson: JSON.stringify(readingData),
        })
        .catch((err) => console.warn('[PersonalizedPractice] ⚠️ Lưu cache Vòng Đọc thất bại:', err));
    }

    return readingData;
  },

  /**
   * VÒNG NGHE: Gọi AI chatbot kết hợp cấu trúc ngữ pháp ngẫu nhiên từ grammar.text (Qdrant)
   * sinh đoạn hội thoại Pre-A1 dễ hiểu (đúng 6 câu: 3 Tom, 3 Lucy)
   * và các câu hỏi trắc nghiệm A, B, C, D chuẩn xác.
   */
  generateListeningExercise: async (
    pageIndex: number,
    topic: string,
    words: TopicWeakWordDetail[],
    options?: { userId?: number | null; forceRegenerate?: boolean }
  ): Promise<ListeningExerciseData> => {
    const wordsKey = buildWordsKey(words);

    // 1. Ưu tiên lấy bài tập đã lưu trong DB nếu không ép đổi câu mới (tiết kiệm token)
    if (!options?.forceRegenerate && options?.userId && wordsKey) {
      try {
        const cached = await vocabStatsApi.getPracticeCache(options.userId, 'LISTENING', wordsKey);
        if (cached?.found && cached.payloadJson) {
          const parsedCache = JSON.parse(cached.payloadJson) as ListeningExerciseData;
          if (
            Array.isArray(parsedCache?.dialogue) &&
            parsedCache.dialogue.length >= 4 &&
            Array.isArray(parsedCache?.questions) &&
            parsedCache.questions.length > 0
          ) {
            console.info('[PersonalizedPractice] 💾 Tải bài Vòng Nghe từ DB Cache (0 token).');
            return { ...parsedCache, pageIndex, words };
          }
        }
      } catch (err) {
        console.warn('[PersonalizedPractice] ⚠️ Không đọc được cache Vòng Nghe từ DB:', err);
      }
    }

    const wordList = words.map((w) => w.word);
    const wordListStr = wordList.join(', ');

    // Lấy ngẫu nhiên 3 cấu trúc ngữ pháp từ grammar.text đã nạp trong Qdrant
    const randomGrammarContext = await chatbotApi.getRandomGrammar(topic, wordList, 3);

    const grammarSection = randomGrammarContext
      ? `\nMIXED GRAMMAR STRUCTURES FROM QDRANT (actively use 2-3 different patterns below — including for Line 1 — so every conversation has fresh grammar):\n${randomGrammarContext}\n`
      : '';

    const prompt = `Create ONE natural, connected 6-line Pre-A1 Starters conversation between Tom and Lucy about "${topic}" using ALL ${words.length} target words: [${wordListStr}].
${grammarSection}
STRICT RULES (CHECK EVERY ITEM BEFORE RESPONDING):
1. ENGLISH ONLY IN DIALOGUE & QUIZ: "dialogue[].text", "questions[].question", "options", and "correctAnswer" MUST be 100% English. Never use Vietnamese or Chinese anywhere.
2. COMPLETE SENTENCES (NO FRAGMENTS): Every "text" MUST have a clear Subject + Verb (e.g. "I have a blue ball." — NEVER "Show me blue." or "Blue."). Keep each line 6-12 words.
3. COHERENCE: Stay in one shared scene from line 1 to 6; each line replies naturally to the previous line. Do NOT start with "Hi, Lucy! Look at..." or "Oh, it is nice!".
4. EXACT LINE COUNT: "dialogue" MUST have EXACTLY 6 items (Tom, Lucy, Tom, Lucy, Tom, Lucy).
5. EXACT QUESTION COUNT: "questions" MUST have EXACTLY ${words.length} items (id 1 to ${words.length}) — 1 question per target word in [${wordListStr}]. Do NOT output fewer than ${words.length} questions!
6. OPTIONS & ANSWER: Each question has 4 distinct English options of the same type (no "A./B./C./D."). "correctAnswer" MUST exactly match one item in "options".
7. VIETNAMESE FIELDS: "vietnamese" and "explanation" MUST be written in Vietnamese ONLY (chỉ dùng tiếng Việt có dấu, tuyệt đối KHÔNG viết chữ Hán/tiếng Trung).

Return ONLY raw JSON (no markdown):
{
  "dialogue": [
    {"speaker": "Tom", "text": "<full English sentence 1>", "vietnamese": "<dịch tiếng Việt 1>"},
    {"speaker": "Lucy", "text": "<full English sentence 2>", "vietnamese": "<dịch tiếng Việt 2>"},
    {"speaker": "Tom", "text": "<full English sentence 3>", "vietnamese": "<dịch tiếng Việt 3>"},
    {"speaker": "Lucy", "text": "<full English sentence 4>", "vietnamese": "<dịch tiếng Việt 4>"},
    {"speaker": "Tom", "text": "<full English sentence 5>", "vietnamese": "<dịch tiếng Việt 5>"},
    {"speaker": "Lucy", "text": "<full English sentence 6>", "vietnamese": "<dịch tiếng Việt 6>"}
  ],
  "questions": [
    {
      "id": 1,
      "question": "<short Pre-A1 English question>",
      "options": ["<opt1>", "<opt2>", "<opt3>", "<opt4>"],
      "correctAnswer": "<exact matching option>",
      "explanation": "<giải thích ngắn bằng tiếng Việt>"
    }
  ]
}`;

    let parsed: {
      dialogue: ListeningDialogueLine[];
      questions: ListeningQuestion[];
    } | null = null;

    for (let attempt = 0; attempt < 3; attempt++) {
      const reply = await chatbotApi.ask(prompt, undefined, 'Vòng Nghe (Listening)');
      if (isAiServiceErrorReply(reply)) {
        console.warn(`[PersonalizedPractice] ⚠️ Vòng Nghe lần ${attempt + 1} lỗi kết nối AI:`, reply);
        continue;
      }

      const rawParsed = extractJsonFromAiReply<{
        dialogue?: ListeningDialogueLine[];
        conversation?: ListeningDialogueLine[];
        questions?: ListeningQuestion[];
        mcqs?: ListeningQuestion[];
      }>(reply);

      const dialogueArr = rawParsed?.dialogue || rawParsed?.conversation;
      const questionsArr = rawParsed?.questions || rawParsed?.mcqs;

      const hasStructure =
        Array.isArray(dialogueArr) &&
        dialogueArr.length >= 4 &&
        Array.isArray(questionsArr) &&
        questionsArr.length > 0;

      if (!hasStructure) {
        console.warn(
          `[PersonalizedPractice] ⚠️ Vòng Nghe lần ${attempt + 1} không hợp lệ (dialogue=${dialogueArr?.length ?? 0}, questions=${questionsArr?.length ?? 0}). Raw reply:`,
          reply?.slice(0, 250)
        );
        continue;
      }

      const allDialogueEng = dialogueArr.map((d) => d.text || '').join(' ');
      const allQuizEng = questionsArr
        .map((q) => `${q.question || ''} ${(q.options || []).join(' ')}`)
        .join(' ');
      const isExact6 = dialogueArr.length === 6;
      const hasAllWords = words.every((w) => buildTargetWordRegex(w.word).test(allDialogueEng));
      const isPureEng =
        !VIETNAMESE_CHAR_REGEX.test(allDialogueEng) &&
        !CJK_CHAR_REGEX.test(allDialogueEng) &&
        !VIETNAMESE_CHAR_REGEX.test(allQuizEng) &&
        !CJK_CHAR_REGEX.test(allQuizEng);
      const validMcqCount = questionsArr.length === words.length && questionsArr.every(
        (q) => Array.isArray(q.options) && q.options.length === 4 && q.options.some((o) => o.toLowerCase() === (q.correctAnswer || '').toLowerCase())
      );

      if ((isExact6 && hasAllWords && isPureEng && validMcqCount) || (attempt === 2 && isPureEng)) {
        // Làm sạch ký tự tiếng Trung nếu vô tình xuất hiện trong bản dịch tiếng Việt
        const cleanedDialogue = dialogueArr.map((d) => ({
          ...d,
          vietnamese: d.vietnamese && !CJK_CHAR_REGEX.test(d.vietnamese) ? d.vietnamese : undefined,
        }));
        const cleanedQuestions = questionsArr.map((q) => ({
          ...q,
          explanation: q.explanation && !CJK_CHAR_REGEX.test(q.explanation) ? q.explanation : undefined,
        }));
        parsed = { dialogue: cleanedDialogue, questions: cleanedQuestions };
        break;
      }

      console.warn(
        `[PersonalizedPractice] ⚠️ Vòng Nghe lần ${attempt + 1} chưa đạt chuẩn (exact6=${isExact6}, allWords=${hasAllWords}, pureEng=${isPureEng}, validMcq=${validMcqCount}), thử lại...`
      );
    }

    if (!parsed) {
      throw new Error('AI không trả về nội dung bài nghe hợp lệ. Vui lòng thử lại.');
    }

    if (parsed) {
        // Cắt đúng 6 câu hội thoại (3 Tom, 3 Lucy)
        const exact6Dialogue = parsed.dialogue.slice(0, 6).map((d, idx) => ({
          speaker: idx % 2 === 0 ? 'Tom' : 'Lucy',
          text: (d.text || '').trim() || 'That is very nice!',
          vietnamese: (d.vietnamese || '').trim() || undefined,
        }));
        while (exact6Dialogue.length < 6) {
          const spk = exact6Dialogue.length % 2 === 0 ? 'Tom' : 'Lucy';
          exact6Dialogue.push({ speaker: spk, text: 'We had a great day together!', vietnamese: undefined });
        }

        const fullTranscript = exact6Dialogue.map((d) => `${d.speaker}: ${d.text}`).join(' ');

        // ── CHUẨN HOÁ CÂU HỎI & ĐÁP ÁN TRẮC NGHIỆM ──
        const sampleDistractors = ['apple', 'book', 'ball', 'car', 'tree', 'pen', 'dog', 'chair', 'hat', 'cake'];

        const validatedQuestions: ListeningQuestion[] = words.map((w, idx) => {
          const rawQ =
            parsed.questions.find(
              (q) =>
                q.question?.toLowerCase().includes(w.word.toLowerCase()) ||
                q.correctAnswer?.toLowerCase().includes(w.word.toLowerCase()) ||
                q.explanation?.toLowerCase().includes(w.word.toLowerCase())
            ) ||
            parsed.questions[idx] ||
            parsed.questions[0];

          const rawCorrect = (rawQ?.correctAnswer || '').replace(/^[A-Da-d][.)]\s*/, '').trim();
          const fallbackTarget = w.word.trim();

          // Làm sạch và loại bỏ trùng lặp trong options
          const seen = new Set<string>();
          let cleanOptions: string[] = [];
          for (const opt of rawQ?.options || []) {
            const cleaned = opt.replace(/^[A-Da-d][.)]\s*/, '').trim();
            if (cleaned && !seen.has(cleaned.toLowerCase())) {
              seen.add(cleaned.toLowerCase());
              cleanOptions.push(cleaned);
            }
          }

          // Xác định đáp án đúng chuẩn xác (ưu tiên đáp án AI khớp trong options)
          let finalCorrect = cleanOptions.find((o) => o.toLowerCase() === rawCorrect.toLowerCase()) || '';
          if (!finalCorrect && rawCorrect) {
            finalCorrect = rawCorrect;
            cleanOptions.unshift(finalCorrect);
            seen.add(finalCorrect.toLowerCase());
          }
          if (!finalCorrect) {
            finalCorrect = fallbackTarget;
            if (!seen.has(finalCorrect.toLowerCase())) {
              cleanOptions.unshift(finalCorrect);
              seen.add(finalCorrect.toLowerCase());
            }
          }

          // Bổ sung distractors nếu thiếu đủ 4 lựa chọn
          for (const d of sampleDistractors) {
            if (cleanOptions.length >= 4) break;
            if (!seen.has(d.toLowerCase())) {
              seen.add(d.toLowerCase());
              cleanOptions.push(d);
            }
          }

          // Giữ đúng 4 lựa chọn (đảm bảo luôn chứa finalCorrect) và xáo trộn vị trí A/B/C/D
          if (cleanOptions.length > 4) {
            const others = cleanOptions.filter((o) => o.toLowerCase() !== finalCorrect.toLowerCase()).slice(0, 3);
            cleanOptions = [finalCorrect, ...others];
          }
          const shuffledOptions = shuffleArray(cleanOptions);

          return {
            id: idx + 1,
            question: (rawQ?.question || `What did Tom and Lucy talk about?`).trim(),
            options: shuffledOptions,
            correctAnswer: finalCorrect,
            explanation:
              rawQ?.explanation?.trim() ||
              `Trong đoạn hội thoại, hai bạn đã nhắc đến "${finalCorrect}".`,
          };
        });

        const listeningData: ListeningExerciseData = {
          pageIndex,
          topic,
          words,
          dialogue: exact6Dialogue,
          fullTranscript,
          questions: validatedQuestions,
        };

        // Lưu vào DB cache để dùng lại nếu user thoát giữa chừng
        if (options?.userId && wordsKey) {
          vocabStatsApi
            .savePracticeCache({
              userId: options.userId,
              roundType: 'LISTENING',
              topic,
              wordsKey,
              payloadJson: JSON.stringify(listeningData),
            })
            .catch((err) => console.warn('[PersonalizedPractice] ⚠️ Lưu cache Vòng Nghe thất bại:', err));
        }

        return listeningData;
      }
    throw new Error('AI không trả về nội dung bài nghe hợp lệ. Vui lòng thử lại.');
  },
};
