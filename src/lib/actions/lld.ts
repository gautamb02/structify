"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";
import {
  lldConceptNoteSchema,
  lldQuestionSchema,
} from "@/lib/validations/lld";
import type { ActionResponse } from "@/types/common";

// Concept Note actions

export async function createConceptNote(
  data: unknown
): Promise<ActionResponse<{ id: string }>> {
  const parsed = lldConceptNoteSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) return { success: false, error: "Not authenticated" };

  const { data: note, error } = await supabase
    .from("lld_concept_notes")
    .insert({
      ...parsed.data,
      user_id: user.id,
      content: parsed.data.content || null,
    })
    .select("id")
    .single();

  if (error) {
    if (error.code === "23505") {
      return {
        success: false,
        error: "A note with this title already exists for this concept",
      };
    }
    return { success: false, error: error.message };
  }

  revalidatePath("/lld");
  return { success: true, data: { id: note.id } };
}

export async function updateConceptNote(
  id: string,
  data: unknown
): Promise<ActionResponse> {
  const parsed = lldConceptNoteSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const { error } = await supabase
    .from("lld_concept_notes")
    .update({
      ...parsed.data,
      content: parsed.data.content || null,
    })
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/lld");
  return { success: true };
}

export async function deleteConceptNote(id: string): Promise<ActionResponse> {
  const supabase = await createClient();

  // Delete associated attachments from storage
  const { data: attachments } = await supabase
    .from("lld_attachments")
    .select("file_path")
    .eq("attachable_type", "concept_note")
    .eq("attachable_id", id);

  if (attachments && attachments.length > 0) {
    await supabase.storage
      .from("lld-diagrams")
      .remove(attachments.map((a) => a.file_path));

    await supabase
      .from("lld_attachments")
      .delete()
      .eq("attachable_type", "concept_note")
      .eq("attachable_id", id);
  }

  const { error } = await supabase
    .from("lld_concept_notes")
    .delete()
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/lld");
  return { success: true };
}

// Question actions

export async function createLldQuestion(
  data: unknown
): Promise<ActionResponse<{ id: string }>> {
  const parsed = lldQuestionSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) return { success: false, error: "Not authenticated" };

  const { data: question, error } = await supabase
    .from("lld_questions")
    .insert({
      ...parsed.data,
      user_id: user.id,
      description: parsed.data.description || null,
      difficulty: parsed.data.difficulty || null,
      question_type: parsed.data.question_type || null,
      notes: parsed.data.notes || null,
    })
    .select("id")
    .single();

  if (error) return { success: false, error: error.message };

  revalidatePath("/lld");
  return { success: true, data: { id: question.id } };
}

export async function updateLldQuestion(
  id: string,
  data: unknown
): Promise<ActionResponse> {
  const parsed = lldQuestionSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const { error } = await supabase
    .from("lld_questions")
    .update({
      ...parsed.data,
      description: parsed.data.description || null,
      difficulty: parsed.data.difficulty || null,
      question_type: parsed.data.question_type || null,
      notes: parsed.data.notes || null,
    })
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/lld");
  return { success: true };
}

export async function deleteLldQuestion(id: string): Promise<ActionResponse> {
  const supabase = await createClient();

  // Delete associated attachments from storage
  const { data: attachments } = await supabase
    .from("lld_attachments")
    .select("file_path")
    .eq("attachable_type", "question")
    .eq("attachable_id", id);

  if (attachments && attachments.length > 0) {
    await supabase.storage
      .from("lld-diagrams")
      .remove(attachments.map((a) => a.file_path));

    await supabase
      .from("lld_attachments")
      .delete()
      .eq("attachable_type", "question")
      .eq("attachable_id", id);
  }

  const { error } = await supabase
    .from("lld_questions")
    .delete()
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/lld");
  return { success: true };
}

export async function toggleLldQuestionSolved(
  id: string,
  isSolved: boolean
): Promise<ActionResponse> {
  const supabase = await createClient();
  const { error } = await supabase
    .from("lld_questions")
    .update({ is_solved: isSolved })
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/lld");
  return { success: true };
}

// Attachment actions

export async function createAttachment(data: {
  module: "lld" | "hld";
  attachableType: "concept_note" | "question";
  attachableId: string;
  fileName: string;
  filePath: string;
  fileSize: number;
  mimeType: string;
}): Promise<ActionResponse<{ id: string }>> {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) return { success: false, error: "Not authenticated" };

  const table =
    data.module === "lld" ? "lld_attachments" : "hld_attachments";

  const { data: attachment, error } = await supabase
    .from(table)
    .insert({
      user_id: user.id,
      attachable_type: data.attachableType,
      attachable_id: data.attachableId,
      file_name: data.fileName,
      file_path: data.filePath,
      file_size: data.fileSize,
      mime_type: data.mimeType,
    })
    .select("id")
    .single();

  if (error) return { success: false, error: error.message };

  revalidatePath(data.module === "lld" ? "/lld" : "/hld");
  return { success: true, data: { id: attachment.id } };
}

export async function deleteAttachment(data: {
  module: "lld" | "hld";
  attachmentId: string;
  filePath: string;
}): Promise<ActionResponse> {
  const supabase = await createClient();
  const bucket =
    data.module === "lld" ? "lld-diagrams" : "hld-diagrams";
  const table =
    data.module === "lld" ? "lld_attachments" : "hld_attachments";

  await supabase.storage.from(bucket).remove([data.filePath]);

  const { error } = await supabase
    .from(table)
    .delete()
    .eq("id", data.attachmentId);

  if (error) return { success: false, error: error.message };

  revalidatePath(data.module === "lld" ? "/lld" : "/hld");
  return { success: true };
}
