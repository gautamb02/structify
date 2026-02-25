import { notFound } from "next/navigation";
import Link from "next/link";
import { ArrowLeft } from "lucide-react";
import { Button } from "@/components/ui/button";
import { HldConceptNoteForm } from "@/components/hld/concept-note-form";
import { getTopicBySlug } from "@/lib/queries/hld";

export default async function NewHldNotePage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  const { slug } = await params;
  const topic = await getTopicBySlug(slug);
  if (!topic) notFound();

  return (
    <div className="mx-auto max-w-3xl space-y-6">
      <div className="flex items-center gap-3">
        <Button variant="ghost" size="icon" asChild>
          <Link href={`/hld/topics/${slug}`}>
            <ArrowLeft className="h-4 w-4" />
          </Link>
        </Button>
        <div>
          <h2 className="text-2xl font-bold tracking-tight">New Note</h2>
          <p className="text-muted-foreground">{topic.name}</p>
        </div>
      </div>

      <HldConceptNoteForm topicId={topic.id} topicSlug={slug} />
    </div>
  );
}
