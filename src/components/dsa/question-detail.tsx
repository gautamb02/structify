"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";
import {
  ExternalLink,
  Pencil,
  Trash2,
} from "lucide-react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Badge } from "@/components/ui/badge";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Separator } from "@/components/ui/separator";
import { DifficultyBadge } from "./difficulty-badge";
import { SolvedToggle } from "./solved-toggle";
import { RevisionTracker } from "./revision-tracker";
import { ConfirmDialog } from "@/components/shared/confirm-dialog";
import { deleteQuestion } from "@/lib/actions/dsa";
import type { DsaQuestionWithTopic } from "@/types/dsa";

export function QuestionDetail({
  question,
}: {
  question: DsaQuestionWithTopic;
}) {
  const router = useRouter();
  const [showDelete, setShowDelete] = useState(false);
  const [isDeleting, startTransition] = useTransition();

  const handleDelete = () => {
    startTransition(async () => {
      const result = await deleteQuestion(question.id);
      if (result.success) {
        toast.success("Question deleted");
        router.push(`/dsa/topics/${question.dsa_topics.slug}`);
      } else {
        toast.error(result.error);
      }
    });
  };

  return (
    <>
      <Card>
        <CardHeader>
          <div className="flex items-start justify-between">
            <div className="flex items-start gap-3">
              <SolvedToggle
                questionId={question.id}
                isSolved={question.is_solved}
              />
              <div>
                <CardTitle className="text-xl">{question.title}</CardTitle>
                <div className="mt-2 flex flex-wrap items-center gap-2">
                  <DifficultyBadge difficulty={question.difficulty} />
                  <Link
                    href={`/dsa/topics/${question.dsa_topics.slug}`}
                    className="text-sm text-muted-foreground hover:text-foreground"
                  >
                    {question.dsa_topics.name}
                  </Link>
                  {question.platform && (
                    <span className="text-sm text-muted-foreground">
                      {question.platform}
                    </span>
                  )}
                  {question.platform_link && (
                    <a
                      href={question.platform_link}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex items-center gap-1 text-sm text-primary hover:underline"
                    >
                      Open <ExternalLink className="h-3 w-3" />
                    </a>
                  )}
                </div>
              </div>
            </div>
            <div className="flex gap-1">
              <Button variant="ghost" size="icon" asChild>
                <Link href={`/dsa/questions/${question.id}/edit`}>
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
        <CardContent className="space-y-4">
          {question.tags.length > 0 && (
            <div className="flex flex-wrap gap-1">
              {question.tags.map((tag) => (
                <Badge key={tag} variant="outline">
                  {tag}
                </Badge>
              ))}
            </div>
          )}

          <RevisionTracker
            questionId={question.id}
            revisionCount={question.revision_count}
            lastRevisedAt={question.last_revised_at}
          />

          {question.notes && (
            <>
              <Separator />
              <div>
                <h3 className="mb-2 text-sm font-medium">Notes</h3>
                <div className="whitespace-pre-wrap text-sm text-muted-foreground">
                  {question.notes}
                </div>
              </div>
            </>
          )}
        </CardContent>
      </Card>

      <ConfirmDialog
        open={showDelete}
        onOpenChange={setShowDelete}
        title="Delete question?"
        description="This will permanently delete this question and remove it from any playlists."
        onConfirm={handleDelete}
        loading={isDeleting}
      />
    </>
  );
}
