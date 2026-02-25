import Link from "next/link";
import { ArrowLeft, Plus } from "lucide-react";
import { Button } from "@/components/ui/button";
import { HldQuestionList } from "@/components/hld/question-list";
import { getQuestions } from "@/lib/queries/hld";

export default async function HldQuestionsPage() {
  const questions = await getQuestions();

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div className="flex items-center gap-3">
          <Button variant="ghost" size="icon" asChild>
            <Link href="/hld">
              <ArrowLeft className="h-4 w-4" />
            </Link>
          </Button>
          <div>
            <h2 className="text-2xl font-bold tracking-tight">
              HLD Questions
            </h2>
            <p className="text-muted-foreground">
              {questions.length} question{questions.length !== 1 ? "s" : ""}
            </p>
          </div>
        </div>
        <Button asChild>
          <Link href="/hld/questions/new">
            <Plus className="mr-2 h-4 w-4" />
            Add Question
          </Link>
        </Button>
      </div>

      <HldQuestionList questions={questions} />
    </div>
  );
}
