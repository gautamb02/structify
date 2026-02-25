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
import { CodeSnippetEditor } from "@/components/shared/code-snippet-editor";
import { createConceptNote, updateConceptNote } from "@/lib/actions/lld";
import type { LldConceptNote, CodeSnippet } from "@/types/lld";

interface ConceptNoteFormProps {
  conceptId: string;
  conceptSlug: string;
  note?: LldConceptNote;
}

export function ConceptNoteForm({
  conceptId,
  conceptSlug,
  note,
}: ConceptNoteFormProps) {
  const router = useRouter();
  const [isPending, startTransition] = useTransition();

  const [title, setTitle] = useState(note?.title ?? "");
  const [content, setContent] = useState(note?.content ?? "");
  const [codeSnippets, setCodeSnippets] = useState<CodeSnippet[]>(
    note?.code_snippets ?? []
  );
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
      concept_id: conceptId,
      title,
      content: content || undefined,
      code_snippets: codeSnippets.filter((s) => s.code.trim()),
      tags,
    };

    startTransition(async () => {
      const result = note
        ? await updateConceptNote(note.id, data)
        : await createConceptNote(data);

      if (result.success) {
        toast.success(note ? "Note updated!" : "Note created!");
        if (!note && result.data) {
          router.push(
            `/lld/concepts/${conceptSlug}/notes/${result.data.id}`
          );
        } else if (note) {
          router.push(`/lld/concepts/${conceptSlug}/notes/${note.id}`);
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
          placeholder="Single Responsibility Principle"
          required
        />
      </div>

      <div className="space-y-2">
        <Label>Content</Label>
        <MarkdownEditor value={content} onChange={setContent} />
      </div>

      <div className="space-y-2">
        <Label>Code Snippets</Label>
        <CodeSnippetEditor snippets={codeSnippets} onChange={setCodeSnippets} />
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
