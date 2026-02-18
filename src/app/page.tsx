import Link from "next/link";
import { Button } from "@/components/ui/button";

export default function Home() {
  return (
    <div className="flex min-h-screen flex-col">
      <header className="border-b">
        <div className="mx-auto flex h-16 max-w-6xl items-center justify-between px-4">
          <h1 className="text-xl font-bold">Structify</h1>
          <div className="flex gap-2">
            <Button variant="ghost" asChild>
              <Link href="/login">Sign in</Link>
            </Button>
            <Button asChild>
              <Link href="/signup">Get started</Link>
            </Button>
          </div>
        </div>
      </header>

      <main className="flex flex-1 flex-col items-center justify-center px-4">
        <div className="max-w-2xl text-center">
          <h2 className="text-4xl font-bold tracking-tight sm:text-5xl">
            Your Personal
            <br />
            Preparation Platform
          </h2>
          <p className="mt-4 text-lg text-muted-foreground">
            Track DSA problems, Low-Level Design concepts, and System Design
            questions. Organize your interview prep with custom playlists,
            revision tracking, and structured notes.
          </p>
          <div className="mt-8 flex justify-center gap-4">
            <Button size="lg" asChild>
              <Link href="/signup">Start preparing</Link>
            </Button>
            <Button size="lg" variant="outline" asChild>
              <Link href="/login">Sign in</Link>
            </Button>
          </div>

          <div className="mt-16 grid gap-6 sm:grid-cols-3">
            <div className="rounded-lg border p-6 text-left">
              <h3 className="font-semibold">DSA Module</h3>
              <p className="mt-2 text-sm text-muted-foreground">
                Topic-wise questions, difficulty tracking, revision counts, and
                custom playlists.
              </p>
            </div>
            <div className="rounded-lg border p-6 text-left">
              <h3 className="font-semibold">LLD Module</h3>
              <p className="mt-2 text-sm text-muted-foreground">
                SOLID, Design Patterns, OOPS concepts with code snippets and
                diagram uploads.
              </p>
            </div>
            <div className="rounded-lg border p-6 text-left">
              <h3 className="font-semibold">HLD Module</h3>
              <p className="mt-2 text-sm text-muted-foreground">
                System design questions with structured templates and
                architecture diagrams.
              </p>
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}
