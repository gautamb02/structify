"use client";

import { useTransition } from "react";
import { RotateCcw } from "lucide-react";
import { Button } from "@/components/ui/button";
import { incrementRevision } from "@/lib/actions/dsa";
import { toast } from "sonner";

interface RevisionTrackerProps {
  questionId: string;
  revisionCount: number;
  lastRevisedAt: string | null;
}

export function RevisionTracker({
  questionId,
  revisionCount,
  lastRevisedAt,
}: RevisionTrackerProps) {
  const [isPending, startTransition] = useTransition();

  const handleRevision = () => {
    startTransition(async () => {
      const result = await incrementRevision(questionId);
      if (result.success) {
        toast.success("Revision recorded!");
      } else {
        toast.error(result.error);
      }
    });
  };

  return (
    <div className="flex items-center gap-2">
      <Button
        variant="outline"
        size="sm"
        onClick={handleRevision}
        disabled={isPending}
      >
        <RotateCcw className="mr-1 h-3 w-3" />
        Revise ({revisionCount})
      </Button>
      {lastRevisedAt && (
        <span className="text-xs text-muted-foreground">
          Last: {new Date(lastRevisedAt).toLocaleDateString()}
        </span>
      )}
    </div>
  );
}
