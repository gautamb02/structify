"use client";

import { useState, useTransition } from "react";
import Link from "next/link";
import { CheckCircle2, Circle } from "lucide-react";
import { toast } from "sonner";
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "@/components/ui/table";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { DifficultyBadge } from "@/components/dsa/difficulty-badge";
import { EmptyState } from "@/components/shared/empty-state";
import { toggleHldQuestionSolved } from "@/lib/actions/hld";
import type { HldQuestion } from "@/types/hld";

function SolvedCell({
  questionId,
  isSolved,
}: {
  questionId: string;
  isSolved: boolean;
}) {
  const [, startTransition] = useTransition();

  return (
    <Button
      variant="ghost"
      size="icon"
      className={isSolved ? "text-green-600 dark:text-green-400" : ""}
      onClick={() => {
        startTransition(async () => {
          const result = await toggleHldQuestionSolved(questionId, !isSolved);
          if (!result.success) toast.error(result.error);
        });
      }}
    >
      {isSolved ? (
        <CheckCircle2 className="h-5 w-5" />
      ) : (
        <Circle className="h-5 w-5" />
      )}
    </Button>
  );
}

export function HldQuestionList({
  questions,
}: {
  questions: HldQuestion[];
}) {
  const [search, setSearch] = useState("");

  const filtered = questions.filter((q) =>
    q.title.toLowerCase().includes(search.toLowerCase())
  );

  if (questions.length === 0) {
    return (
      <EmptyState
        title="No questions yet"
        description="Add your first HLD question to get started."
      />
    );
  }

  return (
    <div className="space-y-4">
      <Input
        placeholder="Search questions..."
        value={search}
        onChange={(e) => setSearch(e.target.value)}
        className="max-w-xs"
      />

      <div className="rounded-md border">
        <Table>
          <TableHeader>
            <TableRow>
              <TableHead className="w-10"></TableHead>
              <TableHead>Title</TableHead>
              <TableHead>Difficulty</TableHead>
              <TableHead className="hidden md:table-cell">Tags</TableHead>
            </TableRow>
          </TableHeader>
          <TableBody>
            {filtered.map((q) => (
              <TableRow key={q.id}>
                <TableCell>
                  <SolvedCell questionId={q.id} isSolved={q.is_solved} />
                </TableCell>
                <TableCell>
                  <Link
                    href={`/hld/questions/${q.id}`}
                    className="font-medium hover:underline"
                  >
                    {q.title}
                  </Link>
                </TableCell>
                <TableCell>
                  {q.difficulty && (
                    <DifficultyBadge difficulty={q.difficulty} />
                  )}
                </TableCell>
                <TableCell className="hidden md:table-cell">
                  <div className="flex flex-wrap gap-1">
                    {q.tags.slice(0, 3).map((tag) => (
                      <Badge key={tag} variant="outline" className="text-xs">
                        {tag}
                      </Badge>
                    ))}
                  </div>
                </TableCell>
              </TableRow>
            ))}
            {filtered.length === 0 && (
              <TableRow>
                <TableCell
                  colSpan={4}
                  className="text-center text-muted-foreground"
                >
                  No questions match your search.
                </TableCell>
              </TableRow>
            )}
          </TableBody>
        </Table>
      </div>
    </div>
  );
}
