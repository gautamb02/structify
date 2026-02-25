import Link from "next/link";
import { Plus } from "lucide-react";
import { Button } from "@/components/ui/button";
import { ConceptCard } from "@/components/lld/concept-card";
import { getConceptsWithNoteCount } from "@/lib/queries/lld";

export default async function LldPage() {
  const concepts = await getConceptsWithNoteCount();

  const totalNotes = concepts.reduce((s, c) => s + c.note_count, 0);

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h2 className="text-2xl font-bold tracking-tight">LLD Module</h2>
          <p className="text-muted-foreground">
            {totalNotes} note{totalNotes !== 1 ? "s" : ""} across{" "}
            {concepts.length} concepts
          </p>
        </div>
        <div className="flex gap-2">
          <Button variant="outline" asChild>
            <Link href="/lld/questions">Questions</Link>
          </Button>
          <Button asChild>
            <Link href="/lld/questions/new">
              <Plus className="mr-2 h-4 w-4" />
              Add Question
            </Link>
          </Button>
        </div>
      </div>

      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
        {concepts.map((concept) => (
          <ConceptCard key={concept.id} concept={concept} />
        ))}
      </div>
    </div>
  );
}
