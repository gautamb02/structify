"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";
import { CheckCircle2, Circle, Pencil, Trash2 } from "lucide-react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Badge } from "@/components/ui/badge";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Separator } from "@/components/ui/separator";
import { DifficultyBadge } from "@/components/dsa/difficulty-badge";
import { CodeSnippetDisplay } from "@/components/shared/code-snippet-display";
import { DiagramUploader } from "@/components/shared/diagram-uploader";
import { DiagramGallery } from "@/components/shared/diagram-gallery";
import { ConfirmDialog } from "@/components/shared/confirm-dialog";
import { deleteLldQuestion, toggleLldQuestionSolved } from "@/lib/actions/lld";
import type { LldQuestion, LldAttachment } from "@/types/lld";

const QUESTION_TYPE_LABELS: Record<string, string> = {
  machine_coding: "Machine Coding",
  interview_problem: "Interview Problem",
  practice: "Practice",
};

interface LldQuestionDetailProps {
  question: LldQuestion;
  attachments: LldAttachment[];
  signedUrls: Record<string, string>;
  userId: string;
}

export function LldQuestionDetail({
  question,
  attachments,
  signedUrls,
  userId,
}: LldQuestionDetailProps) {
  const router = useRouter();
  const [showDelete, setShowDelete] = useState(false);
  const [isDeleting, startDeleteTransition] = useTransition();
  const [, startToggleTransition] = useTransition();

  const handleDelete = () => {
    startDeleteTransition(async () => {
      const result = await deleteLldQuestion(question.id);
      if (result.success) {
        toast.success("Question deleted");
        router.push("/lld/questions");
      } else {
        toast.error(result.error);
      }
    });
  };

  const handleToggleSolved = () => {
    startToggleTransition(async () => {
      const result = await toggleLldQuestionSolved(
        question.id,
        !question.is_solved
      );
      if (!result.success) toast.error(result.error);
    });
  };

  return (
    <>
      <Card>
        <CardHeader>
          <div className="flex items-start justify-between">
            <div className="flex items-start gap-3">
              <Button
                variant="ghost"
                size="icon"
                onClick={handleToggleSolved}
                className={
                  question.is_solved
                    ? "text-green-600 dark:text-green-400"
                    : ""
                }
              >
                {question.is_solved ? (
                  <CheckCircle2 className="h-5 w-5" />
                ) : (
                  <Circle className="h-5 w-5" />
                )}
              </Button>
              <div>
                <CardTitle className="text-xl">{question.title}</CardTitle>
                <div className="mt-2 flex flex-wrap items-center gap-2">
                  {question.difficulty && (
                    <DifficultyBadge difficulty={question.difficulty} />
                  )}
                  {question.question_type && (
                    <Badge variant="outline">
                      {QUESTION_TYPE_LABELS[question.question_type]}
                    </Badge>
                  )}
                  {question.tags.map((tag) => (
                    <Badge key={tag} variant="outline" className="text-xs">
                      {tag}
                    </Badge>
                  ))}
                </div>
              </div>
            </div>
            <div className="flex gap-1">
              <Button variant="ghost" size="icon" asChild>
                <Link href={`/lld/questions/${question.id}/edit`}>
                  <Pencil className="h-4 w-4" />
                </Link>
              </Button>
              <Button
                variant="ghost"
                size="icon"
                onClick={() => setShowDelete(true)}
              >
                <Trash2 className="h-4 w-4 text-destructive" />
              </Button>
            </div>
          </div>
        </CardHeader>
        <CardContent className="space-y-6">
          {question.description && (
            <div>
              <h3 className="mb-2 text-sm font-medium">Description</h3>
              <p className="whitespace-pre-wrap text-sm text-muted-foreground">
                {question.description}
              </p>
            </div>
          )}

          {question.notes && (
            <>
              <Separator />
              <div>
                <h3 className="mb-2 text-sm font-medium">Notes</h3>
                <p className="whitespace-pre-wrap text-sm text-muted-foreground">
                  {question.notes}
                </p>
              </div>
            </>
          )}

          {question.code_snippets.length > 0 && (
            <>
              <Separator />
              <div>
                <h3 className="mb-3 text-sm font-medium">Code Snippets</h3>
                <CodeSnippetDisplay snippets={question.code_snippets} />
              </div>
            </>
          )}

          <Separator />
          <div>
            <h3 className="mb-3 text-sm font-medium">Diagrams</h3>
            <DiagramGallery
              attachments={attachments}
              module="lld"
              signedUrls={signedUrls}
            />
            <div className="mt-4">
              <DiagramUploader
                bucket="lld-diagrams"
                module="lld"
                attachableType="question"
                attachableId={question.id}
                userId={userId}
              />
            </div>
          </div>
        </CardContent>
      </Card>

      <ConfirmDialog
        open={showDelete}
        onOpenChange={setShowDelete}
        title="Delete question?"
        description="This will permanently delete this question and all its diagrams."
        onConfirm={handleDelete}
        loading={isDeleting}
      />
    </>
  );
}
