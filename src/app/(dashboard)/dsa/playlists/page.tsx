import Link from "next/link";
import { Plus, ListMusic } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { EmptyState } from "@/components/shared/empty-state";
import { getPlaylists } from "@/lib/queries/dsa";

export default async function PlaylistsPage() {
  const playlists = await getPlaylists();

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h2 className="text-2xl font-bold tracking-tight">Playlists</h2>
          <p className="text-muted-foreground">
            Organize questions into custom revision plans.
          </p>
        </div>
        <Button asChild>
          <Link href="/dsa/playlists/new">
            <Plus className="mr-2 h-4 w-4" />
            New Playlist
          </Link>
        </Button>
      </div>

      {playlists.length === 0 ? (
        <EmptyState
          icon={<ListMusic className="h-10 w-10" />}
          title="No playlists yet"
          description="Create your first playlist to organize your revision."
          action={
            <Button asChild>
              <Link href="/dsa/playlists/new">Create Playlist</Link>
            </Button>
          }
        />
      ) : (
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {playlists.map((p) => (
            <Link key={p.id} href={`/dsa/playlists/${p.id}`}>
              <Card className="transition-colors hover:bg-muted/50">
                <CardHeader>
                  <CardTitle className="text-base">{p.name}</CardTitle>
                </CardHeader>
                <CardContent>
                  {p.description && (
                    <p className="text-sm text-muted-foreground line-clamp-2">
                      {p.description}
                    </p>
                  )}
                  <p className="mt-2 text-xs text-muted-foreground">
                    Created {new Date(p.created_at).toLocaleDateString()}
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
