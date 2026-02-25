import Link from "next/link";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import type { ConceptWithNoteCount } from "@/types/lld";

export function ConceptCard({ concept }: { concept: ConceptWithNoteCount }) {
  return (
    <Link href={`/lld/concepts/${concept.slug}`}>
      <Card className="transition-colors hover:bg-muted/50">
        <CardHeader className="pb-2">
          <CardTitle className="text-base">{concept.name}</CardTitle>
        </CardHeader>
        <CardContent>
          {concept.description && (
            <p className="mb-2 text-xs text-muted-foreground line-clamp-2">
              {concept.description}
            </p>
          )}
          <p className="text-xs text-muted-foreground">
            {concept.note_count} note{concept.note_count !== 1 ? "s" : ""}
          </p>
        </CardContent>
      </Card>
    </Link>
  );
}
