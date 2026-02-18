"use client";

import { useState } from "react";
import Link from "next/link";
import { ExternalLink } from "lucide-react";
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "@/components/ui/table";
import { Badge } from "@/components/ui/badge";
import { Input } from "@/components/ui/input";
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import { DifficultyBadge } from "./difficulty-badge";
import { SolvedToggle } from "./solved-toggle";
import { EmptyState } from "@/components/shared/empty-state";
import type { DsaQuestionWithTopic } from "@/types/dsa";

interface QuestionListProps {
  questions: DsaQuestionWithTopic[];
  showTopic?: boolean;
}

export function QuestionList({
  questions,
  showTopic = false,
}: QuestionListProps) {
  const [search, setSearch] = useState("");
  const [difficultyFilter, setDifficultyFilter] = useState<string>("all");
  const [statusFilter, setStatusFilter] = useState<string>("all");

  const filtered = questions.filter((q) => {
    const matchesSearch = q.title
      .toLowerCase()
      .includes(search.toLowerCase());
    const matchesDifficulty =
      difficultyFilter === "all" || q.difficulty === difficultyFilter;
    const matchesStatus =
      statusFilter === "all" ||
      (statusFilter === "solved" && q.is_solved) ||
      (statusFilter === "unsolved" && !q.is_solved);
    return matchesSearch && matchesDifficulty && matchesStatus;
  });

  if (questions.length === 0) {
    return (
      <EmptyState
        title="No questions yet"
        description="Add your first question to get started."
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
        <Select value={difficultyFilter} onValueChange={setDifficultyFilter}>
          <SelectTrigger className="w-[140px]">
            <SelectValue placeholder="Difficulty" />
          </SelectTrigger>
          <SelectContent>
            <SelectItem value="all">All</SelectItem>
            <SelectItem value="Easy">Easy</SelectItem>
            <SelectItem value="Medium">Medium</SelectItem>
            <SelectItem value="Hard">Hard</SelectItem>
          </SelectContent>
        </Select>
        <Select value={statusFilter} onValueChange={setStatusFilter}>
          <SelectTrigger className="w-[140px]">
            <SelectValue placeholder="Status" />
          </SelectTrigger>
          <SelectContent>
            <SelectItem value="all">All</SelectItem>
            <SelectItem value="solved">Solved</SelectItem>
            <SelectItem value="unsolved">Unsolved</SelectItem>
          </SelectContent>
        </Select>
      </div>

      <div className="rounded-md border">
        <Table>
          <TableHeader>
            <TableRow>
              <TableHead className="w-10"></TableHead>
              <TableHead>Title</TableHead>
              {showTopic && <TableHead className="hidden sm:table-cell">Topic</TableHead>}
              <TableHead>Difficulty</TableHead>
              <TableHead className="hidden md:table-cell">Platform</TableHead>
              <TableHead className="hidden md:table-cell">Tags</TableHead>
              <TableHead className="text-right">Revisions</TableHead>
            </TableRow>
          </TableHeader>
          <TableBody>
            {filtered.map((q) => (
              <TableRow key={q.id}>
                <TableCell>
                  <SolvedToggle questionId={q.id} isSolved={q.is_solved} />
                </TableCell>
                <TableCell>
                  <Link
                    href={`/dsa/questions/${q.id}`}
                    className="font-medium hover:underline"
                  >
                    {q.title}
                  </Link>
                </TableCell>
                {showTopic && (
                  <TableCell className="hidden sm:table-cell">
                    <Link
                      href={`/dsa/topics/${q.dsa_topics.slug}`}
                      className="text-muted-foreground hover:text-foreground"
                    >
                      {q.dsa_topics.name}
                    </Link>
                  </TableCell>
                )}
                <TableCell>
                  <DifficultyBadge difficulty={q.difficulty} />
                </TableCell>
                <TableCell className="hidden md:table-cell">
                  {q.platform && (
                    <div className="flex items-center gap-1">
                      <span className="text-sm">{q.platform}</span>
                      {q.platform_link && (
                        <a
                          href={q.platform_link}
                          target="_blank"
                          rel="noopener noreferrer"
                          className="text-muted-foreground hover:text-foreground"
                        >
                          <ExternalLink className="h-3 w-3" />
                        </a>
                      )}
                    </div>
                  )}
                </TableCell>
                <TableCell className="hidden md:table-cell">
                  <div className="flex flex-wrap gap-1">
                    {q.tags.slice(0, 3).map((tag) => (
                      <Badge key={tag} variant="outline" className="text-xs">
                        {tag}
                      </Badge>
                    ))}
                    {q.tags.length > 3 && (
                      <Badge variant="outline" className="text-xs">
                        +{q.tags.length - 3}
                      </Badge>
                    )}
                  </div>
                </TableCell>
                <TableCell className="text-right">
                  {q.revision_count}
                </TableCell>
              </TableRow>
            ))}
            {filtered.length === 0 && (
              <TableRow>
                <TableCell
                  colSpan={showTopic ? 7 : 6}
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
