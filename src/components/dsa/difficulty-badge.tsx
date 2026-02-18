import { Badge } from "@/components/ui/badge";
import { cn } from "@/lib/utils";

const difficultyStyles = {
  Easy: "bg-green-500/10 text-green-600 dark:text-green-400 hover:bg-green-500/20",
  Medium:
    "bg-yellow-500/10 text-yellow-600 dark:text-yellow-400 hover:bg-yellow-500/20",
  Hard: "bg-red-500/10 text-red-600 dark:text-red-400 hover:bg-red-500/20",
};

export function DifficultyBadge({
  difficulty,
}: {
  difficulty: "Easy" | "Medium" | "Hard";
}) {
  return (
    <Badge variant="secondary" className={cn(difficultyStyles[difficulty])}>
      {difficulty}
    </Badge>
  );
}
