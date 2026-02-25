import Link from "next/link";
import { Plus, BookOpen } from "lucide-react";
import { Button } from "@/components/ui/button";
import { TopicGrid } from "@/components/dsa/topic-grid";
import { getTopicsWithProgress } from "@/lib/queries/dsa";

export default async function DsaPage() {
  const topics = await getTopicsWithProgress();

  const totalQuestions = topics.reduce((s, t) => s + t.total_questions, 0);
  const totalSolved = topics.reduce((s, t) => s + t.solved_count, 0);

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h2 className="text-2xl font-bold tracking-tight">DSA Module</h2>
          <p className="text-muted-foreground">
            {totalSolved}/{totalQuestions} questions solved across{" "}
            {topics.length} topics
          </p>
        </div>
        <div className="flex gap-2">
          <Button variant="outline" asChild>
            <Link href="/dsa/sheet">
              <BookOpen className="mr-2 h-4 w-4" />
              Striver&apos;s Sheet
            </Link>
          </Button>
          <Button asChild>
            <Link href="/dsa/questions/new">
              <Plus className="mr-2 h-4 w-4" />
              Add Question
            </Link>
          </Button>
        </div>
      </div>

      <TopicGrid topics={topics} />
    </div>
  );
}
