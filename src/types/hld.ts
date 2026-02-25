export interface HldConceptTopic {
  id: string;
  name: string;
  slug: string;
  description: string | null;
  display_order: number;
  created_at: string;
}

export interface HldConceptNote {
  id: string;
  user_id: string;
  topic_id: string;
  title: string;
  content: string | null;
  tags: string[];
  created_at: string;
  updated_at: string;
}

export interface HldConceptNoteWithTopic extends HldConceptNote {
  hld_concept_topics: Pick<HldConceptTopic, "name" | "slug">;
}

export interface AnswerTemplate {
  requirements: string;
  capacity_estimation: string;
  api_design: string;
  database_design: string;
  high_level_design: string;
  detailed_design: string;
  scalability: string;
  monitoring: string;
}

export interface HldQuestion {
  id: string;
  user_id: string;
  title: string;
  difficulty: "Easy" | "Medium" | "Hard" | null;
  tags: string[];
  answer_template: AnswerTemplate;
  notes: string | null;
  is_solved: boolean;
  created_at: string;
  updated_at: string;
}

export interface HldAttachment {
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

export interface TopicWithNoteCount extends HldConceptTopic {
  note_count: number;
}
