"use client";

import { useTransition } from "react";
import { ListPlus } from "lucide-react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
} from "@/components/ui/dropdown-menu";
import { addToPlaylist } from "@/lib/actions/dsa";
import type { DsaPlaylist } from "@/types/dsa";

interface AddToPlaylistProps {
  questionId: string;
  playlists: DsaPlaylist[];
}

export function AddToPlaylist({ questionId, playlists }: AddToPlaylistProps) {
  const [isPending, startTransition] = useTransition();

  const handleAdd = (playlistId: string) => {
    startTransition(async () => {
      const result = await addToPlaylist(playlistId, questionId);
      if (result.success) {
        toast.success("Added to playlist!");
      } else {
        toast.error(result.error);
      }
    });
  };

  if (playlists.length === 0) return null;

  return (
    <DropdownMenu>
      <DropdownMenuTrigger asChild>
        <Button variant="outline" size="sm" disabled={isPending}>
          <ListPlus className="mr-1 h-4 w-4" />
          Add to Playlist
        </Button>
      </DropdownMenuTrigger>
      <DropdownMenuContent>
        {playlists.map((p) => (
          <DropdownMenuItem key={p.id} onClick={() => handleAdd(p.id)}>
            {p.name}
          </DropdownMenuItem>
        ))}
      </DropdownMenuContent>
    </DropdownMenu>
  );
}
