import Link from "next/link";
import { Code2, Blocks, Network, FileText, HelpCircle } from "lucide-react";
import { Badge } from "@/components/ui/badge";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import type { RecentItem } from "@/lib/queries/dashboard";

const MODULE_ICONS = {
  dsa: Code2,
  lld: Blocks,
  hld: Network,
};

const MODULE_COLORS = {
  dsa: "bg-blue-100 text-blue-800 dark:bg-blue-900 dark:text-blue-300",
  lld: "bg-purple-100 text-purple-800 dark:bg-purple-900 dark:text-purple-300",
  hld: "bg-green-100 text-green-800 dark:bg-green-900 dark:text-green-300",
};

export function RecentActivity({ items }: { items: RecentItem[] }) {
  if (items.length === 0) {
    return (
      <Card>
        <CardHeader>
          <CardTitle>Recent Activity</CardTitle>
          <CardDescription>Your latest items across all modules</CardDescription>
        </CardHeader>
        <CardContent>
          <p className="text-sm text-muted-foreground">
            No activity yet. Start adding questions and notes!
          </p>
        </CardContent>
      </Card>
    );
  }

  return (
    <Card>
      <CardHeader>
        <CardTitle>Recent Activity</CardTitle>
        <CardDescription>Your latest items across all modules</CardDescription>
      </CardHeader>
      <CardContent>
        <div className="space-y-3">
          {items.map((item) => {
            const Icon = MODULE_ICONS[item.module];
            return (
              <Link
                key={`${item.module}-${item.id}`}
                href={item.href}
                className="flex items-center gap-3 rounded-md p-2 transition-colors hover:bg-muted"
              >
                <Icon className="h-4 w-4 shrink-0 text-muted-foreground" />
                <div className="min-w-0 flex-1">
                  <p className="truncate text-sm font-medium">{item.title}</p>
                  <p className="text-xs text-muted-foreground">
                    {new Date(item.createdAt).toLocaleDateString()}
                  </p>
                </div>
                <Badge
                  variant="secondary"
                  className={`shrink-0 text-xs ${MODULE_COLORS[item.module]}`}
                >
                  {item.module.toUpperCase()}
                </Badge>
              </Link>
            );
          })}
        </div>
      </CardContent>
    </Card>
  );
}
