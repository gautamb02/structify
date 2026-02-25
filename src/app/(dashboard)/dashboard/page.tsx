import { StatsCards } from "@/components/dashboard/stats-cards";
import { ModuleProgress } from "@/components/dashboard/module-progress";
import { RecentActivity } from "@/components/dashboard/recent-activity";
import { QuickActions } from "@/components/dashboard/quick-actions";
import { getDashboardStats, getRecentActivity } from "@/lib/queries/dashboard";

export default async function DashboardPage() {
  const [stats, recentItems] = await Promise.all([
    getDashboardStats(),
    getRecentActivity(),
  ]);

  return (
    <div className="space-y-6">
      <div>
        <h2 className="text-2xl font-bold tracking-tight">Dashboard</h2>
        <p className="text-muted-foreground">
          Your preparation overview at a glance.
        </p>
      </div>

      <StatsCards stats={stats} />

      <div className="grid gap-6 lg:grid-cols-2">
        <ModuleProgress stats={stats} />
        <RecentActivity items={recentItems} />
      </div>

      <QuickActions />
    </div>
  );
}
