# Structify - Personal Preparation Platform

## Context
Building a full-stack interview preparation platform with three core modules (DSA, LLD, HLD) from scratch. The platform helps track coding problems, design concepts, and system design questions with notes, code snippets, and diagram uploads.

## Tech Stack
- **Framework**: Next.js 14+ (App Router) + TypeScript
- **Database/Auth/Storage**: Supabase (PostgreSQL + Auth + File Storage)
- **UI**: Tailwind CSS + shadcn/ui
- **Auth**: Email/password via Supabase Auth
- **Key Libraries**: zod, react-hook-form, react-markdown, react-dropzone, next-themes, lucide-react

---

## Database Schema (Supabase PostgreSQL)

### Core Tables
| Table | Purpose |
|---|---|
| `profiles` | User profiles (auto-created via trigger on auth.users) |
| `dsa_topics` | Master topic list (Arrays, DP, Graphs...) - seed data |
| `dsa_questions` | User's DSA problems with difficulty, tags, notes, solved status, revision count |
| `dsa_playlists` | Custom revision playlists |
| `dsa_playlist_items` | Join table: playlists <-> questions |
| `lld_concepts` | Master LLD categories (SOLID, Design Patterns, OOPS) - seed data |
| `lld_concept_notes` | User notes per concept with code_snippets (JSONB) |
| `lld_questions` | Machine coding / interview problems |
| `lld_attachments` | Diagrams attached to LLD notes/questions (polymorphic) |
| `hld_concept_topics` | Master HLD topics (Scalability, Caching...) - seed data |
| `hld_concept_notes` | User notes per HLD topic |
| `hld_questions` | System design questions with template answer (JSONB) |
| `hld_attachments` | Architecture diagrams for HLD items |

### Detailed Table Definitions

#### profiles
```sql
CREATE TABLE public.profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT NOT NULL,
  full_name TEXT,
  avatar_url TEXT,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

#### dsa_topics (seed data)
```sql
CREATE TABLE public.dsa_topics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL UNIQUE,
  slug TEXT NOT NULL UNIQUE,
  description TEXT,
  icon TEXT,
  display_order INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);
