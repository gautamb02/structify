"use client";

import { Plus, Trash2 } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import { Card, CardContent, CardHeader } from "@/components/ui/card";
import type { CodeSnippet } from "@/types/lld";

const LANGUAGES = [
  "java",
  "python",
  "javascript",
  "typescript",
  "cpp",
  "go",
  "rust",
  "csharp",
  "kotlin",
  "sql",
  "pseudocode",
  "other",
];

interface CodeSnippetEditorProps {
  snippets: CodeSnippet[];
  onChange: (snippets: CodeSnippet[]) => void;
}

export function CodeSnippetEditor({
  snippets,
  onChange,
}: CodeSnippetEditorProps) {
  const addSnippet = () => {
    onChange([...snippets, { language: "java", code: "", label: "" }]);
  };

  const updateSnippet = (
    index: number,
    field: keyof CodeSnippet,
    value: string
  ) => {
    const updated = [...snippets];
    updated[index] = { ...updated[index], [field]: value };
    onChange(updated);
  };

  const removeSnippet = (index: number) => {
    onChange(snippets.filter((_, i) => i !== index));
  };

  return (
    <div className="space-y-3">
      {snippets.map((snippet, index) => (
        <Card key={index}>
          <CardHeader className="flex flex-row items-center justify-between space-y-0 pb-2 pt-3 px-4">
            <div className="flex items-center gap-2">
              <Select
                value={snippet.language}
                onValueChange={(val) => updateSnippet(index, "language", val)}
              >
                <SelectTrigger className="w-[130px] h-8">
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  {LANGUAGES.map((lang) => (
                    <SelectItem key={lang} value={lang}>
                      {lang}
                    </SelectItem>
                  ))}
                </SelectContent>
              </Select>
              <Input
                value={snippet.label}
                onChange={(e) => updateSnippet(index, "label", e.target.value)}
                placeholder="Label (optional)"
                className="h-8 w-48"
              />
            </div>
            <Button
              type="button"
              variant="ghost"
              size="icon"
              onClick={() => removeSnippet(index)}
              className="h-8 w-8"
            >
              <Trash2 className="h-4 w-4 text-destructive" />
            </Button>
          </CardHeader>
          <CardContent className="px-4 pb-3">
            <Textarea
              value={snippet.code}
              onChange={(e) => updateSnippet(index, "code", e.target.value)}
              placeholder="Paste your code here..."
              rows={8}
              className="font-mono text-sm"
            />
          </CardContent>
        </Card>
      ))}

      <Button type="button" variant="outline" size="sm" onClick={addSnippet}>
        <Plus className="mr-1 h-4 w-4" />
        Add Code Snippet
      </Button>
    </div>
  );
}
