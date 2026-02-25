import { notFound, redirect } from "next/navigation";
import Link from "next/link";
import { ArrowLeft } from "lucide-react";
import { Button } from "@/components/ui/button";
import { ConceptNoteDetail } from "@/components/lld/concept-note-detail";
import { createClient } from "@/lib/supabase/server";
import { getNoteById, getAttachments } from "@/lib/queries/lld";
import { getSignedUrls } from "@/lib/queries/attachments";

export default async function NoteDetailPage({
  params,
}: {
  params: Promise<{ slug: string; id: string }>;
}) {
  const { slug, id } = await params;

  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) redirect("/login");

  const note = await getNoteById(id);
  if (!note) notFound();

  const attachments = await getAttachments("concept_note", id);
  const signedUrls = await getSignedUrls("lld-diagrams", attachments);

  return (
    <div className="mx-auto max-w-3xl space-y-6">
      <div className="flex items-center gap-3">
        <Button variant="ghost" size="icon" asChild>
          <Link href={`/lld/concepts/${slug}`}>
            <ArrowLeft className="h-4 w-4" />
          </Link>
        </Button>
        <h2 className="text-2xl font-bold tracking-tight">Note</h2>
      </div>

      <ConceptNoteDetail
        note={note}
        attachments={attachments}
        signedUrls={signedUrls}
        userId={user.id}
      />
    </div>
  );
}
