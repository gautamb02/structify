"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  LayoutDashboard,
  Code2,
  Blocks,
  Network,
  Settings,
  ListMusic,
} from "lucide-react";
import { cn } from "@/lib/utils";

const navItems = [
  {
    title: "Dashboard",
    href: "/dashboard",
    icon: LayoutDashboard,
  },
  {
    title: "DSA",
    href: "/dsa",
    icon: Code2,
    children: [
      { title: "Topics", href: "/dsa" },
      { title: "Striver's Sheet", href: "/dsa/sheet" },
      { title: "Playlists", href: "/dsa/playlists" },
    ],
  },
  {
    title: "LLD",
    href: "/lld",
    icon: Blocks,
  },
  {
    title: "HLD",
    href: "/hld",
    icon: Network,
  },
  {
    title: "Settings",
    href: "/settings",
    icon: Settings,
  },
];

export function SidebarNav() {
  const pathname = usePathname();

  return (
    <nav className="flex flex-col gap-1 px-2">
      {navItems.map((item) => {
        const isActive =
          pathname === item.href || pathname.startsWith(item.href + "/");
        const Icon = item.icon;

        return (
          <div key={item.href}>
            <Link
              href={item.href}
              className={cn(
                "flex items-center gap-3 rounded-md px-3 py-2 text-sm font-medium transition-colors",
                isActive
                  ? "bg-primary/10 text-primary"
                  : "text-muted-foreground hover:bg-muted hover:text-foreground"
              )}
            >
              <Icon className="h-4 w-4" />
              {item.title}
              {item.title === "DSA" && (
                <ListMusic className="ml-auto h-3 w-3 opacity-50" />
              )}
            </Link>
            {item.children && isActive && (
              <div className="ml-7 mt-1 flex flex-col gap-1">
                {item.children.map((child) => {
                  const isChildActive = pathname === child.href;
                  return (
                    <Link
                      key={child.href}
                      href={child.href}
                      className={cn(
                        "rounded-md px-3 py-1.5 text-sm transition-colors",
                        isChildActive
                          ? "font-medium text-primary"
                          : "text-muted-foreground hover:text-foreground"
                      )}
                    >
                      {child.title}
                    </Link>
                  );
                })}
              </div>
            )}
          </div>
        );
      })}
    </nav>
  );
}
