import { Code2, Blocks, Network, CheckCircle2, FileText, ListMusic } from "lucide-react";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import type { DashboardStats } from "@/lib/queries/dashboard";

export function StatsCards({ stats }: { stats: DashboardStats }) {
  const cards = [
    {
      title: "DSA Questions",
      value: stats.dsa.totalQuestions,
      subtitle: `${stats.dsa.solvedQuestions} solved`,
      icon: Code2,
    },
    {
      title: "DSA Playlists",
      value: stats.dsa.totalPlaylists,
      subtitle: "revision playlists",
      icon: ListMusic,
    },
    {
      title: "LLD Notes",
      value: stats.lld.totalNotes,
      subtitle: `${stats.lld.totalQuestions} questions`,
      icon: Blocks,
    },
    {
      title: "HLD Notes",
      value: stats.hld.totalNotes,
      subtitle: `${stats.hld.totalQuestions} questions`,
      icon: Network,
    },
  ];

  return (
    <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
      {cards.map((card) => {
        const Icon = card.icon;
        return (
          <Card key={card.title}>
            <CardHeader className="flex flex-row items-center justify-between space-y-0 pb-2">
              <CardTitle className="text-sm font-medium">
                {card.title}
              </CardTitle>
              <Icon className="h-4 w-4 text-muted-foreground" />
            </CardHeader>
            <CardContent>
              <div className="text-2xl font-bold">{card.value}</div>
              <p className="text-xs text-muted-foreground">{card.subtitle}</p>
            </CardContent>
          </Card>
        );
      })}
    </div>
  );
}