```

#### dsa_questions
```sql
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
```

#### dsa_playlists
```sql
CREATE TABLE public.dsa_playlists (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  description TEXT,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

#### dsa_playlist_items
```sql
CREATE TABLE public.dsa_playlist_items (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  playlist_id UUID NOT NULL REFERENCES public.dsa_playlists(id) ON DELETE CASCADE,
  question_id UUID NOT NULL REFERENCES public.dsa_questions(id) ON DELETE CASCADE,
  display_order INT DEFAULT 0,
  added_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE(playlist_id, question_id)
);
```

#### lld_concepts (seed data)
```sql
CREATE TABLE public.lld_concepts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL UNIQUE,
  slug TEXT NOT NULL UNIQUE,
  description TEXT,
  display_order INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);
```

#### lld_concept_notes
```sql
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
```

#### lld_questions
```sql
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
```

#### lld_attachments
```sql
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
```

#### hld_concept_topics (seed data)
```sql
CREATE TABLE public.hld_concept_topics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL UNIQUE,
  slug TEXT NOT NULL UNIQUE,
  description TEXT,
  display_order INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);
```

#### hld_concept_notes
```sql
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
```

#### hld_questions
```sql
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
```

#### hld_attachments
```sql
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
```

### Triggers

```sql
-- Auto-create profile on signup
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.profiles (id, email, full_name)
  VALUES (NEW.id, NEW.email, NEW.raw_user_meta_data->>'full_name');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- Auto-update updated_at
CREATE OR REPLACE FUNCTION public.update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Apply to all mutable tables:
-- profiles, dsa_questions, dsa_playlists, lld_concept_notes, lld_questions, hld_concept_notes, hld_questions
```

### RLS Pattern
- **User-owned tables**: Users can only SELECT/INSERT/UPDATE/DELETE their own rows (`auth.uid() = user_id`)
- **Seed/master tables**: Authenticated users can SELECT only (no mutations via client)
- **Playlist items**: Uses `owns_playlist()` security-definer function for join-based RLS
- **Storage**: Files scoped by user_id folder path

### Seed Data
- **dsa_topics**: Arrays, Strings, Linked Lists, Stacks & Queues, Trees, Graphs, Dynamic Programming, Greedy, Backtracking, Binary Search, Bit Manipulation, Heap/Priority Queue, Trie, Sliding Window, Two Pointers, Math, Sorting, Hashing, Recursion
- **lld_concepts**: SOLID Principles, Design Patterns (Creational), Design Patterns (Structural), Design Patterns (Behavioral), Object-Oriented Programming, GRASP Principles
- **hld_concept_topics**: Scalability, Caching, Load Balancing, Database Sharding, CAP Theorem, Consistent Hashing, Message Queues, Microservices, API Design, Database Design, Networking Basics, CDN, Rate Limiting, Monitoring & Logging

### Storage Buckets
- `lld-diagrams` (private, 5MB max, images + PDF)
- `hld-diagrams` (private, 5MB max, images + PDF)

---

## Project Structure

```
structify/
├── middleware.ts                    # Auth session refresh + route protection
├── supabase/migrations/            # All SQL migrations + seed data
├── src/
│   ├── app/
│   │   ├── globals.css
│   │   ├── layout.tsx              # Root: fonts, ThemeProvider, Toaster
│   │   ├── page.tsx                # Landing page (public)
│   │   ├── (auth)/                 # Login, signup, forgot-password (no sidebar)
│   │   │   ├── layout.tsx          # Centered card layout
│   │   │   ├── login/page.tsx
│   │   │   ├── signup/page.tsx
│   │   │   ├── forgot-password/page.tsx
│   │   │   └── auth/callback/route.ts  # Supabase auth code exchange
│   │   ├── (dashboard)/            # All authenticated pages (with sidebar)
│   │   │   ├── layout.tsx          # Sidebar + header + main content
│   │   │   ├── dashboard/page.tsx
│   │   │   ├── dsa/
│   │   │   │   ├── page.tsx                    # Topic grid with progress
│   │   │   │   ├── topics/[slug]/page.tsx      # Questions by topic
│   │   │   │   ├── questions/new/page.tsx      # Add question
│   │   │   │   ├── questions/[id]/page.tsx     # Question detail
│   │   │   │   ├── questions/[id]/edit/page.tsx
│   │   │   │   ├── playlists/page.tsx          # All playlists
│   │   │   │   ├── playlists/new/page.tsx
│   │   │   │   ├── playlists/[id]/page.tsx
│   │   │   │   └── playlists/[id]/edit/page.tsx
│   │   │   ├── lld/
│   │   │   │   ├── page.tsx                              # Concepts grid
│   │   │   │   ├── concepts/[slug]/page.tsx              # Notes list
│   │   │   │   ├── concepts/[slug]/notes/new/page.tsx
│   │   │   │   ├── concepts/[slug]/notes/[id]/page.tsx
│   │   │   │   ├── concepts/[slug]/notes/[id]/edit/page.tsx
│   │   │   │   ├── questions/page.tsx
│   │   │   │   ├── questions/new/page.tsx
│   │   │   │   ├── questions/[id]/page.tsx
│   │   │   │   └── questions/[id]/edit/page.tsx
│   │   │   ├── hld/
│   │   │   │   ├── page.tsx                              # Topics grid
│   │   │   │   ├── concepts/[slug]/page.tsx
│   │   │   │   ├── concepts/[slug]/notes/new/page.tsx
│   │   │   │   ├── concepts/[slug]/notes/[id]/page.tsx
│   │   │   │   ├── concepts/[slug]/notes/[id]/edit/page.tsx
│   │   │   │   ├── questions/page.tsx
│   │   │   │   ├── questions/new/page.tsx
│   │   │   │   ├── questions/[id]/page.tsx
│   │   │   │   └── questions/[id]/edit/page.tsx
│   │   │   └── settings/page.tsx
│   │   └── api/upload/route.ts     # Optional upload handler
│   ├── components/
│   │   ├── ui/                     # shadcn/ui (button, card, dialog, input, etc.)
│   │   ├── layout/                 # sidebar, header, breadcrumbs, user-nav, theme-toggle
│   │   ├── auth/                   # login-form, signup-form, forgot-password-form
│   │   ├── dashboard/              # stats-cards, recent-activity, module-progress
│   │   ├── dsa/                    # topic-grid, question-list, question-form, playlist-*
│   │   ├── lld/                    # concept-grid, code-snippet-editor, diagram-uploader
│   │   ├── hld/                    # topic-grid, answer-template-editor, diagram-uploader
│   │   └── shared/                 # markdown-editor, markdown-renderer, file-uploader, filters
│   ├── lib/
│   │   ├── supabase/               # client.ts, server.ts, middleware.ts
│   │   ├── validations/            # Zod schemas (dsa.ts, lld.ts, hld.ts, auth.ts)
│   │   ├── actions/                # Server Actions (dsa.ts, lld.ts, hld.ts, auth.ts, upload.ts)
│   │   ├── queries/                # Server-side fetching (dsa.ts, lld.ts, hld.ts, dashboard.ts)
│   │   ├── utils.ts
│   │   └── constants.ts
│   ├── hooks/                      # use-debounce, use-user, use-upload
│   └── types/                      # database.ts (generated), dsa.ts, lld.ts, hld.ts, common.ts
```

---

## Implementation Phases

### Phase 1: Foundation + Auth
- [x] Plan created
- [x] Initialize Next.js + Tailwind + shadcn/ui
- [x] Install all dependencies
- [x] Supabase client setup (browser, server, middleware)
- [x] Auth middleware for route protection
- [x] Database: profiles table + auth trigger + RLS
- [x] Auth pages: login, signup, forgot-password, callback
- [x] Dashboard layout shell: collapsible sidebar, header, theme toggle, user-nav

### Phase 2: DSA Module
- [x] Database: dsa_topics, dsa_questions, dsa_playlists, dsa_playlist_items + RLS + seed
- [x] Zod schemas + Server Actions + query functions
- [x] DSA landing (topic grid with progress)
- [x] Topic question list with filters
- [x] Question CRUD + solved toggle + revision tracker + notes
- [x] Playlists: create, manage, reorder

### Phase 3: LLD Module
- [x] Database: lld tables + RLS + seed + lld-diagrams bucket
- [x] Shared components: markdown editor/renderer, file uploader
- [x] LLD concepts + notes with code snippets
- [x] LLD questions with diagrams
- [x] Diagram gallery with upload/delete

### Phase 4: HLD Module
- [x] Database: hld tables + RLS + seed + hld-diagrams bucket
- [x] HLD concepts + notes
- [x] HLD questions with template answer editor (8 sections)
- [x] Architecture diagram support

### Phase 5: Dashboard + Polish
- [x] Dashboard: stats, progress bars, recent activity
- [x] Responsive design (mobile sidebar — already built in Phase 1)
- [x] Error/loading states
- [x] Settings page

---

## Data Flow Patterns
- **Reads**: Server Components -> `lib/queries/*.ts` -> Supabase server client (auto-RLS)
- **Mutations**: Client form -> Server Actions (`lib/actions/*.ts`) -> Zod validate -> Supabase mutate -> `revalidatePath()`
- **File uploads**: Client direct -> Supabase Storage -> Server Action for metadata -> revalidate

## Key Dependencies
```
@supabase/supabase-js @supabase/ssr next-themes zod react-hook-form
@hookform/resolvers react-markdown remark-gfm rehype-highlight
react-dropzone lucide-react class-variance-authority clsx tailwind-merge
```
