export interface StaticDsaTopic {
  name: string;
  slug: string;
  description: string;
  displayOrder: number;
}

export const DSA_TOPICS: StaticDsaTopic[] = [
  { name: "Arrays", slug: "arrays", description: "Array manipulation, searching, and sorting problems", displayOrder: 1 },
  { name: "Strings", slug: "strings", description: "String processing, pattern matching, and manipulation", displayOrder: 2 },
  { name: "Linked Lists", slug: "linked-lists", description: "Singly, doubly linked lists and operations", displayOrder: 3 },
  { name: "Stacks & Queues", slug: "stacks-queues", description: "Stack and queue based problems", displayOrder: 4 },
  { name: "Trees", slug: "trees", description: "Binary trees, BST, and tree traversals", displayOrder: 5 },
  { name: "Graphs", slug: "graphs", description: "Graph traversal, shortest path, and connectivity", displayOrder: 6 },
  { name: "Dynamic Programming", slug: "dynamic-programming", description: "Optimal substructure and overlapping subproblems", displayOrder: 7 },
  { name: "Binary Search", slug: "binary-search", description: "Search space reduction problems", displayOrder: 8 },
  { name: "Greedy", slug: "greedy", description: "Greedy choice property problems", displayOrder: 9 },
  { name: "Backtracking", slug: "backtracking", description: "Constraint satisfaction and combinatorial problems", displayOrder: 10 },
  { name: "Heap / Priority Queue", slug: "heap-priority-queue", description: "Heap-based problems and priority queues", displayOrder: 11 },
  { name: "Bit Manipulation", slug: "bit-manipulation", description: "Bitwise operations and tricks", displayOrder: 12 },
  { name: "Trie", slug: "trie", description: "Prefix tree problems", displayOrder: 13 },
  { name: "Sliding Window", slug: "sliding-window", description: "Fixed and variable size window problems", displayOrder: 14 },
  { name: "Two Pointers", slug: "two-pointers", description: "Two pointer technique problems", displayOrder: 15 },
  { name: "Math", slug: "math", description: "Mathematical and number theory problems", displayOrder: 16 },
  { name: "Sorting", slug: "sorting", description: "Sorting algorithms and related problems", displayOrder: 17 },
  { name: "Hashing", slug: "hashing", description: "Hash map and hash set problems", displayOrder: 18 },
  { name: "Recursion", slug: "recursion", description: "Recursive problem solving", displayOrder: 19 },
];
