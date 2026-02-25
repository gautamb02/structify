import Link from "next/link";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import type { TopicWithNoteCount } from "@/types/hld";

export function TopicCard({ topic }: { topic: TopicWithNoteCount }) {
  return (
    <Link href={`/hld/topics/${topic.slug}`}>
      <Card className="transition-colors hover:bg-muted/50">
        <CardHeader className="pb-2">
          <CardTitle className="text-base">{topic.name}</CardTitle>
        </CardHeader>
        <CardContent>
          {topic.description && (
            <p className="mb-2 text-xs text-muted-foreground line-clamp-2">
              {topic.description}
            </p>
          )}
          <p className="text-xs text-muted-foreground">
            {topic.note_count} note{topic.note_count !== 1 ? "s" : ""}
          </p>
        </CardContent>
      </Card>
    </Link>
  );
}
