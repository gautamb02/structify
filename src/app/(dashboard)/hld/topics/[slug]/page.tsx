import { notFound } from "next/navigation";
import Link from "next/link";
import { ArrowLeft, Plus, FileText } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { EmptyState } from "@/components/shared/empty-state";
import { getTopicBySlug, getNotesByTopic } from "@/lib/queries/hld";

export default async function TopicNotesPage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  const { slug } = await params;
  const topic = await getTopicBySlug(slug);
  if (!topic) notFound();

  const notes = await getNotesByTopic(topic.id);

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div className="flex items-center gap-3">
          <Button variant="ghost" size="icon" asChild>
            <Link href="/hld">
              <ArrowLeft className="h-4 w-4" />
            </Link>
          </Button>
          <div>
            <h2 className="text-2xl font-bold tracking-tight">
              {topic.name}
            </h2>
            {topic.description && (
              <p className="text-muted-foreground">{topic.description}</p>
            )}
          </div>
        </div>
        <Button asChild>
          <Link href={`/hld/topics/${slug}/notes/new`}>
            <Plus className="mr-2 h-4 w-4" />
            Add Note
          </Link>
        </Button>
      </div>

      {notes.length === 0 ? (
        <EmptyState
          icon={<FileText className="h-10 w-10" />}
          title="No notes yet"
          description="Start adding notes for this topic."
          action={
            <Button asChild>
              <Link href={`/hld/topics/${slug}/notes/new`}>Add Note</Link>
            </Button>
          }
        />
      ) : (
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {notes.map((note) => (
            <Link
              key={note.id}
              href={`/hld/topics/${slug}/notes/${note.id}`}
            >
              <Card className="transition-colors hover:bg-muted/50">
                <CardHeader className="pb-2">
                  <CardTitle className="text-base">{note.title}</CardTitle>
                </CardHeader>
                <CardContent>
                  {note.tags.length > 0 && (
                    <div className="mb-2 flex flex-wrap gap-1">
                      {note.tags.map((tag) => (
                        <Badge
                          key={tag}
                          variant="outline"
                          className="text-xs"
                        >
                          {tag}
                        </Badge>
                      ))}
                    </div>
                  )}
                  <p className="text-xs text-muted-foreground">
                    {new Date(note.updated_at).toLocaleDateString()}
                  </p>
                </CardContent>
              </Card>
            </Link>
          ))}
        </div>
      )}
    </div>
  );
}
