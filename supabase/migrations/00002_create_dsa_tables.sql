-- DSA Topics (master/seed table)
CREATE TABLE public.dsa_topics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL UNIQUE,
  slug TEXT NOT NULL UNIQUE,
  description TEXT,
  icon TEXT,
  display_order INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);

ALTER TABLE public.dsa_topics ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view dsa_topics"
  ON public.dsa_topics FOR SELECT
  TO authenticated
  USING (true);

-- DSA Questions
CREATE TABLE public.dsa_questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  topic_id UUID NOT NULL REFERENCES public.dsa_topics(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  difficulty TEXT NOT NULL CHECK (difficulty IN ('Easy', 'Medium', 'Hard')),
  platform TEXT,
  platform_link TEXT,
  tags TEXT[] DEFAULT '{}',
  notes TEXT,
  is_solved BOOLEAN DEFAULT false,
  revision_count INT DEFAULT 0,
  last_revised_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX idx_dsa_questions_user_id ON public.dsa_questions(user_id);
CREATE INDEX idx_dsa_questions_topic_id ON public.dsa_questions(topic_id);
CREATE INDEX idx_dsa_questions_difficulty ON public.dsa_questions(difficulty);
CREATE INDEX idx_dsa_questions_tags ON public.dsa_questions USING GIN(tags);

CREATE TRIGGER set_updated_at BEFORE UPDATE ON public.dsa_questions
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

ALTER TABLE public.dsa_questions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own dsa_questions"
  ON public.dsa_questions FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own dsa_questions"
  ON public.dsa_questions FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own dsa_questions"
  ON public.dsa_questions FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own dsa_questions"
  ON public.dsa_questions FOR DELETE
  USING (auth.uid() = user_id);

-- DSA Playlists
CREATE TABLE public.dsa_playlists (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  description TEXT,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX idx_dsa_playlists_user_id ON public.dsa_playlists(user_id);

CREATE TRIGGER set_updated_at BEFORE UPDATE ON public.dsa_playlists
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

ALTER TABLE public.dsa_playlists ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own dsa_playlists"
  ON public.dsa_playlists FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own dsa_playlists"
  ON public.dsa_playlists FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own dsa_playlists"
  ON public.dsa_playlists FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own dsa_playlists"
  ON public.dsa_playlists FOR DELETE
  USING (auth.uid() = user_id);

-- DSA Playlist Items (join table)
CREATE TABLE public.dsa_playlist_items (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  playlist_id UUID NOT NULL REFERENCES public.dsa_playlists(id) ON DELETE CASCADE,
  question_id UUID NOT NULL REFERENCES public.dsa_questions(id) ON DELETE CASCADE,
  display_order INT DEFAULT 0,
  added_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE(playlist_id, question_id)
);

CREATE INDEX idx_dsa_playlist_items_playlist ON public.dsa_playlist_items(playlist_id);

-- Security-definer function for playlist ownership check
CREATE OR REPLACE FUNCTION public.owns_playlist(p_playlist_id UUID)
RETURNS BOOLEAN AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.dsa_playlists
    WHERE id = p_playlist_id AND user_id = auth.uid()
  );
$$ LANGUAGE sql SECURITY DEFINER STABLE;

ALTER TABLE public.dsa_playlist_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own playlist items"
  ON public.dsa_playlist_items FOR SELECT
  USING (public.owns_playlist(playlist_id));

CREATE POLICY "Users can insert into own playlists"
  ON public.dsa_playlist_items FOR INSERT
  WITH CHECK (public.owns_playlist(playlist_id));

CREATE POLICY "Users can update own playlist items"
  ON public.dsa_playlist_items FOR UPDATE
  USING (public.owns_playlist(playlist_id));

CREATE POLICY "Users can delete own playlist items"
  ON public.dsa_playlist_items FOR DELETE
  USING (public.owns_playlist(playlist_id));
