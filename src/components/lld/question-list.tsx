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
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import { DifficultyBadge } from "@/components/dsa/difficulty-badge";
import { EmptyState } from "@/components/shared/empty-state";
import { toggleLldQuestionSolved } from "@/lib/actions/lld";
import type { LldQuestion } from "@/types/lld";

const TYPE_LABELS: Record<string, string> = {
  machine_coding: "Machine Coding",
  interview_problem: "Interview",
  practice: "Practice",
};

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
          const result = await toggleLldQuestionSolved(questionId, !isSolved);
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

export function LldQuestionList({
  questions,
}: {
  questions: LldQuestion[];
}) {
  const [search, setSearch] = useState("");
  const [typeFilter, setTypeFilter] = useState<string>("all");

  const filtered = questions.filter((q) => {
    const matchesSearch = q.title
      .toLowerCase()
      .includes(search.toLowerCase());
    const matchesType =
      typeFilter === "all" || q.question_type === typeFilter;
    return matchesSearch && matchesType;
  });

  if (questions.length === 0) {
    return (
      <EmptyState
        title="No questions yet"
        description="Add your first LLD question to get started."
      />
    );
  }

  return (
    <div className="space-y-4">
      <div className="flex flex-col gap-2 sm:flex-row">
        <Input
          placeholder="Search questions..."
          value={search}
          onChange={(e) => setSearch(e.target.value)}
          className="sm:max-w-xs"
        />
        <Select value={typeFilter} onValueChange={setTypeFilter}>
          <SelectTrigger className="w-[160px]">
            <SelectValue placeholder="Type" />
          </SelectTrigger>
          <SelectContent>
            <SelectItem value="all">All Types</SelectItem>
            <SelectItem value="machine_coding">Machine Coding</SelectItem>
            <SelectItem value="interview_problem">Interview</SelectItem>
            <SelectItem value="practice">Practice</SelectItem>
          </SelectContent>
        </Select>
      </div>

      <div className="rounded-md border">
        <Table>
          <TableHeader>
            <TableRow>
              <TableHead className="w-10"></TableHead>
              <TableHead>Title</TableHead>
              <TableHead>Difficulty</TableHead>
              <TableHead className="hidden sm:table-cell">Type</TableHead>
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
                    href={`/lld/questions/${q.id}`}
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
                <TableCell className="hidden sm:table-cell">
                  {q.question_type && (
                    <Badge variant="outline" className="text-xs">
                      {TYPE_LABELS[q.question_type]}
                    </Badge>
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
                  colSpan={5}
                  className="text-center text-muted-foreground"
                >
                  No questions match your filters.
                </TableCell>
              </TableRow>
            )}
          </TableBody>
        </Table>
      </div>
    </div>
  );
}
