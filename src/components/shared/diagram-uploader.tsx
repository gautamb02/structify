"use client";

import { useCallback, useState, useTransition } from "react";
import { Upload, Loader2 } from "lucide-react";
import { toast } from "sonner";
import { createClient } from "@/lib/supabase/client";
import { createAttachment } from "@/lib/actions/lld";
import { cn } from "@/lib/utils";

const ACCEPTED_TYPES = [
  "image/png",
  "image/jpeg",
  "image/svg+xml",
  "image/webp",
  "application/pdf",
];
const MAX_SIZE_MB = 5;

interface DiagramUploaderProps {
  bucket: "lld-diagrams" | "hld-diagrams";
  module: "lld" | "hld";
  attachableType: "concept_note" | "question";
  attachableId: string;
  userId: string;
}

export function DiagramUploader({
  bucket,
  module,
  attachableType,
  attachableId,
  userId,
}: DiagramUploaderProps) {
  const [isDragOver, setIsDragOver] = useState(false);
  const [isPending, startTransition] = useTransition();

  const uploadFile = useCallback(
    (file: File) => {
      if (!ACCEPTED_TYPES.includes(file.type)) {
        toast.error("Unsupported file type. Use PNG, JPEG, SVG, WebP, or PDF.");
        return;
      }
      if (file.size > MAX_SIZE_MB * 1024 * 1024) {
        toast.error(`File must be smaller than ${MAX_SIZE_MB}MB.`);
        return;
      }

      startTransition(async () => {
        const supabase = createClient();
        const filePath = `${userId}/${attachableType}/${attachableId}/${Date.now()}_${file.name}`;

        const { error: uploadError } = await supabase.storage
          .from(bucket)
          .upload(filePath, file);

        if (uploadError) {
          toast.error(`Upload failed: ${uploadError.message}`);
          return;
        }

        const result = await createAttachment({
          module,
          attachableType,
          attachableId,
          fileName: file.name,
          filePath,
          fileSize: file.size,
          mimeType: file.type,
        });

        if (result.success) {
          toast.success("Diagram uploaded!");
        } else {
          toast.error(result.error);
        }
      });
    },
    [bucket, module, attachableType, attachableId, userId]
  );

  const handleDrop = useCallback(
    (e: React.DragEvent) => {
      e.preventDefault();
      setIsDragOver(false);
      const file = e.dataTransfer.files[0];
      if (file) uploadFile(file);
    },
    [uploadFile]
  );

  const handleFileInput = useCallback(
    (e: React.ChangeEvent<HTMLInputElement>) => {
      const file = e.target.files?.[0];
      if (file) uploadFile(file);
      e.target.value = "";
    },
    [uploadFile]
  );

  return (
    <label
      className={cn(
        "flex cursor-pointer flex-col items-center justify-center rounded-lg border-2 border-dashed p-6 transition-colors",
        isDragOver
          ? "border-primary bg-primary/5"
          : "border-muted-foreground/25 hover:border-muted-foreground/50",
        isPending && "pointer-events-none opacity-50"
      )}
      onDragOver={(e) => {
        e.preventDefault();
        setIsDragOver(true);
      }}
      onDragLeave={() => setIsDragOver(false)}
      onDrop={handleDrop}
    >
      {isPending ? (
        <Loader2 className="h-8 w-8 animate-spin text-muted-foreground" />
      ) : (
        <Upload className="h-8 w-8 text-muted-foreground" />
      )}
      <p className="mt-2 text-sm text-muted-foreground">
        {isPending
          ? "Uploading..."
          : "Drop a diagram here or click to upload"}
      </p>
      <p className="mt-1 text-xs text-muted-foreground">
        PNG, JPEG, SVG, WebP, PDF up to {MAX_SIZE_MB}MB
      </p>
      <input
        type="file"
        accept={ACCEPTED_TYPES.join(",")}
        onChange={handleFileInput}
        className="hidden"
        disabled={isPending}
      />
    </label>
  );
}
