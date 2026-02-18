"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";
import { createPlaylist, updatePlaylist } from "@/lib/actions/dsa";
import type { DsaPlaylist } from "@/types/dsa";

interface PlaylistFormProps {
  playlist?: DsaPlaylist;
}

export function PlaylistForm({ playlist }: PlaylistFormProps) {
  const router = useRouter();
  const [isPending, startTransition] = useTransition();
  const [name, setName] = useState(playlist?.name ?? "");
  const [description, setDescription] = useState(playlist?.description ?? "");

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();

    const data = {
      name,
      description: description || undefined,
    };

    startTransition(async () => {
      const result = playlist
        ? await updatePlaylist(playlist.id, data)
        : await createPlaylist(data);

      if (result.success) {
        toast.success(
          playlist ? "Playlist updated!" : "Playlist created!"
        );
        if (!playlist && result.data) {
          router.push(`/dsa/playlists/${result.data.id}`);
        } else {
          router.push("/dsa/playlists");
        }
      } else {
        toast.error(result.error);
      }
    });
  };

  return (
    <form onSubmit={handleSubmit} className="space-y-4">
      <div className="space-y-2">
        <Label htmlFor="name">Name</Label>
        <Input
          id="name"
          value={name}
          onChange={(e) => setName(e.target.value)}
          placeholder="2 Week Revision Plan"
          required
        />
      </div>

      <div className="space-y-2">
        <Label htmlFor="description">Description</Label>
        <Textarea
          id="description"
          value={description}
          onChange={(e) => setDescription(e.target.value)}
          placeholder="What is this playlist for?"
          rows={3}
        />
      </div>

      <div className="flex gap-2">
        <Button type="submit" disabled={isPending}>
          {isPending
            ? "Saving..."
            : playlist
              ? "Update Playlist"
              : "Create Playlist"}
        </Button>
        <Button type="button" variant="outline" onClick={() => router.back()}>
          Cancel
        </Button>
      </div>
    </form>
  );
}
