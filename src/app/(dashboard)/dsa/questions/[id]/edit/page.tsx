import { notFound } from "next/navigation";
import Link from "next/link";
import { ArrowLeft } from "lucide-react";
import { Button } from "@/components/ui/button";
import { QuestionForm } from "@/components/dsa/question-form";
import { getQuestionById, getTopics } from "@/lib/queries/dsa";

export default async function EditQuestionPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;
  const [question, topics] = await Promise.all([
    getQuestionById(id),
    getTopics(),
  ]);

  if (!question) notFound();

  return (
    <div className="mx-auto max-w-2xl space-y-6">
      <div className="flex items-center gap-3">
        <Button variant="ghost" size="icon" asChild>
          <Link href={`/dsa/questions/${id}`}>
            <ArrowLeft className="h-4 w-4" />
          </Link>
        </Button>
        <h2 className="text-2xl font-bold tracking-tight">Edit Question</h2>
      </div>

      <QuestionForm topics={topics} question={question} />
    </div>
  );
}
