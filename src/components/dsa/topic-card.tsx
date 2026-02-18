import Link from "next/link";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Progress } from "@/components/ui/progress";
import type { TopicWithProgress } from "@/types/dsa";

export function TopicCard({ topic }: { topic: TopicWithProgress }) {
  const progress =
    topic.total_questions > 0
      ? Math.round((topic.solved_count / topic.total_questions) * 100)
      : 0;

  return (
    <Link href={`/dsa/topics/${topic.slug}`}>
      <Card className="transition-colors hover:bg-muted/50">
        <CardHeader className="pb-2">
          <CardTitle className="text-base">{topic.name}</CardTitle>
        </CardHeader>
        <CardContent>
          {topic.description && (
            <p className="mb-3 text-xs text-muted-foreground line-clamp-2">
              {topic.description}
            </p>
          )}
          <div className="space-y-1">
            <div className="flex justify-between text-xs text-muted-foreground">
              <span>
                {topic.solved_count}/{topic.total_questions} solved
              </span>
              {topic.total_questions > 0 && <span>{progress}%</span>}
            </div>
            <Progress value={progress} className="h-1.5" />
          </div>
        </CardContent>
      </Card>
    </Link>
  );
}
