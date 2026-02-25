"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";
import { Pencil, Trash2 } from "lucide-react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Badge } from "@/components/ui/badge";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Separator } from "@/components/ui/separator";
import { MarkdownRenderer } from "@/components/shared/markdown-renderer";
import { CodeSnippetDisplay } from "@/components/shared/code-snippet-display";
import { DiagramUploader } from "@/components/shared/diagram-uploader";
import { DiagramGallery } from "@/components/shared/diagram-gallery";
import { ConfirmDialog } from "@/components/shared/confirm-dialog";
import { deleteConceptNote } from "@/lib/actions/lld";
import type { LldConceptNoteWithConcept, LldAttachment } from "@/types/lld";

interface ConceptNoteDetailProps {
  note: LldConceptNoteWithConcept;
  attachments: LldAttachment[];
  signedUrls: Record<string, string>;
  userId: string;
}

export function ConceptNoteDetail({
  note,
  attachments,
  signedUrls,
  userId,
}: ConceptNoteDetailProps) {
  const router = useRouter();
  const [showDelete, setShowDelete] = useState(false);
  const [isDeleting, startTransition] = useTransition();

  const handleDelete = () => {
    startTransition(async () => {
      const result = await deleteConceptNote(note.id);
      if (result.success) {
        toast.success("Note deleted");
        router.push(`/lld/concepts/${note.lld_concepts.slug}`);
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
            <div>
              <CardTitle className="text-xl">{note.title}</CardTitle>
              <div className="mt-2 flex flex-wrap items-center gap-2">
                <Link
                  href={`/lld/concepts/${note.lld_concepts.slug}`}
                  className="text-sm text-muted-foreground hover:text-foreground"
                >
                  {note.lld_concepts.name}
                </Link>
                {note.tags.map((tag) => (
                  <Badge key={tag} variant="outline" className="text-xs">
                    {tag}
                  </Badge>
                ))}
              </div>
            </div>
            <div className="flex gap-1">
              <Button variant="ghost" size="icon" asChild>
                <Link
                  href={`/lld/concepts/${note.lld_concepts.slug}/notes/${note.id}/edit`}
                >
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
          {note.content && (
            <div>
              <MarkdownRenderer content={note.content} />
            </div>
          )}

          {note.code_snippets.length > 0 && (
            <>
              <Separator />
              <div>
                <h3 className="mb-3 text-sm font-medium">Code Snippets</h3>
                <CodeSnippetDisplay snippets={note.code_snippets} />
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
                attachableType="concept_note"
                attachableId={note.id}
                userId={userId}
              />
            </div>
          </div>
        </CardContent>
      </Card>

      <ConfirmDialog
        open={showDelete}
        onOpenChange={setShowDelete}
        title="Delete note?"
        description="This will permanently delete this note and all its diagrams."
        onConfirm={handleDelete}
        loading={isDeleting}
      />
    </>
  );
}
