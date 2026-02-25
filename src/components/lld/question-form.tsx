"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { toast } from "sonner";
import { X } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";
import { Switch } from "@/components/ui/switch";
import { Badge } from "@/components/ui/badge";
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import { CodeSnippetEditor } from "@/components/shared/code-snippet-editor";
import { createLldQuestion, updateLldQuestion } from "@/lib/actions/lld";
import { DIFFICULTIES, LLD_QUESTION_TYPES } from "@/lib/constants";
import type { LldQuestion, CodeSnippet } from "@/types/lld";

const QUESTION_TYPE_LABELS: Record<string, string> = {
  machine_coding: "Machine Coding",
  interview_problem: "Interview Problem",
  practice: "Practice",
};

interface LldQuestionFormProps {
  question?: LldQuestion;
}

export function LldQuestionForm({ question }: LldQuestionFormProps) {
  const router = useRouter();
  const [isPending, startTransition] = useTransition();

  const [title, setTitle] = useState(question?.title ?? "");
  const [description, setDescription] = useState(question?.description ?? "");
  const [difficulty, setDifficulty] = useState(question?.difficulty ?? "");
  const [questionType, setQuestionType] = useState(
    question?.question_type ?? ""
  );
  const [tags, setTags] = useState<string[]>(question?.tags ?? []);
  const [tagInput, setTagInput] = useState("");
  const [notes, setNotes] = useState(question?.notes ?? "");
  const [codeSnippets, setCodeSnippets] = useState<CodeSnippet[]>(
    question?.code_snippets ?? []
  );
  const [isSolved, setIsSolved] = useState(question?.is_solved ?? false);

  const addTag = () => {
    const trimmed = tagInput.trim();
    if (trimmed && !tags.includes(trimmed)) {
      setTags([...tags, trimmed]);
      setTagInput("");
    }
  };

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();

    const data = {
      title,
      description: description || undefined,
      difficulty: difficulty || undefined,
      question_type: questionType || undefined,
      tags,
      notes: notes || undefined,
      code_snippets: codeSnippets.filter((s) => s.code.trim()),
      is_solved: isSolved,
    };

    startTransition(async () => {
      const result = question
        ? await updateLldQuestion(question.id, data)
        : await createLldQuestion(data);

      if (result.success) {
        toast.success(question ? "Question updated!" : "Question created!");
        if (!question && result.data) {
          router.push(`/lld/questions/${result.data.id}`);
        } else if (question) {
          router.push(`/lld/questions/${question.id}`);
        }
      } else {
        toast.error(result.error);
      }
    });
  };

  return (
    <form onSubmit={handleSubmit} className="space-y-6">
      <div className="space-y-2">
        <Label htmlFor="title">Title</Label>
        <Input
          id="title"
          value={title}
          onChange={(e) => setTitle(e.target.value)}
          placeholder="Design a Parking Lot"
          required
        />
      </div>

      <div className="grid gap-4 sm:grid-cols-2">
        <div className="space-y-2">
          <Label htmlFor="difficulty">Difficulty</Label>
          <Select value={difficulty} onValueChange={setDifficulty}>
            <SelectTrigger id="difficulty">
              <SelectValue placeholder="Select difficulty" />
            </SelectTrigger>
            <SelectContent>
              {DIFFICULTIES.map((d) => (
                <SelectItem key={d} value={d}>
                  {d}
                </SelectItem>
              ))}
            </SelectContent>
          </Select>
        </div>

        <div className="space-y-2">
          <Label htmlFor="questionType">Type</Label>
          <Select value={questionType} onValueChange={setQuestionType}>
            <SelectTrigger id="questionType">
              <SelectValue placeholder="Select type" />
            </SelectTrigger>
            <SelectContent>
              {LLD_QUESTION_TYPES.map((t) => (
                <SelectItem key={t} value={t}>
                  {QUESTION_TYPE_LABELS[t]}
                </SelectItem>
              ))}
            </SelectContent>
          </Select>
        </div>
      </div>

      <div className="space-y-2">
        <Label htmlFor="description">Description</Label>
        <Textarea
          id="description"
          value={description}
          onChange={(e) => setDescription(e.target.value)}
          placeholder="Problem statement..."
          rows={4}
        />
      </div>

      <div className="space-y-2">
        <Label>Tags</Label>
        <div className="flex gap-2">
          <Input
            value={tagInput}
            onChange={(e) => setTagInput(e.target.value)}
            placeholder="Add a tag..."
            onKeyDown={(e) => {
              if (e.key === "Enter") {
                e.preventDefault();
                addTag();
              }
            }}
          />
          <Button type="button" variant="outline" onClick={addTag}>
            Add
          </Button>
        </div>
        {tags.length > 0 && (
          <div className="flex flex-wrap gap-1 pt-1">
            {tags.map((tag) => (
              <Badge key={tag} variant="secondary">
                {tag}
                <button
                  type="button"
                  onClick={() => setTags(tags.filter((t) => t !== tag))}
                  className="ml-1"
                >
                  <X className="h-3 w-3" />
                </button>
              </Badge>
            ))}
          </div>
        )}
      </div>

      <div className="space-y-2">
        <Label htmlFor="notes">Notes</Label>
        <Textarea
          id="notes"
          value={notes}
          onChange={(e) => setNotes(e.target.value)}
          placeholder="Your approach, design decisions..."
          rows={4}
        />
      </div>

      <div className="space-y-2">
        <Label>Code Snippets</Label>
        <CodeSnippetEditor snippets={codeSnippets} onChange={setCodeSnippets} />
      </div>

      <div className="flex items-center gap-2">
        <Switch checked={isSolved} onCheckedChange={setIsSolved} id="solved" />
        <Label htmlFor="solved">Solved</Label>
      </div>

      <div className="flex gap-2">
        <Button type="submit" disabled={isPending}>
          {isPending
            ? "Saving..."
            : question
              ? "Update Question"
              : "Create Question"}
        </Button>
        <Button type="button" variant="outline" onClick={() => router.back()}>
          Cancel
        </Button>
      </div>
    </form>
  );
}
