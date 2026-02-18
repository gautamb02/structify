import { ThemeToggle } from "./theme-toggle";
import { UserNav } from "./user-nav";
import { MobileNav } from "./mobile-nav";

interface HeaderProps {
  email: string;
  fullName?: string | null;
}

export function Header({ email, fullName }: HeaderProps) {
  return (
    <header className="flex h-16 items-center justify-between border-b px-4 md:px-6">
      <MobileNav />
      <div className="flex-1" />
      <div className="flex items-center gap-2">
        <ThemeToggle />
        <UserNav email={email} fullName={fullName} />
      </div>
    </header>
  );
}
