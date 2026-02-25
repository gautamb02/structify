-- LLD Concepts (master/seed table)
CREATE TABLE public.lld_concepts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL UNIQUE,
  slug TEXT NOT NULL UNIQUE,
  description TEXT,
  display_order INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);

ALTER TABLE public.lld_concepts ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view lld_concepts"
  ON public.lld_concepts FOR SELECT
  TO authenticated
  USING (true);

-- LLD Concept Notes
CREATE TABLE public.lld_concept_notes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  concept_id UUID NOT NULL REFERENCES public.lld_concepts(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  content TEXT,
  code_snippets JSONB DEFAULT '[]',
  tags TEXT[] DEFAULT '{}',
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE(user_id, concept_id, title)
);

CREATE INDEX idx_lld_concept_notes_user ON public.lld_concept_notes(user_id);
CREATE INDEX idx_lld_concept_notes_concept ON public.lld_concept_notes(concept_id);
CREATE INDEX idx_lld_concept_notes_tags ON public.lld_concept_notes USING GIN(tags);

CREATE TRIGGER set_updated_at BEFORE UPDATE ON public.lld_concept_notes
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

ALTER TABLE public.lld_concept_notes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own lld_concept_notes"
  ON public.lld_concept_notes FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own lld_concept_notes"
  ON public.lld_concept_notes FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own lld_concept_notes"
  ON public.lld_concept_notes FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own lld_concept_notes"
  ON public.lld_concept_notes FOR DELETE
  USING (auth.uid() = user_id);

-- LLD Questions
CREATE TABLE public.lld_questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  difficulty TEXT CHECK (difficulty IN ('Easy', 'Medium', 'Hard')),
  question_type TEXT CHECK (question_type IN ('machine_coding', 'interview_problem', 'practice')),
  tags TEXT[] DEFAULT '{}',
  notes TEXT,
  code_snippets JSONB DEFAULT '[]',
  is_solved BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX idx_lld_questions_user ON public.lld_questions(user_id);
CREATE INDEX idx_lld_questions_type ON public.lld_questions(question_type);
CREATE INDEX idx_lld_questions_tags ON public.lld_questions USING GIN(tags);

CREATE TRIGGER set_updated_at BEFORE UPDATE ON public.lld_questions
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

ALTER TABLE public.lld_questions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own lld_questions"
  ON public.lld_questions FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own lld_questions"
  ON public.lld_questions FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own lld_questions"
  ON public.lld_questions FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own lld_questions"
  ON public.lld_questions FOR DELETE
  USING (auth.uid() = user_id);

-- LLD Attachments (polymorphic: concept_note or question)
CREATE TABLE public.lld_attachments (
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

CREATE INDEX idx_lld_attachments_user ON public.lld_attachments(user_id);
CREATE INDEX idx_lld_attachments_attachable ON public.lld_attachments(attachable_type, attachable_id);

ALTER TABLE public.lld_attachments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own lld_attachments"
  ON public.lld_attachments FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own lld_attachments"
  ON public.lld_attachments FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own lld_attachments"
  ON public.lld_attachments FOR DELETE
  USING (auth.uid() = user_id);

-- Seed LLD Concepts
INSERT INTO public.lld_concepts (name, slug, description, display_order) VALUES
  ('SOLID Principles', 'solid-principles', 'Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, Dependency Inversion', 1),
  ('Design Patterns (Creational)', 'design-patterns-creational', 'Singleton, Factory, Abstract Factory, Builder, Prototype', 2),
  ('Design Patterns (Structural)', 'design-patterns-structural', 'Adapter, Bridge, Composite, Decorator, Facade, Flyweight, Proxy', 3),
  ('Design Patterns (Behavioral)', 'design-patterns-behavioral', 'Observer, Strategy, Command, State, Template Method, Iterator, Mediator, Chain of Responsibility', 4),
  ('Object-Oriented Programming', 'object-oriented-programming', 'Encapsulation, Inheritance, Polymorphism, Abstraction', 5),
  ('GRASP Principles', 'grasp-principles', 'General Responsibility Assignment Software Patterns', 6);
