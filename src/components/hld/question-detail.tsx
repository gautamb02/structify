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
import {
  Accordion,
  AccordionContent,
  AccordionItem,
  AccordionTrigger,
} from "@/components/ui/accordion";
import { DifficultyBadge } from "@/components/dsa/difficulty-badge";
import { MarkdownRenderer } from "@/components/shared/markdown-renderer";
import { DiagramUploader } from "@/components/shared/diagram-uploader";
import { DiagramGallery } from "@/components/shared/diagram-gallery";
import { ConfirmDialog } from "@/components/shared/confirm-dialog";
import { deleteHldQuestion, toggleHldQuestionSolved } from "@/lib/actions/hld";
import { HLD_TEMPLATE_SECTIONS } from "@/lib/constants";
import type { HldQuestion, HldAttachment, AnswerTemplate } from "@/types/hld";

interface HldQuestionDetailProps {
  question: HldQuestion;
  attachments: HldAttachment[];
  signedUrls: Record<string, string>;
  userId: string;
}

export function HldQuestionDetail({
  question,
  attachments,
  signedUrls,
  userId,
}: HldQuestionDetailProps) {
  const router = useRouter();
  const [showDelete, setShowDelete] = useState(false);
  const [isDeleting, startDeleteTransition] = useTransition();
  const [, startToggleTransition] = useTransition();

  const handleDelete = () => {
    startDeleteTransition(async () => {
      const result = await deleteHldQuestion(question.id);
      if (result.success) {
        toast.success("Question deleted");
        router.push("/hld/questions");
      } else {
        toast.error(result.error);
      }
    });
  };

  const handleToggleSolved = () => {
    startToggleTransition(async () => {
      const result = await toggleHldQuestionSolved(
        question.id,
        !question.is_solved
      );
      if (!result.success) toast.error(result.error);
    });
  };

  const filledSections = HLD_TEMPLATE_SECTIONS.filter(
    (s) => question.answer_template[s.key as keyof AnswerTemplate]?.trim()
  );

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
                <Link href={`/hld/questions/${question.id}/edit`}>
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
          {filledSections.length > 0 && (
            <div>
              <h3 className="mb-3 text-sm font-medium">
                Answer Template ({filledSections.length}/
                {HLD_TEMPLATE_SECTIONS.length} sections)
              </h3>
              <Accordion
                type="multiple"
                defaultValue={filledSections.map((s) => s.key)}
                className="w-full"
              >
                {filledSections.map((section) => (
                  <AccordionItem key={section.key} value={section.key}>
                    <AccordionTrigger className="text-sm">
                      {section.label}
                    </AccordionTrigger>
                    <AccordionContent>
                      <MarkdownRenderer
                        content={
                          question.answer_template[
                            section.key as keyof AnswerTemplate
                          ]
                        }
                      />
                    </AccordionContent>
                  </AccordionItem>
                ))}
              </Accordion>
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

          <Separator />
          <div>
            <h3 className="mb-3 text-sm font-medium">Diagrams</h3>
            <DiagramGallery
              attachments={attachments}
              module="hld"
              signedUrls={signedUrls}
            />
            <div className="mt-4">
              <DiagramUploader
                bucket="hld-diagrams"
                module="hld"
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
