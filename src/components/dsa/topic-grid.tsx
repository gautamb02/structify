import { TopicCard } from "./topic-card";
import type { TopicWithProgress } from "@/types/dsa";

export function TopicGrid({ topics }: { topics: TopicWithProgress[] }) {
  return (
    <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4">
      {topics.map((topic) => (
        <TopicCard key={topic.id} topic={topic} />
      ))}
    </div>
  );
}
