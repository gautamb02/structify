import { Badge } from "@/components/ui/badge";
import { Card, CardContent, CardHeader } from "@/components/ui/card";
import type { CodeSnippet } from "@/types/lld";

interface CodeSnippetDisplayProps {
  snippets: CodeSnippet[];
}

export function CodeSnippetDisplay({ snippets }: CodeSnippetDisplayProps) {
  if (snippets.length === 0) return null;

  return (
    <div className="space-y-3">
      {snippets.map((snippet, index) => (
        <Card key={index}>
          <CardHeader className="flex flex-row items-center gap-2 space-y-0 pb-2 pt-3 px-4">
            <Badge variant="secondary" className="text-xs">
              {snippet.language}
            </Badge>
            {snippet.label && (
              <span className="text-sm text-muted-foreground">
                {snippet.label}
              </span>
            )}
          </CardHeader>
          <CardContent className="px-4 pb-3">
            <pre className="overflow-x-auto rounded-md bg-muted p-4 text-sm">
              <code>{snippet.code}</code>
            </pre>
          </CardContent>
        </Card>
      ))}
    </div>
  );
}
