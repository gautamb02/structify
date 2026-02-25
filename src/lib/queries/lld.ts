import { createClient } from "@/lib/supabase/server";
import type {
  LldConcept,
  LldConceptNote,
  LldConceptNoteWithConcept,
  LldQuestion,
  LldAttachment,
  ConceptWithNoteCount,
} from "@/types/lld";

export async function getConcepts(): Promise<LldConcept[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("lld_concepts")
    .select("*")
    .order("display_order");

  if (error) throw error;
  return data;
}

export async function getConceptsWithNoteCount(): Promise<
  ConceptWithNoteCount[]
> {
  const supabase = await createClient();

  const { data: concepts, error: conceptsError } = await supabase
    .from("lld_concepts")
    .select("*")
    .order("display_order");

  if (conceptsError) throw conceptsError;

  const { data: notes, error: notesError } = await supabase
    .from("lld_concept_notes")
    .select("concept_id");

  if (notesError) throw notesError;

  return concepts.map((concept) => ({
    ...concept,
    note_count: notes.filter((n) => n.concept_id === concept.id).length,
  }));
}

export async function getConceptBySlug(
  slug: string
): Promise<LldConcept | null> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("lld_concepts")
    .select("*")
    .eq("slug", slug)
    .single();

  if (error) return null;
  return data;
}

export async function getNotesByConcept(
  conceptId: string
): Promise<LldConceptNote[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("lld_concept_notes")
    .select("*")
    .eq("concept_id", conceptId)
    .order("created_at", { ascending: false });

  if (error) throw error;
  return data as LldConceptNote[];
}

export async function getNoteById(
  id: string
): Promise<LldConceptNoteWithConcept | null> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("lld_concept_notes")
    .select("*, lld_concepts(name, slug)")
    .eq("id", id)
    .single();

  if (error) return null;
  return data as LldConceptNoteWithConcept;
}

export async function getQuestions(): Promise<LldQuestion[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("lld_questions")
    .select("*")
    .order("created_at", { ascending: false });

  if (error) throw error;
  return data as LldQuestion[];
}

export async function getQuestionById(
  id: string
): Promise<LldQuestion | null> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("lld_questions")
    .select("*")
    .eq("id", id)
    .single();

  if (error) return null;
  return data as LldQuestion;
}

export async function getAttachments(
  attachableType: "concept_note" | "question",
  attachableId: string
): Promise<LldAttachment[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("lld_attachments")
    .select("*")
    .eq("attachable_type", attachableType)
    .eq("attachable_id", attachableId)
    .order("created_at", { ascending: false });

  if (error) throw error;
  return data;
}
