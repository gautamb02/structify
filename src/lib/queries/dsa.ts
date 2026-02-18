import { createClient } from "@/lib/supabase/server";
import type {
  DsaTopic,
  DsaQuestion,
  DsaQuestionWithTopic,
  DsaPlaylist,
  DsaPlaylistWithItems,
  TopicWithProgress,
} from "@/types/dsa";

export async function getTopics(): Promise<DsaTopic[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("dsa_topics")
    .select("*")
    .order("display_order");

  if (error) throw error;
  return data;
}

export async function getTopicsWithProgress(): Promise<TopicWithProgress[]> {
  const supabase = await createClient();

  const { data: topics, error: topicsError } = await supabase
    .from("dsa_topics")
    .select("*")
    .order("display_order");

  if (topicsError) throw topicsError;

  const { data: questions, error: questionsError } = await supabase
    .from("dsa_questions")
    .select("topic_id, is_solved");

  if (questionsError) throw questionsError;

  return topics.map((topic) => {
    const topicQuestions = questions.filter((q) => q.topic_id === topic.id);
    return {
      ...topic,
      total_questions: topicQuestions.length,
      solved_count: topicQuestions.filter((q) => q.is_solved).length,
    };
  });
}

export async function getTopicBySlug(slug: string): Promise<DsaTopic | null> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("dsa_topics")
    .select("*")
    .eq("slug", slug)
    .single();

  if (error) return null;
  return data;
}

export async function getQuestionsByTopic(
  topicId: string
): Promise<DsaQuestionWithTopic[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("dsa_questions")
    .select("*, dsa_topics(name, slug)")
    .eq("topic_id", topicId)
    .order("created_at", { ascending: false });

  if (error) throw error;
  return data as DsaQuestionWithTopic[];
}

export async function getAllQuestions(): Promise<DsaQuestionWithTopic[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("dsa_questions")
    .select("*, dsa_topics(name, slug)")
    .order("created_at", { ascending: false });

  if (error) throw error;
  return data as DsaQuestionWithTopic[];
}

export async function getQuestionById(
  id: string
): Promise<DsaQuestionWithTopic | null> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("dsa_questions")
    .select("*, dsa_topics(name, slug)")
    .eq("id", id)
    .single();

  if (error) return null;
  return data as DsaQuestionWithTopic;
}

export async function getPlaylists(): Promise<DsaPlaylist[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("dsa_playlists")
    .select("*")
    .order("created_at", { ascending: false });

  if (error) throw error;
  return data;
}

export async function getPlaylistById(
  id: string
): Promise<DsaPlaylistWithItems | null> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("dsa_playlists")
    .select(
      "*, dsa_playlist_items(*, dsa_questions(*, dsa_topics(name, slug)))"
    )
    .eq("id", id)
    .single();

  if (error) return null;

  // Sort playlist items by display_order
  if (data.dsa_playlist_items) {
    data.dsa_playlist_items.sort(
      (a: { display_order: number }, b: { display_order: number }) =>
        a.display_order - b.display_order
    );
  }

  return data as unknown as DsaPlaylistWithItems;
}
