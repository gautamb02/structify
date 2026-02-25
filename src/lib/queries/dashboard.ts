import { createClient } from "@/lib/supabase/server";

export interface DashboardStats {
  dsa: {
    totalQuestions: number;
    solvedQuestions: number;
    totalPlaylists: number;
  };
  lld: {
    totalNotes: number;
    totalQuestions: number;
    solvedQuestions: number;
  };
  hld: {
    totalNotes: number;
    totalQuestions: number;
    solvedQuestions: number;
  };
}

export interface RecentItem {
  id: string;
  title: string;
  module: "dsa" | "lld" | "hld";
  type: "question" | "note";
  href: string;
  createdAt: string;
}

export async function getDashboardStats(): Promise<DashboardStats> {
  const supabase = await createClient();

  const [
    dsaQuestions,
    dsaPlaylists,
    lldNotes,
    lldQuestions,
    hldNotes,
    hldQuestions,
  ] = await Promise.all([
    supabase.from("dsa_questions").select("is_solved"),
    supabase.from("dsa_playlists").select("id"),
    supabase.from("lld_concept_notes").select("id"),
    supabase.from("lld_questions").select("is_solved"),
    supabase.from("hld_concept_notes").select("id"),
    supabase.from("hld_questions").select("is_solved"),
  ]);

  return {
    dsa: {
      totalQuestions: dsaQuestions.data?.length ?? 0,
      solvedQuestions:
        dsaQuestions.data?.filter((q) => q.is_solved).length ?? 0,
      totalPlaylists: dsaPlaylists.data?.length ?? 0,
    },
    lld: {
      totalNotes: lldNotes.data?.length ?? 0,
      totalQuestions: lldQuestions.data?.length ?? 0,
      solvedQuestions:
        lldQuestions.data?.filter((q) => q.is_solved).length ?? 0,
    },
    hld: {
      totalNotes: hldNotes.data?.length ?? 0,
      totalQuestions: hldQuestions.data?.length ?? 0,
      solvedQuestions:
        hldQuestions.data?.filter((q) => q.is_solved).length ?? 0,
    },
  };
}

export async function getRecentActivity(): Promise<RecentItem[]> {
  const supabase = await createClient();

  const [dsaQ, lldN, lldQ, hldN, hldQ] = await Promise.all([
    supabase
      .from("dsa_questions")
      .select("id, title, created_at, dsa_topics(slug)")
      .order("created_at", { ascending: false })
      .limit(3),
    supabase
      .from("lld_concept_notes")
      .select("id, title, created_at, lld_concepts(slug)")
      .order("created_at", { ascending: false })
      .limit(3),
    supabase
      .from("lld_questions")
      .select("id, title, created_at")
      .order("created_at", { ascending: false })
      .limit(3),
    supabase
      .from("hld_concept_notes")
      .select("id, title, created_at, hld_concept_topics(slug)")
      .order("created_at", { ascending: false })
      .limit(3),
    supabase
      .from("hld_questions")
      .select("id, title, created_at")
      .order("created_at", { ascending: false })
      .limit(3),
  ]);

  const items: RecentItem[] = [];

  dsaQ.data?.forEach((q: Record<string, unknown>) => {
    const topics = q.dsa_topics as { slug: string } | null;
    items.push({
      id: q.id as string,
      title: q.title as string,
      module: "dsa",
      type: "question",
      href: `/dsa/questions/${q.id}`,
      createdAt: q.created_at as string,
    });
  });

  lldN.data?.forEach((n: Record<string, unknown>) => {
    const concept = n.lld_concepts as { slug: string } | null;
    items.push({
      id: n.id as string,
      title: n.title as string,
      module: "lld",
      type: "note",
      href: concept
        ? `/lld/concepts/${concept.slug}/notes/${n.id}`
        : `/lld`,
      createdAt: n.created_at as string,
    });
  });

  lldQ.data?.forEach((q: Record<string, unknown>) => {
    items.push({
      id: q.id as string,
      title: q.title as string,
      module: "lld",
      type: "question",
      href: `/lld/questions/${q.id}`,
      createdAt: q.created_at as string,
    });
  });

  hldN.data?.forEach((n: Record<string, unknown>) => {
    const topic = n.hld_concept_topics as { slug: string } | null;
    items.push({
      id: n.id as string,
      title: n.title as string,
      module: "hld",
      type: "note",
      href: topic
        ? `/hld/topics/${topic.slug}/notes/${n.id}`
        : `/hld`,
      createdAt: n.created_at as string,
    });
  });

  hldQ.data?.forEach((q: Record<string, unknown>) => {
    items.push({
      id: q.id as string,
      title: q.title as string,
      module: "hld",
      type: "question",
      href: `/hld/questions/${q.id}`,
      createdAt: q.created_at as string,
    });
  });

  items.sort(
    (a, b) =>
      new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime()
  );

  return items.slice(0, 10);
}
