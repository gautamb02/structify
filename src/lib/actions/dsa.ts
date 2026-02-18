"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";
import { dsaQuestionSchema, dsaPlaylistSchema } from "@/lib/validations/dsa";
import type { ActionResponse } from "@/types/common";

export async function createQuestion(
  data: unknown
): Promise<ActionResponse<{ id: string }>> {
  const parsed = dsaQuestionSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) return { success: false, error: "Not authenticated" };

  const { data: question, error } = await supabase
    .from("dsa_questions")
    .insert({
      ...parsed.data,
      user_id: user.id,
      platform_link: parsed.data.platform_link || null,
      platform: parsed.data.platform || null,
      notes: parsed.data.notes || null,
    })
    .select("id")
    .single();

  if (error) return { success: false, error: error.message };

  revalidatePath("/dsa");
  return { success: true, data: { id: question.id } };
}

export async function updateQuestion(
  id: string,
  data: unknown
): Promise<ActionResponse> {
  const parsed = dsaQuestionSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const { error } = await supabase
    .from("dsa_questions")
    .update({
      ...parsed.data,
      platform_link: parsed.data.platform_link || null,
      platform: parsed.data.platform || null,
      notes: parsed.data.notes || null,
    })
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/dsa");
  return { success: true };
}

export async function deleteQuestion(id: string): Promise<ActionResponse> {
  const supabase = await createClient();
  const { error } = await supabase
    .from("dsa_questions")
    .delete()
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/dsa");
  return { success: true };
}

export async function toggleSolved(
  id: string,
  isSolved: boolean
): Promise<ActionResponse> {
  const supabase = await createClient();
  const { error } = await supabase
    .from("dsa_questions")
    .update({ is_solved: isSolved })
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/dsa");
  return { success: true };
}

export async function incrementRevision(id: string): Promise<ActionResponse> {
  const supabase = await createClient();

  const { data: question, error: fetchError } = await supabase
    .from("dsa_questions")
    .select("revision_count")
    .eq("id", id)
    .single();

  if (fetchError) return { success: false, error: fetchError.message };

  const { error } = await supabase
    .from("dsa_questions")
    .update({
      revision_count: question.revision_count + 1,
      last_revised_at: new Date().toISOString(),
    })
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/dsa");
  return { success: true };
}

// Playlist actions

export async function createPlaylist(
  data: unknown
): Promise<ActionResponse<{ id: string }>> {
  const parsed = dsaPlaylistSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) return { success: false, error: "Not authenticated" };

  const { data: playlist, error } = await supabase
    .from("dsa_playlists")
    .insert({
      ...parsed.data,
      user_id: user.id,
      description: parsed.data.description || null,
    })
    .select("id")
    .single();

  if (error) return { success: false, error: error.message };

  revalidatePath("/dsa/playlists");
  return { success: true, data: { id: playlist.id } };
}

export async function updatePlaylist(
  id: string,
  data: unknown
): Promise<ActionResponse> {
  const parsed = dsaPlaylistSchema.safeParse(data);
  if (!parsed.success) {
    return { success: false, error: parsed.error.issues[0].message };
  }

  const supabase = await createClient();
  const { error } = await supabase
    .from("dsa_playlists")
    .update({
      ...parsed.data,
      description: parsed.data.description || null,
    })
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/dsa/playlists");
  return { success: true };
}

export async function deletePlaylist(id: string): Promise<ActionResponse> {
  const supabase = await createClient();
  const { error } = await supabase
    .from("dsa_playlists")
    .delete()
    .eq("id", id);

  if (error) return { success: false, error: error.message };

  revalidatePath("/dsa/playlists");
  return { success: true };
}

export async function addToPlaylist(
  playlistId: string,
  questionId: string
): Promise<ActionResponse> {
  const supabase = await createClient();

  // Get current max display_order
  const { data: items } = await supabase
    .from("dsa_playlist_items")
    .select("display_order")
    .eq("playlist_id", playlistId)
    .order("display_order", { ascending: false })
    .limit(1);

  const nextOrder = items && items.length > 0 ? items[0].display_order + 1 : 0;

  const { error } = await supabase.from("dsa_playlist_items").insert({
    playlist_id: playlistId,
    question_id: questionId,
    display_order: nextOrder,
  });

  if (error) {
    if (error.code === "23505") {
      return { success: false, error: "Question already in playlist" };
    }
    return { success: false, error: error.message };
  }

  revalidatePath("/dsa/playlists");
  return { success: true };
}

export async function removeFromPlaylist(
  playlistId: string,
  questionId: string
): Promise<ActionResponse> {
  const supabase = await createClient();
  const { error } = await supabase
    .from("dsa_playlist_items")
    .delete()
    .eq("playlist_id", playlistId)
    .eq("question_id", questionId);

  if (error) return { success: false, error: error.message };

  revalidatePath("/dsa/playlists");
  return { success: true };
}
