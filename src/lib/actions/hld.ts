"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";
import {
  hldConceptNoteSchema,
  hldQuestionSchema,
} from "@/lib/validations/hld";
import type { ActionResponse } from "@/types/common";

// Concept Note actions

export async function createHldConceptNote(
  data: unknown
): Promise<ActionResponse<{ id: string }>> {
  const parsed = hldConceptNoteSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) return { success: false, error: "Not authenticated" };

  const { data: note, error } = await supabase
    .from("hld_concept_notes")
    .insert({
      ...parsed.data,
      user_id: user.id,
      content: parsed.data.content || null,
    })
    .select("id")
    .single();

  if (error) return { success: false, error: error.message };

  revalidatePath("/hld");
  return { success: true, data: { id: note.id } };
}

export async function updateHldConceptNote(
  id: string,
  data: unknown
): Promise<ActionResponse> {
  const parsed = hldConceptNoteSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const { error } = await supabase
    .from("hld_concept_notes")
    .update({
      ...parsed.data,
      content: parsed.data.content || null,
    })
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/hld");
  return { success: true };
}

export async function deleteHldConceptNote(
  id: string
): Promise<ActionResponse> {
  const supabase = await createClient();

  // Delete associated attachments from storage
  const { data: attachments } = await supabase
    .from("hld_attachments")
    .select("file_path")
    .eq("attachable_type", "concept_note")
    .eq("attachable_id", id);

  if (attachments && attachments.length > 0) {
    await supabase.storage
      .from("hld-diagrams")
      .remove(attachments.map((a) => a.file_path));

    await supabase
      .from("hld_attachments")
      .delete()
      .eq("attachable_type", "concept_note")
      .eq("attachable_id", id);
  }

  const { error } = await supabase
    .from("hld_concept_notes")
    .delete()
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/hld");
  return { success: true };
}

// Question actions

export async function createHldQuestion(
  data: unknown
): Promise<ActionResponse<{ id: string }>> {
  const parsed = hldQuestionSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) return { success: false, error: "Not authenticated" };

  const { data: question, error } = await supabase
    .from("hld_questions")
    .insert({
      ...parsed.data,
      user_id: user.id,
      difficulty: parsed.data.difficulty || null,
      notes: parsed.data.notes || null,
    })
    .select("id")
    .single();

  if (error) return { success: false, error: error.message };

  revalidatePath("/hld");
  return { success: true, data: { id: question.id } };
}

export async function updateHldQuestion(
  id: string,
  data: unknown
): Promise<ActionResponse> {
  const parsed = hldQuestionSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const { error } = await supabase
    .from("hld_questions")
    .update({
      ...parsed.data,
      difficulty: parsed.data.difficulty || null,
      notes: parsed.data.notes || null,
    })
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/hld");
  return { success: true };
}

export async function deleteHldQuestion(id: string): Promise<ActionResponse> {
  const supabase = await createClient();

  // Delete associated attachments from storage
  const { data: attachments } = await supabase
    .from("hld_attachments")
    .select("file_path")
    .eq("attachable_type", "question")
    .eq("attachable_id", id);

  if (attachments && attachments.length > 0) {
    await supabase.storage
      .from("hld-diagrams")
      .remove(attachments.map((a) => a.file_path));

    await supabase
      .from("hld_attachments")
      .delete()
      .eq("attachable_type", "question")
      .eq("attachable_id", id);
  }

  const { error } = await supabase
    .from("hld_questions")
    .delete()
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/hld");
  return { success: true };
}

export async function toggleHldQuestionSolved(
  id: string,
  isSolved: boolean
): Promise<ActionResponse> {
  const supabase = await createClient();
  const { error } = await supabase
    .from("hld_questions")
    .update({ is_solved: isSolved })
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/hld");
  return { success: true };
}
