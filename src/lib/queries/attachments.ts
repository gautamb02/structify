import { createClient } from "@/lib/supabase/server";

interface AttachmentForSigning {
  id: string;
  file_path: string;
}

export async function getSignedUrls(
  bucket: "lld-diagrams" | "hld-diagrams",
  attachments: AttachmentForSigning[]
): Promise<Record<string, string>> {
  if (attachments.length === 0) return {};

  const supabase = await createClient();
  const urls: Record<string, string> = {};

  for (const attachment of attachments) {
    const { data } = await supabase.storage
      .from(bucket)
      .createSignedUrl(attachment.file_path, 3600);

    if (data?.signedUrl) {
      urls[attachment.id] = data.signedUrl;
    }
  }

  return urls;
}
