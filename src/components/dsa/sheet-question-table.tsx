"use client";

import { useState } from "react";
import { ExternalLink, Search } from "lucide-react";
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
import {
  Accordion,
  AccordionContent,
  AccordionItem,
  AccordionTrigger,
} from "@/components/ui/accordion";
import { DifficultyBadge } from "./difficulty-badge";
import type { TopicWithCounts } from "@/data/dsa";
import type { StaticDsaQuestion } from "@/data/dsa/questions";

interface SheetQuestionTableProps {
  topics: TopicWithCounts[];
  questions: StaticDsaQuestion[];
}

export function SheetQuestionTable({
  topics,
  questions,
}: SheetQuestionTableProps) {
  const [search, setSearch] = useState("");
  const [difficultyFilter, setDifficultyFilter] = useState<string>("all");
  const [topicFilter, setTopicFilter] = useState<string>("all");

  const filtered = questions.filter((q) => {
    const matchesSearch = q.title
      .toLowerCase()
      .includes(search.toLowerCase());
    const matchesDifficulty =
      difficultyFilter === "all" || q.difficulty === difficultyFilter;
    const matchesTopic =
      topicFilter === "all" || q.topicSlug === topicFilter;
    return matchesSearch && matchesDifficulty && matchesTopic;
  });

  // Group filtered questions by topic
  const groupedByTopic = topics
    .map((topic) => ({
      topic,
      questions: filtered.filter((q) => q.topicSlug === topic.slug),
    }))
    .filter((group) => group.questions.length > 0);

  return (
    <div className="space-y-4">
      {/* Filters */}
      <div className="flex flex-col gap-2 sm:flex-row">
        <div className="relative sm:max-w-xs">
          <Search className="absolute left-2.5 top-2.5 h-4 w-4 text-muted-foreground" />
          <Input
            placeholder="Search questions..."
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            className="pl-8"
          />
        </div>
        <Select value={difficultyFilter} onValueChange={setDifficultyFilter}>
          <SelectTrigger className="w-[140px]">
            <SelectValue placeholder="Difficulty" />
          </SelectTrigger>
          <SelectContent>
            <SelectItem value="all">All Levels</SelectItem>
            <SelectItem value="Easy">Easy</SelectItem>
            <SelectItem value="Medium">Medium</SelectItem>
            <SelectItem value="Hard">Hard</SelectItem>
          </SelectContent>
        </Select>
        <Select value={topicFilter} onValueChange={setTopicFilter}>
          <SelectTrigger className="w-[200px]">
            <SelectValue placeholder="Topic" />
          </SelectTrigger>
          <SelectContent>
            <SelectItem value="all">All Topics</SelectItem>
            {topics.map((t) => (
              <SelectItem key={t.slug} value={t.slug}>
                {t.name} ({t.totalQuestions})
              </SelectItem>
            ))}
          </SelectContent>
        </Select>
        <span className="flex items-center text-sm text-muted-foreground">
          {filtered.length} questions
        </span>
      </div>

      {/* Accordion grouped by topic */}
      <Accordion type="multiple" defaultValue={topics.map((t) => t.slug)} className="space-y-2">
        {groupedByTopic.map(({ topic, questions: topicQuestions }) => (
          <AccordionItem
            key={topic.slug}
            value={topic.slug}
            className="rounded-md border"
          >
            <AccordionTrigger className="px-4 hover:no-underline">
              <div className="flex items-center gap-3">
                <span className="font-semibold">{topic.name}</span>
                <span className="text-sm text-muted-foreground">
                  ({topicQuestions.length})
                </span>
                <div className="hidden items-center gap-1 sm:flex">
                  {topicQuestions.filter((q) => q.difficulty === "Easy").length > 0 && (
                    <Badge variant="secondary" className="bg-green-500/10 text-green-600 dark:text-green-400 text-xs px-1.5">
                      {topicQuestions.filter((q) => q.difficulty === "Easy").length}E
                    </Badge>
                  )}
                  {topicQuestions.filter((q) => q.difficulty === "Medium").length > 0 && (
                    <Badge variant="secondary" className="bg-yellow-500/10 text-yellow-600 dark:text-yellow-400 text-xs px-1.5">
                      {topicQuestions.filter((q) => q.difficulty === "Medium").length}M
                    </Badge>
                  )}
                  {topicQuestions.filter((q) => q.difficulty === "Hard").length > 0 && (
                    <Badge variant="secondary" className="bg-red-500/10 text-red-600 dark:text-red-400 text-xs px-1.5">
                      {topicQuestions.filter((q) => q.difficulty === "Hard").length}H
                    </Badge>
                  )}
                </div>
              </div>
            </AccordionTrigger>
            <AccordionContent className="px-0 pb-0">
              <Table>
                <TableHeader>
                  <TableRow>
                    <TableHead className="w-10 text-center">#</TableHead>
                    <TableHead>Title</TableHead>
                    <TableHead>Difficulty</TableHead>
                    <TableHead className="hidden md:table-cell">Platform</TableHead>
                    <TableHead className="hidden lg:table-cell">Tags</TableHead>
                    <TableHead className="hidden xl:table-cell">Approach</TableHead>
                  </TableRow>
                </TableHeader>
                <TableBody>
                  {topicQuestions.map((q, idx) => (
                    <TableRow key={`${q.topicSlug}-${q.title}-${idx}`}>
                      <TableCell className="text-center text-muted-foreground text-xs">
                        {idx + 1}
                      </TableCell>
                      <TableCell>
                        <a
                          href={q.platformLink}
                          target="_blank"
                          rel="noopener noreferrer"
                          className="font-medium hover:underline hover:text-primary"
                        >
                          {q.title}
                        </a>
                      </TableCell>
                      <TableCell>
                        <DifficultyBadge difficulty={q.difficulty} />
                      </TableCell>
                      <TableCell className="hidden md:table-cell">
                        <div className="flex items-center gap-1">
                          <span className="text-sm">{q.platform}</span>
                          <a
                            href={q.platformLink}
                            target="_blank"
                            rel="noopener noreferrer"
                            className="text-muted-foreground hover:text-foreground"
                          >
                            <ExternalLink className="h-3 w-3" />
                          </a>
                        </div>
                      </TableCell>
                      <TableCell className="hidden lg:table-cell">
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
                      <TableCell className="hidden xl:table-cell max-w-xs">
                        <p className="text-xs text-muted-foreground line-clamp-2">
                          {q.notes}
                        </p>
                      </TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            </AccordionContent>
          </AccordionItem>
        ))}
      </Accordion>

      {filtered.length === 0 && (
        <div className="py-12 text-center text-muted-foreground">
          No questions match your filters.
        </div>
      )}
    </div>
  );
}
