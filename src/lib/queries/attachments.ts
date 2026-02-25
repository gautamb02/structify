import { createClient } from "@/lib/supabase/server";
import type { LldAttachment } from "@/types/lld";

export async function getSignedUrls(
  bucket: "lld-diagrams" | "hld-diagrams",
  attachments: LldAttachment[]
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
