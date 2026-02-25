import { notFound } from "next/navigation";
import Link from "next/link";
import { ArrowLeft } from "lucide-react";
import { Button } from "@/components/ui/button";
import { HldConceptNoteForm } from "@/components/hld/concept-note-form";
import { getTopicBySlug, getNoteById } from "@/lib/queries/hld";

export default async function EditHldNotePage({
  params,
}: {
  params: Promise<{ slug: string; id: string }>;
}) {
  const { slug, id } = await params;
  const [topic, note] = await Promise.all([
    getTopicBySlug(slug),
    getNoteById(id),
  ]);

  if (!topic || !note) notFound();

  return (
    <div className="mx-auto max-w-3xl space-y-6">
      <div className="flex items-center gap-3">
        <Button variant="ghost" size="icon" asChild>
          <Link href={`/hld/topics/${slug}/notes/${id}`}>
            <ArrowLeft className="h-4 w-4" />
          </Link>
        </Button>
        <div>
          <h2 className="text-2xl font-bold tracking-tight">Edit Note</h2>
          <p className="text-muted-foreground">{topic.name}</p>
        </div>
      </div>

      <HldConceptNoteForm
        topicId={topic.id}
        topicSlug={slug}
        note={note}
      />
    </div>
  );
}
