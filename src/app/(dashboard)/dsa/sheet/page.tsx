import Link from "next/link";
import { ArrowLeft, BookOpen } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Badge } from "@/components/ui/badge";
import { SheetQuestionTable } from "@/components/dsa/sheet-question-table";
import {
  getStaticTopicsWithCounts,
  getTotalQuestionCount,
  getDifficultyBreakdown,
  DSA_QUESTIONS,
} from "@/data/dsa";

export default function StriverSheetPage() {
  const topics = getStaticTopicsWithCounts();
  const total = getTotalQuestionCount();
  const { easy, medium, hard } = getDifficultyBreakdown();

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
            <div className="flex items-center gap-2">
              <BookOpen className="h-5 w-5 text-primary" />
              <h2 className="text-2xl font-bold tracking-tight">
                Striver&apos;s A2Z DSA Sheet
              </h2>
            </div>
            <div className="mt-1 flex items-center gap-2">
              <span className="text-sm text-muted-foreground">
                {total} questions across {topics.length} topics
              </span>
              <Badge variant="secondary" className="bg-green-500/10 text-green-600 dark:text-green-400">
                {easy} Easy
              </Badge>
              <Badge variant="secondary" className="bg-yellow-500/10 text-yellow-600 dark:text-yellow-400">
                {medium} Medium
              </Badge>
              <Badge variant="secondary" className="bg-red-500/10 text-red-600 dark:text-red-400">
                {hard} Hard
              </Badge>
            </div>
          </div>
        </div>
      </div>

      <SheetQuestionTable topics={topics} questions={DSA_QUESTIONS} />
    </div>
  );
}
