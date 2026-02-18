export interface DsaTopic {
  id: string;
  name: string;
  slug: string;
  description: string | null;
  icon: string | null;
  display_order: number;
  created_at: string;
}

export interface DsaQuestion {
  id: string;
  user_id: string;
  topic_id: string;
  title: string;
  difficulty: "Easy" | "Medium" | "Hard";
  platform: string | null;
  platform_link: string | null;
  tags: string[];
  notes: string | null;
  is_solved: boolean;
  revision_count: number;
  last_revised_at: string | null;
  created_at: string;
  updated_at: string;
}

export interface DsaQuestionWithTopic extends DsaQuestion {
  dsa_topics: Pick<DsaTopic, "name" | "slug">;
}

export interface DsaPlaylist {
  id: string;
  user_id: string;
  name: string;
  description: string | null;
  created_at: string;
  updated_at: string;
}

export interface DsaPlaylistItem {
  id: string;
  playlist_id: string;
  question_id: string;
  display_order: number;
  added_at: string;
  dsa_questions?: DsaQuestionWithTopic;
}

export interface DsaPlaylistWithItems extends DsaPlaylist {
  dsa_playlist_items: DsaPlaylistItem[];
}

export interface TopicWithProgress extends DsaTopic {
  total_questions: number;
  solved_count: number;
}
