"use client";

import { useTransition } from "react";
import { CheckCircle2, Circle } from "lucide-react";
import { Button } from "@/components/ui/button";
import { toggleSolved } from "@/lib/actions/dsa";
import { toast } from "sonner";
import { cn } from "@/lib/utils";

interface SolvedToggleProps {
  questionId: string;
  isSolved: boolean;
}

export function SolvedToggle({ questionId, isSolved }: SolvedToggleProps) {
  const [isPending, startTransition] = useTransition();

  const handleToggle = () => {
    startTransition(async () => {
      const result = await toggleSolved(questionId, !isSolved);
      if (!result.success) {
        toast.error(result.error);
      }
    });
  };

  return (
    <Button
      variant="ghost"
      size="icon"
      onClick={handleToggle}
      disabled={isPending}
      className={cn(isSolved && "text-green-600 dark:text-green-400")}
    >
      {isSolved ? (
        <CheckCircle2 className="h-5 w-5" />
      ) : (
        <Circle className="h-5 w-5" />
      )}
      <span className="sr-only">
        {isSolved ? "Mark unsolved" : "Mark solved"}
      </span>
    </Button>
  );
}
