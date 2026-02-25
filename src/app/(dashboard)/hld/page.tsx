import Link from "next/link";
import { Plus } from "lucide-react";
import { Button } from "@/components/ui/button";
import { TopicCard } from "@/components/hld/topic-card";
import { getTopicsWithNoteCount } from "@/lib/queries/hld";

export default async function HldPage() {
  const topics = await getTopicsWithNoteCount();

  const totalNotes = topics.reduce((s, t) => s + t.note_count, 0);

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h2 className="text-2xl font-bold tracking-tight">HLD Module</h2>
          <p className="text-muted-foreground">
            {totalNotes} note{totalNotes !== 1 ? "s" : ""} across{" "}
            {topics.length} topics
          </p>
        </div>
        <div className="flex gap-2">
          <Button variant="outline" asChild>
            <Link href="/hld/questions">Questions</Link>
          </Button>
          <Button asChild>
            <Link href="/hld/questions/new">
              <Plus className="mr-2 h-4 w-4" />
              Add Question
            </Link>
          </Button>
        </div>
      </div>

      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
        {topics.map((topic) => (
          <TopicCard key={topic.id} topic={topic} />
        ))}
      </div>
    </div>
  );
}
