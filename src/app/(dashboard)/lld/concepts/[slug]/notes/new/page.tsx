import { notFound } from "next/navigation";
import Link from "next/link";
import { ArrowLeft } from "lucide-react";
import { Button } from "@/components/ui/button";
import { ConceptNoteForm } from "@/components/lld/concept-note-form";
import { getConceptBySlug } from "@/lib/queries/lld";

export default async function NewNotePage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  const { slug } = await params;
  const concept = await getConceptBySlug(slug);
  if (!concept) notFound();

  return (
    <div className="mx-auto max-w-3xl space-y-6">
      <div className="flex items-center gap-3">
        <Button variant="ghost" size="icon" asChild>
          <Link href={`/lld/concepts/${slug}`}>
            <ArrowLeft className="h-4 w-4" />
          </Link>
        </Button>
        <div>
          <h2 className="text-2xl font-bold tracking-tight">New Note</h2>
          <p className="text-muted-foreground">{concept.name}</p>
        </div>
      </div>

      <ConceptNoteForm conceptId={concept.id} conceptSlug={slug} />
    </div>
  );
}
