"use client";

import { useState, useTransition } from "react";
import Image from "next/image";
import { Trash2, FileText } from "lucide-react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { ConfirmDialog } from "./confirm-dialog";
import { deleteAttachment } from "@/lib/actions/lld";
import type { LldAttachment } from "@/types/lld";

interface DiagramGalleryProps {
  attachments: LldAttachment[];
  module: "lld" | "hld";
  signedUrls: Record<string, string>;
}

export function DiagramGallery({
  attachments,
  module,
  signedUrls,
}: DiagramGalleryProps) {
  const [deleteTarget, setDeleteTarget] = useState<LldAttachment | null>(null);
  const [isDeleting, startTransition] = useTransition();

  const handleDelete = () => {
    if (!deleteTarget) return;
    startTransition(async () => {
      const result = await deleteAttachment({
        module,
        attachmentId: deleteTarget.id,
        filePath: deleteTarget.file_path,
      });
      if (result.success) {
        toast.success("Diagram deleted");
      } else {
        toast.error(result.error);
      }
      setDeleteTarget(null);
    });
  };

  if (attachments.length === 0) return null;

  return (
    <>
      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
        {attachments.map((attachment) => {
          const url = signedUrls[attachment.id];
          const isImage = attachment.mime_type?.startsWith("image/");

          return (
            <div
              key={attachment.id}
              className="group relative overflow-hidden rounded-lg border"
            >
              {isImage && url ? (
                <div className="relative aspect-video">
                  <Image
                    src={url}
                    alt={attachment.file_name}
                    fill
                    className="object-cover"
                    unoptimized
                  />
                </div>
              ) : (
                <div className="flex aspect-video items-center justify-center bg-muted">
                  <FileText className="h-10 w-10 text-muted-foreground" />
                </div>
              )}
              <div className="flex items-center justify-between px-3 py-2">
                <span className="truncate text-xs text-muted-foreground">
                  {attachment.file_name}
                </span>
                <Button
                  variant="ghost"
                  size="icon"
                  className="h-7 w-7 opacity-0 group-hover:opacity-100 transition-opacity"
                  onClick={() => setDeleteTarget(attachment)}
                >
                  <Trash2 className="h-3 w-3 text-destructive" />
                </Button>
              </div>
            </div>
          );
        })}
      </div>

      <ConfirmDialog
        open={!!deleteTarget}
        onOpenChange={(open) => !open && setDeleteTarget(null)}
        title="Delete diagram?"
        description="This will permanently delete this diagram."
        onConfirm={handleDelete}
        loading={isDeleting}
      />
    </>
  );
}
