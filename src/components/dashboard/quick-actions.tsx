import Link from "next/link";
import { Plus, Code2, Blocks, Network } from "lucide-react";
import { Button } from "@/components/ui/button";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";

const actions = [
  {
    label: "DSA Question",
    href: "/dsa/questions/new",
    icon: Code2,
  },
  {
    label: "LLD Question",
    href: "/lld/questions/new",
    icon: Blocks,
  },
  {
    label: "HLD Question",
    href: "/hld/questions/new",
    icon: Network,
  },
];

export function QuickActions() {
  return (
    <Card>
      <CardHeader>
        <CardTitle>Quick Actions</CardTitle>
        <CardDescription>Jump straight into adding content</CardDescription>
      </CardHeader>
      <CardContent className="flex flex-wrap gap-2">
        {actions.map((action) => {
          const Icon = action.icon;
          return (
            <Button key={action.href} variant="outline" size="sm" asChild>
              <Link href={action.href}>
                <Plus className="mr-1 h-3 w-3" />
                {action.label}
              </Link>
            </Button>
          );
        })}
      </CardContent>
    </Card>
  );
}
