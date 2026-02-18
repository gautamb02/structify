"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";
import { Switch } from "@/components/ui/switch";
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import { Badge } from "@/components/ui/badge";
import { X } from "lucide-react";
import { createQuestion, updateQuestion } from "@/lib/actions/dsa";
import { DIFFICULTIES, PLATFORMS } from "@/lib/constants";
import type { DsaTopic, DsaQuestion } from "@/types/dsa";

interface QuestionFormProps {
  topics: DsaTopic[];
  defaultTopicId?: string;
  question?: DsaQuestion;
}

export function QuestionForm({
  topics,
  defaultTopicId,
  question,
}: QuestionFormProps) {
  const router = useRouter();
  const [isPending, startTransition] = useTransition();

  const [topicId, setTopicId] = useState(
    question?.topic_id ?? defaultTopicId ?? ""
  );
  const [title, setTitle] = useState(question?.title ?? "");
  const [difficulty, setDifficulty] = useState<string>(
    question?.difficulty ?? "Medium"
  );
  const [platform, setPlatform] = useState(question?.platform ?? "");
  const [platformLink, setPlatformLink] = useState(
    question?.platform_link ?? ""
  );
  const [tags, setTags] = useState<string[]>(question?.tags ?? []);
  const [tagInput, setTagInput] = useState("");
  const [notes, setNotes] = useState(question?.notes ?? "");
  const [isSolved, setIsSolved] = useState(question?.is_solved ?? false);

  const addTag = () => {
    const trimmed = tagInput.trim();
    if (trimmed && !tags.includes(trimmed)) {
      setTags([...tags, trimmed]);
      setTagInput("");
    }
  };

  const removeTag = (tag: string) => {
    setTags(tags.filter((t) => t !== tag));
  };

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();

    const data = {
      topic_id: topicId,
      title,
      difficulty,
      platform: platform || undefined,
      platform_link: platformLink || undefined,
      tags,
      notes: notes || undefined,
      is_solved: isSolved,
    };

    startTransition(async () => {
      const result = question
        ? await updateQuestion(question.id, data)
        : await createQuestion(data);

      if (result.success) {
        toast.success(
          question ? "Question updated!" : "Question created!"
        );
        router.push(
          question ? `/dsa/questions/${question.id}` : "/dsa"
        );
      } else {
        toast.error(result.error);
      }
    });
  };

  return (
    <form onSubmit={handleSubmit} className="space-y-6">
      <div className="grid gap-4 sm:grid-cols-2">
        <div className="space-y-2">
          <Label htmlFor="topic">Topic</Label>
          <Select value={topicId} onValueChange={setTopicId}>
            <SelectTrigger id="topic">
              <SelectValue placeholder="Select a topic" />
            </SelectTrigger>
            <SelectContent>
              {topics.map((t) => (
                <SelectItem key={t.id} value={t.id}>
                  {t.name}
                </SelectItem>
              ))}
            </SelectContent>
          </Select>
        </div>

        <div className="space-y-2">
          <Label htmlFor="difficulty">Difficulty</Label>
          <Select value={difficulty} onValueChange={setDifficulty}>
            <SelectTrigger id="difficulty">
              <SelectValue />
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
      </div>

      <div className="space-y-2">
        <Label htmlFor="title">Title</Label>
        <Input
          id="title"
          value={title}
          onChange={(e) => setTitle(e.target.value)}
          placeholder="Two Sum"
          required
        />
      </div>

      <div className="grid gap-4 sm:grid-cols-2">
        <div className="space-y-2">
          <Label htmlFor="platform">Platform</Label>
          <Select value={platform} onValueChange={setPlatform}>
            <SelectTrigger id="platform">
              <SelectValue placeholder="Select platform" />
            </SelectTrigger>
            <SelectContent>
              {PLATFORMS.map((p) => (
                <SelectItem key={p} value={p}>
                  {p}
                </SelectItem>
              ))}
            </SelectContent>
          </Select>
        </div>

        <div className="space-y-2">
          <Label htmlFor="platformLink">Problem Link</Label>
          <Input
            id="platformLink"
            value={platformLink}
            onChange={(e) => setPlatformLink(e.target.value)}
            placeholder="https://leetcode.com/problems/..."
            type="url"
          />
        </div>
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
                  onClick={() => removeTag(tag)}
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
          placeholder="Your approach, key insights, time complexity..."
          rows={6}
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
