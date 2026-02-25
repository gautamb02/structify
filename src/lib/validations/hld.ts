import { z } from "zod";

export const hldConceptNoteSchema = z.object({
  topic_id: z.string().uuid("Please select a topic"),
  title: z.string().min(1, "Title is required").max(200),
  content: z.string().optional(),
  tags: z.array(z.string()).default([]),
});

const answerTemplateSchema = z.object({
  requirements: z.string().default(""),
  capacity_estimation: z.string().default(""),
  api_design: z.string().default(""),
  database_design: z.string().default(""),
  high_level_design: z.string().default(""),
  detailed_design: z.string().default(""),
  scalability: z.string().default(""),
  monitoring: z.string().default(""),
});

export const hldQuestionSchema = z.object({
  title: z.string().min(1, "Title is required").max(200),
  difficulty: z.enum(["Easy", "Medium", "Hard"]).optional(),
  tags: z.array(z.string()).default([]),
  answer_template: answerTemplateSchema.default({
    requirements: "",
    capacity_estimation: "",
    api_design: "",
    database_design: "",
    high_level_design: "",
    detailed_design: "",
    scalability: "",
    monitoring: "",
  }),
  notes: z.string().optional(),
  is_solved: z.boolean().default(false),
});

export type HldConceptNoteInput = z.infer<typeof hldConceptNoteSchema>;
export type HldQuestionInput = z.infer<typeof hldQuestionSchema>;
