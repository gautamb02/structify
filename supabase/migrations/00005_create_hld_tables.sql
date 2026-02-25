-- HLD Concept Topics (master/seed table)
CREATE TABLE public.hld_concept_topics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL UNIQUE,
  slug TEXT NOT NULL UNIQUE,
  description TEXT,
  display_order INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);

ALTER TABLE public.hld_concept_topics ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view hld_concept_topics"
  ON public.hld_concept_topics FOR SELECT
  TO authenticated
  USING (true);

-- HLD Concept Notes
CREATE TABLE public.hld_concept_notes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  topic_id UUID NOT NULL REFERENCES public.hld_concept_topics(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  content TEXT,
  tags TEXT[] DEFAULT '{}',
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX idx_hld_concept_notes_user ON public.hld_concept_notes(user_id);
CREATE INDEX idx_hld_concept_notes_topic ON public.hld_concept_notes(topic_id);
CREATE INDEX idx_hld_concept_notes_tags ON public.hld_concept_notes USING GIN(tags);

CREATE TRIGGER set_updated_at BEFORE UPDATE ON public.hld_concept_notes
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

ALTER TABLE public.hld_concept_notes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own hld_concept_notes"
  ON public.hld_concept_notes FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own hld_concept_notes"
  ON public.hld_concept_notes FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own hld_concept_notes"
  ON public.hld_concept_notes FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own hld_concept_notes"
  ON public.hld_concept_notes FOR DELETE
  USING (auth.uid() = user_id);

-- HLD Questions (with template answer structure)
CREATE TABLE public.hld_questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  difficulty TEXT CHECK (difficulty IN ('Easy', 'Medium', 'Hard')),
  tags TEXT[] DEFAULT '{}',
  answer_template JSONB DEFAULT '{
    "requirements": "",
    "capacity_estimation": "",
    "api_design": "",
    "database_design": "",
    "high_level_design": "",
    "detailed_design": "",
    "scalability": "",
    "monitoring": ""
  }'::jsonb,
  notes TEXT,
  is_solved BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX idx_hld_questions_user ON public.hld_questions(user_id);
CREATE INDEX idx_hld_questions_tags ON public.hld_questions USING GIN(tags);

CREATE TRIGGER set_updated_at BEFORE UPDATE ON public.hld_questions
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

ALTER TABLE public.hld_questions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own hld_questions"
  ON public.hld_questions FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own hld_questions"
  ON public.hld_questions FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own hld_questions"
  ON public.hld_questions FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own hld_questions"
  ON public.hld_questions FOR DELETE
  USING (auth.uid() = user_id);

-- HLD Attachments (polymorphic: concept_note or question)
CREATE TABLE public.hld_attachments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  attachable_type TEXT NOT NULL CHECK (attachable_type IN ('concept_note', 'question')),
  attachable_id UUID NOT NULL,
  file_name TEXT NOT NULL,
  file_path TEXT NOT NULL,
  file_size INT,
  mime_type TEXT,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX idx_hld_attachments_user ON public.hld_attachments(user_id);
CREATE INDEX idx_hld_attachments_attachable ON public.hld_attachments(attachable_type, attachable_id);

ALTER TABLE public.hld_attachments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own hld_attachments"
  ON public.hld_attachments FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own hld_attachments"
  ON public.hld_attachments FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own hld_attachments"
  ON public.hld_attachments FOR DELETE
  USING (auth.uid() = user_id);

-- Seed HLD Concept Topics
INSERT INTO public.hld_concept_topics (name, slug, description, display_order) VALUES
  ('Scalability', 'scalability', 'Horizontal vs vertical scaling, load distribution strategies', 1),
  ('Caching', 'caching', 'Cache strategies, invalidation, Redis, Memcached', 2),
  ('Load Balancing', 'load-balancing', 'L4/L7 load balancers, algorithms, health checks', 3),
  ('Database Sharding', 'database-sharding', 'Partitioning strategies, consistent hashing, rebalancing', 4),
  ('CAP Theorem', 'cap-theorem', 'Consistency, Availability, Partition tolerance trade-offs', 5),
  ('Consistent Hashing', 'consistent-hashing', 'Hash rings, virtual nodes, minimal redistribution', 6),
  ('Message Queues', 'message-queues', 'Kafka, RabbitMQ, async processing, pub/sub patterns', 7),
  ('Microservices', 'microservices', 'Service decomposition, communication patterns, service mesh', 8),
  ('API Design', 'api-design', 'REST, GraphQL, gRPC, versioning, rate limiting', 9),
  ('Database Design', 'database-design', 'SQL vs NoSQL, indexing, normalization, replication', 10),
  ('Networking Basics', 'networking-basics', 'TCP/IP, DNS, HTTP/2, WebSockets, CDN', 11),
  ('CDN', 'cdn', 'Content delivery networks, edge caching, origin shielding', 12),
  ('Rate Limiting', 'rate-limiting', 'Token bucket, sliding window, distributed rate limiting', 13),
  ('Monitoring & Logging', 'monitoring-logging', 'Metrics, alerting, distributed tracing, log aggregation', 14);
