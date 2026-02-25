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
import {
  Accordion,
  AccordionContent,
  AccordionItem,
  AccordionTrigger,
} from "@/components/ui/accordion";
import { MarkdownEditor } from "@/components/shared/markdown-editor";
import { createHldQuestion, updateHldQuestion } from "@/lib/actions/hld";
import { DIFFICULTIES, HLD_TEMPLATE_SECTIONS } from "@/lib/constants";
import type { HldQuestion, AnswerTemplate } from "@/types/hld";

const DEFAULT_TEMPLATE: AnswerTemplate = {
  requirements: "",
  capacity_estimation: "",
  api_design: "",
  database_design: "",
  high_level_design: "",
  detailed_design: "",
  scalability: "",
  monitoring: "",
};

interface HldQuestionFormProps {
  question?: HldQuestion;
}

export function HldQuestionForm({ question }: HldQuestionFormProps) {
  const router = useRouter();
  const [isPending, startTransition] = useTransition();

  const [title, setTitle] = useState(question?.title ?? "");
  const [difficulty, setDifficulty] = useState(question?.difficulty ?? "");
  const [tags, setTags] = useState<string[]>(question?.tags ?? []);
  const [tagInput, setTagInput] = useState("");
  const [notes, setNotes] = useState(question?.notes ?? "");
  const [answerTemplate, setAnswerTemplate] = useState<AnswerTemplate>(
    question?.answer_template ?? DEFAULT_TEMPLATE
  );
  const [isSolved, setIsSolved] = useState(question?.is_solved ?? false);

  const addTag = () => {
    const trimmed = tagInput.trim();
    if (trimmed && !tags.includes(trimmed)) {
      setTags([...tags, trimmed]);
      setTagInput("");
    }
  };

  const updateSection = (key: string, value: string) => {
    setAnswerTemplate((prev) => ({ ...prev, [key]: value }));
  };

  const filledSections = HLD_TEMPLATE_SECTIONS.filter(
    (s) => answerTemplate[s.key as keyof AnswerTemplate]?.trim()
  ).length;

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();

    const data = {
      title,
      difficulty: difficulty || undefined,
      tags,
      answer_template: answerTemplate,
      notes: notes || undefined,
      is_solved: isSolved,
    };

    startTransition(async () => {
      const result = question
        ? await updateHldQuestion(question.id, data)
        : await createHldQuestion(data);

      if (result.success) {
        toast.success(question ? "Question updated!" : "Question created!");
        if (!question && result.data) {
          router.push(`/hld/questions/${result.data.id}`);
        } else if (question) {
          router.push(`/hld/questions/${question.id}`);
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
          placeholder="Design a URL Shortener"
          required
        />
      </div>

      <div className="space-y-2">
        <Label htmlFor="difficulty">Difficulty</Label>
        <Select value={difficulty} onValueChange={setDifficulty}>
          <SelectTrigger id="difficulty" className="w-[200px]">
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
        <Label>
          Answer Template{" "}
          <span className="text-muted-foreground">
            ({filledSections}/{HLD_TEMPLATE_SECTIONS.length} sections)
          </span>
        </Label>
        <Accordion type="multiple" className="w-full">
          {HLD_TEMPLATE_SECTIONS.map((section) => (
            <AccordionItem key={section.key} value={section.key}>
              <AccordionTrigger className="text-sm">
                <span className="flex items-center gap-2">
                  {section.label}
                  {answerTemplate[
                    section.key as keyof AnswerTemplate
                  ]?.trim() && (
                    <span className="h-2 w-2 rounded-full bg-green-500" />
                  )}
                </span>
              </AccordionTrigger>
              <AccordionContent>
                <MarkdownEditor
                  value={
                    answerTemplate[section.key as keyof AnswerTemplate] ?? ""
                  }
                  onChange={(val) => updateSection(section.key, val)}
                />
              </AccordionContent>
            </AccordionItem>
          ))}
        </Accordion>
      </div>

      <div className="space-y-2">
        <Label htmlFor="notes">Notes</Label>
        <Textarea
          id="notes"
          value={notes}
          onChange={(e) => setNotes(e.target.value)}
          placeholder="Key takeaways, common follow-up questions..."
          rows={4}
        />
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
