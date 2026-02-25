import { DSA_TOPICS, type StaticDsaTopic } from "./topics";
import { DSA_QUESTIONS, type StaticDsaQuestion } from "./questions";

export type { StaticDsaTopic, StaticDsaQuestion };
export { DSA_TOPICS, DSA_QUESTIONS };

export interface TopicWithCounts extends StaticDsaTopic {
  totalQuestions: number;
  easyCount: number;
  mediumCount: number;
  hardCount: number;
}

export function getStaticTopics(): StaticDsaTopic[] {
  return DSA_TOPICS;
}

export function getStaticTopicBySlug(slug: string): StaticDsaTopic | undefined {
  return DSA_TOPICS.find((t) => t.slug === slug);
}

export function getStaticQuestionsByTopic(slug: string): StaticDsaQuestion[] {
  return DSA_QUESTIONS.filter((q) => q.topicSlug === slug);
}

export function getStaticTopicsWithCounts(): TopicWithCounts[] {
  return DSA_TOPICS.map((topic) => {
    const questions = DSA_QUESTIONS.filter((q) => q.topicSlug === topic.slug);
    return {
      ...topic,
      totalQuestions: questions.length,
      easyCount: questions.filter((q) => q.difficulty === "Easy").length,
      mediumCount: questions.filter((q) => q.difficulty === "Medium").length,
      hardCount: questions.filter((q) => q.difficulty === "Hard").length,
    };
  });
}

export function getTotalQuestionCount(): number {
  return DSA_QUESTIONS.length;
}

export function getDifficultyBreakdown(): {
  easy: number;
  medium: number;
  hard: number;
} {
  return {
    easy: DSA_QUESTIONS.filter((q) => q.difficulty === "Easy").length,
    medium: DSA_QUESTIONS.filter((q) => q.difficulty === "Medium").length,
    hard: DSA_QUESTIONS.filter((q) => q.difficulty === "Hard").length,
  };
}
