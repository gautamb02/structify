export interface LldConcept {
  id: string;
  name: string;
  slug: string;
  description: string | null;
  display_order: number;
  created_at: string;
}

export interface CodeSnippet {
  language: string;
  code: string;
  label: string;
}

export interface LldConceptNote {
  id: string;
  user_id: string;
  concept_id: string;
  title: string;
  content: string | null;
  code_snippets: CodeSnippet[];
  tags: string[];
  created_at: string;
  updated_at: string;
}

export interface LldConceptNoteWithConcept extends LldConceptNote {
  lld_concepts: Pick<LldConcept, "name" | "slug">;
}

export interface LldQuestion {
  id: string;
  user_id: string;
  title: string;
  description: string | null;
  difficulty: "Easy" | "Medium" | "Hard" | null;
  question_type: "machine_coding" | "interview_problem" | "practice" | null;
  tags: string[];
  notes: string | null;
  code_snippets: CodeSnippet[];
  is_solved: boolean;
  created_at: string;
  updated_at: string;
}

export interface LldAttachment {
  id: string;
  user_id: string;
  attachable_type: "concept_note" | "question";
  attachable_id: string;
  file_name: string;
  file_path: string;
  file_size: number | null;
  mime_type: string | null;
  created_at: string;
}

export interface ConceptWithNoteCount extends LldConcept {
  note_count: number;
}
