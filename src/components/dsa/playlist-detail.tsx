"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";
import { Pencil, Trash2, X } from "lucide-react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "@/components/ui/table";
import { DifficultyBadge } from "./difficulty-badge";
import { SolvedToggle } from "./solved-toggle";
import { ConfirmDialog } from "@/components/shared/confirm-dialog";
import { EmptyState } from "@/components/shared/empty-state";
import {
  deletePlaylist,
  removeFromPlaylist,
} from "@/lib/actions/dsa";
import type { DsaPlaylistWithItems } from "@/types/dsa";

export function PlaylistDetail({
  playlist,
}: {
  playlist: DsaPlaylistWithItems;
}) {
  const router = useRouter();
  const [showDelete, setShowDelete] = useState(false);
  const [isDeleting, startDelete] = useTransition();
  const [, startRemove] = useTransition();

  const handleDelete = () => {
    startDelete(async () => {
      const result = await deletePlaylist(playlist.id);
      if (result.success) {
        toast.success("Playlist deleted");
        router.push("/dsa/playlists");
      } else {
        toast.error(result.error);
      }
    });
  };

  const handleRemoveItem = (questionId: string) => {
    startRemove(async () => {
      const result = await removeFromPlaylist(playlist.id, questionId);
      if (result.success) {
        toast.success("Removed from playlist");
      } else {
        toast.error(result.error);
      }
    });
  };

  return (
    <>
      <Card>
        <CardHeader>
          <div className="flex items-start justify-between">
            <div>
              <CardTitle>{playlist.name}</CardTitle>
              {playlist.description && (
                <p className="mt-1 text-sm text-muted-foreground">
                  {playlist.description}
                </p>
              )}
              <p className="mt-1 text-xs text-muted-foreground">
                {playlist.dsa_playlist_items.length} question
                {playlist.dsa_playlist_items.length !== 1 ? "s" : ""}
              </p>
            </div>
            <div className="flex gap-1">
              <Button variant="ghost" size="icon" asChild>
                <Link href={`/dsa/playlists/${playlist.id}/edit`}>
                  <Pencil className="h-4 w-4" />
                </Link>
              </Button>
              <Button
                variant="ghost"
                size="icon"
                onClick={() => setShowDelete(true)}
              >
                <Trash2 className="h-4 w-4 text-destructive" />
              </Button>
            </div>
          </div>
        </CardHeader>
        <CardContent>
          {playlist.dsa_playlist_items.length === 0 ? (
            <EmptyState
              title="No questions in this playlist"
              description="Add questions from their detail pages."
            />
          ) : (
            <div className="rounded-md border">
              <Table>
                <TableHeader>
                  <TableRow>
                    <TableHead className="w-10"></TableHead>
                    <TableHead>#</TableHead>
                    <TableHead>Title</TableHead>
                    <TableHead>Topic</TableHead>
                    <TableHead>Difficulty</TableHead>
                    <TableHead className="w-10"></TableHead>
                  </TableRow>
                </TableHeader>
                <TableBody>
                  {playlist.dsa_playlist_items.map((item, index) => {
                    const q = item.dsa_questions;
                    if (!q) return null;
                    return (
                      <TableRow key={item.id}>
                        <TableCell>
                          <SolvedToggle
                            questionId={q.id}
                            isSolved={q.is_solved}
                          />
                        </TableCell>
                        <TableCell className="text-muted-foreground">
                          {index + 1}
                        </TableCell>
                        <TableCell>
                          <Link
                            href={`/dsa/questions/${q.id}`}
                            className="font-medium hover:underline"
                          >
                            {q.title}
                          </Link>
                        </TableCell>
                        <TableCell className="text-muted-foreground">
                          {q.dsa_topics.name}
                        </TableCell>
                        <TableCell>
                          <DifficultyBadge difficulty={q.difficulty} />
                        </TableCell>
                        <TableCell>
                          <Button
                            variant="ghost"
                            size="icon"
                            onClick={() => handleRemoveItem(q.id)}
                          >
                            <X className="h-4 w-4 text-muted-foreground" />
                          </Button>
                        </TableCell>
                      </TableRow>
                    );
                  })}
                </TableBody>
              </Table>
            </div>
          )}
        </CardContent>
      </Card>

      <ConfirmDialog
        open={showDelete}
        onOpenChange={setShowDelete}
        title="Delete playlist?"
        description="This will permanently delete this playlist. The questions themselves won't be affected."
        onConfirm={handleDelete}
        loading={isDeleting}
      />
    </>
  );
}
