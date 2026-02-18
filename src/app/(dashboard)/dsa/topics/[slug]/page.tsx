import { notFound } from "next/navigation";
import Link from "next/link";
import { ArrowLeft, Plus } from "lucide-react";
import { Button } from "@/components/ui/button";
import { QuestionList } from "@/components/dsa/question-list";
import { getTopicBySlug, getQuestionsByTopic } from "@/lib/queries/dsa";

export default async function TopicQuestionsPage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  const { slug } = await params;
  const topic = await getTopicBySlug(slug);
  if (!topic) notFound();

  const questions = await getQuestionsByTopic(topic.id);

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div className="flex items-center gap-3">
          <Button variant="ghost" size="icon" asChild>
            <Link href="/dsa">
              <ArrowLeft className="h-4 w-4" />
            </Link>
          </Button>
          <div>
            <h2 className="text-2xl font-bold tracking-tight">{topic.name}</h2>
            {topic.description && (
              <p className="text-muted-foreground">{topic.description}</p>
            )}
          </div>
        </div>
        <Button asChild>
          <Link href={`/dsa/questions/new?topic=${topic.id}`}>
            <Plus className="mr-2 h-4 w-4" />
            Add Question
          </Link>
        </Button>
      </div>

      <QuestionList questions={questions} />
    </div>
  );
}
