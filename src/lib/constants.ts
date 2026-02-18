export const DIFFICULTIES = ["Easy", "Medium", "Hard"] as const;
export type Difficulty = (typeof DIFFICULTIES)[number];

export const PLATFORMS = [
  "LeetCode",
  "CodeStudio",
  "GeeksForGeeks",
  "HackerRank",
  "Codeforces",
  "InterviewBit",
  "Other",
] as const;
export type Platform = (typeof PLATFORMS)[number];

export const LLD_QUESTION_TYPES = [
  "machine_coding",
  "interview_problem",
  "practice",
] as const;
export type LLDQuestionType = (typeof LLD_QUESTION_TYPES)[number];

export const HLD_TEMPLATE_SECTIONS = [
  { key: "requirements", label: "Requirements" },
  { key: "capacity_estimation", label: "Capacity Estimation" },
  { key: "api_design", label: "API Design" },
  { key: "database_design", label: "Database Design" },
  { key: "high_level_design", label: "High-Level Design" },
  { key: "detailed_design", label: "Detailed Design" },
  { key: "scalability", label: "Scalability" },
  { key: "monitoring", label: "Monitoring" },
] as const;
