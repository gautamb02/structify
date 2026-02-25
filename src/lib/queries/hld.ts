import { createClient } from "@/lib/supabase/server";
import type {
  HldConceptTopic,
  HldConceptNote,
  HldConceptNoteWithTopic,
  HldQuestion,
  HldAttachment,
  TopicWithNoteCount,
} from "@/types/hld";

export async function getTopics(): Promise<HldConceptTopic[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("hld_concept_topics")
    .select("*")
    .order("display_order");

  if (error) throw error;
  return data;
}

export async function getTopicsWithNoteCount(): Promise<TopicWithNoteCount[]> {
  const supabase = await createClient();

  const { data: topics, error: topicsError } = await supabase
    .from("hld_concept_topics")
    .select("*")
    .order("display_order");

  if (topicsError) throw topicsError;

  const { data: notes, error: notesError } = await supabase
    .from("hld_concept_notes")
    .select("topic_id");

  if (notesError) throw notesError;

  return topics.map((topic) => ({
    ...topic,
    note_count: notes.filter((n) => n.topic_id === topic.id).length,
  }));
}

export async function getTopicBySlug(
  slug: string
): Promise<HldConceptTopic | null> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("hld_concept_topics")
    .select("*")
    .eq("slug", slug)
    .single();

  if (error) return null;
  return data;
}

export async function getNotesByTopic(
  topicId: string
): Promise<HldConceptNote[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("hld_concept_notes")
    .select("*")
    .eq("topic_id", topicId)
    .order("created_at", { ascending: false });

  if (error) throw error;
  return data;
}

export async function getNoteById(
  id: string
): Promise<HldConceptNoteWithTopic | null> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("hld_concept_notes")
    .select("*, hld_concept_topics(name, slug)")
    .eq("id", id)
    .single();

  if (error) return null;
  return data as HldConceptNoteWithTopic;
}

export async function getQuestions(): Promise<HldQuestion[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("hld_questions")
    .select("*")
    .order("created_at", { ascending: false });

  if (error) throw error;
  return data as HldQuestion[];
}

export async function getQuestionById(
  id: string
): Promise<HldQuestion | null> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("hld_questions")
    .select("*")
    .eq("id", id)
    .single();

  if (error) return null;
  return data as HldQuestion;
}

export async function getHldAttachments(
  attachableType: "concept_note" | "question",
  attachableId: string
): Promise<HldAttachment[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("hld_attachments")
    .select("*")
    .eq("attachable_type", attachableType)
    .eq("attachable_id", attachableId)
    .order("created_at", { ascending: false });

  if (error) throw error;
  return data;
}
