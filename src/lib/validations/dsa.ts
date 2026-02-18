import { z } from "zod";

export const dsaQuestionSchema = z.object({
  topic_id: z.string().uuid("Please select a topic"),
  title: z.string().min(1, "Title is required").max(200),
  difficulty: z.enum(["Easy", "Medium", "Hard"]),
  platform: z.string().optional(),
  platform_link: z.string().url("Please enter a valid URL").optional().or(z.literal("")),
  tags: z.array(z.string()).default([]),
  notes: z.string().optional(),
  is_solved: z.boolean().default(false),
});

export const dsaPlaylistSchema = z.object({
  name: z.string().min(1, "Name is required").max(100),
  description: z.string().optional(),
});

export type DsaQuestionInput = z.infer<typeof dsaQuestionSchema>;
export type DsaPlaylistInput = z.infer<typeof dsaPlaylistSchema>;
