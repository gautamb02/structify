import { notFound, redirect } from "next/navigation";
import Link from "next/link";
import { ArrowLeft } from "lucide-react";
import { Button } from "@/components/ui/button";
import { HldQuestionDetail } from "@/components/hld/question-detail";
import { createClient } from "@/lib/supabase/server";
import { getQuestionById, getHldAttachments } from "@/lib/queries/hld";
import { getSignedUrls } from "@/lib/queries/attachments";

export default async function HldQuestionDetailPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;

  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) redirect("/login");

  const question = await getQuestionById(id);
  if (!question) notFound();

  const attachments = await getHldAttachments("question", id);
  const signedUrls = await getSignedUrls("hld-diagrams", attachments);

  return (
    <div className="mx-auto max-w-3xl space-y-6">
      <div className="flex items-center gap-3">
        <Button variant="ghost" size="icon" asChild>
          <Link href="/hld/questions">
            <ArrowLeft className="h-4 w-4" />
          </Link>
        </Button>
        <h2 className="text-2xl font-bold tracking-tight">HLD Question</h2>
      </div>

      <HldQuestionDetail
        question={question}
        attachments={attachments}
        signedUrls={signedUrls}
        userId={user.id}
      />
    </div>
  );
}
