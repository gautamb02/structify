"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Badge } from "@/components/ui/badge";
import { X } from "lucide-react";
import { MarkdownEditor } from "@/components/shared/markdown-editor";
import {
  createHldConceptNote,
  updateHldConceptNote,
} from "@/lib/actions/hld";
import type { HldConceptNote } from "@/types/hld";

interface HldConceptNoteFormProps {
  topicId: string;
  topicSlug: string;
  note?: HldConceptNote;
}

export function HldConceptNoteForm({
  topicId,
  topicSlug,
  note,
}: HldConceptNoteFormProps) {
  const router = useRouter();
  const [isPending, startTransition] = useTransition();

  const [title, setTitle] = useState(note?.title ?? "");
  const [content, setContent] = useState(note?.content ?? "");
  const [tags, setTags] = useState<string[]>(note?.tags ?? []);
  const [tagInput, setTagInput] = useState("");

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
      topic_id: topicId,
      title,
      content: content || undefined,
      tags,
    };

    startTransition(async () => {
      const result = note
        ? await updateHldConceptNote(note.id, data)
        : await createHldConceptNote(data);

      if (result.success) {
        toast.success(note ? "Note updated!" : "Note created!");
        if (!note && result.data) {
          router.push(`/hld/topics/${topicSlug}/notes/${result.data.id}`);
        } else if (note) {
          router.push(`/hld/topics/${topicSlug}/notes/${note.id}`);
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
          placeholder="Horizontal vs Vertical Scaling"
          required
        />
      </div>

      <div className="space-y-2">
        <Label>Content</Label>
        <MarkdownEditor value={content} onChange={setContent} />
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

      <div className="flex gap-2">
        <Button type="submit" disabled={isPending}>
          {isPending ? "Saving..." : note ? "Update Note" : "Create Note"}
        </Button>
        <Button type="button" variant="outline" onClick={() => router.back()}>
          Cancel
        </Button>
      </div>
    </form>
  );
}
