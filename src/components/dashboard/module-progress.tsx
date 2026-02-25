import { Code2, Blocks, Network } from "lucide-react";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Progress } from "@/components/ui/progress";
import type { DashboardStats } from "@/lib/queries/dashboard";

export function ModuleProgress({ stats }: { stats: DashboardStats }) {
  const modules = [
    {
      title: "DSA",
      icon: Code2,
      solved: stats.dsa.solvedQuestions,
      total: stats.dsa.totalQuestions,
      href: "/dsa",
    },
    {
      title: "LLD",
      icon: Blocks,
      solved: stats.lld.solvedQuestions,
      total: stats.lld.totalQuestions,
      href: "/lld",
    },
    {
      title: "HLD",
      icon: Network,
      solved: stats.hld.solvedQuestions,
      total: stats.hld.totalQuestions,
      href: "/hld",
    },
  ];

  return (
    <Card>
      <CardHeader>
        <CardTitle>Progress</CardTitle>
        <CardDescription>Questions solved across modules</CardDescription>
      </CardHeader>
      <CardContent className="space-y-6">
        {modules.map((mod) => {
          const Icon = mod.icon;
          const pct = mod.total > 0 ? Math.round((mod.solved / mod.total) * 100) : 0;

          return (
            <div key={mod.title} className="space-y-2">
              <div className="flex items-center justify-between text-sm">
                <div className="flex items-center gap-2">
                  <Icon className="h-4 w-4 text-muted-foreground" />
                  <span className="font-medium">{mod.title}</span>
                </div>
                <span className="text-muted-foreground">
                  {mod.solved}/{mod.total} ({pct}%)
                </span>
              </div>
              <Progress value={pct} className="h-2" />
            </div>
          );
        })}
      </CardContent>
    </Card>
  );
}
