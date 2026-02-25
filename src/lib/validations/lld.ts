import { z } from "zod";

const codeSnippetSchema = z.object({
  language: z.string().min(1),
  code: z.string().min(1),
  label: z.string().default(""),
});

export const lldConceptNoteSchema = z.object({
  concept_id: z.string().uuid("Please select a concept"),
  title: z.string().min(1, "Title is required").max(200),
  content: z.string().optional(),
  code_snippets: z.array(codeSnippetSchema).default([]),
  tags: z.array(z.string()).default([]),
});

export const lldQuestionSchema = z.object({
  title: z.string().min(1, "Title is required").max(200),
  description: z.string().optional(),
  difficulty: z.enum(["Easy", "Medium", "Hard"]).optional(),
  question_type: z
    .enum(["machine_coding", "interview_problem", "practice"])
    .optional(),
  tags: z.array(z.string()).default([]),
  notes: z.string().optional(),
  code_snippets: z.array(codeSnippetSchema).default([]),
  is_solved: z.boolean().default(false),
});

export type LldConceptNoteInput = z.infer<typeof lldConceptNoteSchema>;
export type LldQuestionInput = z.infer<typeof lldQuestionSchema>;
