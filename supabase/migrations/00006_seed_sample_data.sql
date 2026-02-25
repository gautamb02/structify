-- ==========================================================================
-- Striver's A2Z DSA Sheet + LLD/HLD learning resources
-- Run AFTER signing up (uses the first user in auth.users)
-- ==========================================================================
DO $$
DECLARE
  v_uid UUID;
  v_tid UUID;
BEGIN
  SELECT id INTO v_uid FROM auth.users LIMIT 1;
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'No user found. Sign up first, then run this.';
  END IF;

  -- =====================================================================
  -- ARRAYS
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'arrays';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Set Matrix Zeroes', 'Medium', 'LeetCode', 'https://leetcode.com/problems/set-matrix-zeroes/', ARRAY['matrix','in-place'], 'Use first row/col as markers. O(1) space approach.', false),
  (v_uid, v_tid, 'Pascal''s Triangle', 'Easy', 'LeetCode', 'https://leetcode.com/problems/pascals-triangle/', ARRAY['math','simulation'], 'Each element = sum of two above. Build row by row.', false),
  (v_uid, v_tid, 'Next Permutation', 'Medium', 'LeetCode', 'https://leetcode.com/problems/next-permutation/', ARRAY['permutation','greedy'], 'Find rightmost dip, swap with next larger, reverse suffix.', false),
  (v_uid, v_tid, 'Maximum Subarray (Kadane''s Algorithm)', 'Medium', 'LeetCode', 'https://leetcode.com/problems/maximum-subarray/', ARRAY['kadane','dp','greedy'], 'Track current_sum and max_sum. Reset current_sum if negative.', false),
  (v_uid, v_tid, 'Sort Colors (Dutch National Flag)', 'Medium', 'LeetCode', 'https://leetcode.com/problems/sort-colors/', ARRAY['three-pointer','in-place'], 'Three pointers: lo, mid, hi. Single pass O(n).', false),
  (v_uid, v_tid, 'Best Time to Buy and Sell Stock', 'Easy', 'LeetCode', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock/', ARRAY['greedy','sliding-window'], 'Track min price so far. Profit = price - min_so_far.', false),
  (v_uid, v_tid, 'Rotate Image', 'Medium', 'LeetCode', 'https://leetcode.com/problems/rotate-image/', ARRAY['matrix','transpose'], 'Transpose + reverse each row = 90° clockwise rotation.', false),
  (v_uid, v_tid, 'Merge Overlapping Intervals', 'Medium', 'LeetCode', 'https://leetcode.com/problems/merge-intervals/', ARRAY['sorting','intervals'], 'Sort by start. Merge if current.start <= prev.end.', false),
  (v_uid, v_tid, 'Merge Sorted Array', 'Easy', 'LeetCode', 'https://leetcode.com/problems/merge-sorted-array/', ARRAY['two-pointer','in-place'], 'Fill from the back using three pointers.', false),
  (v_uid, v_tid, 'Find the Duplicate Number', 'Medium', 'LeetCode', 'https://leetcode.com/problems/find-the-duplicate-number/', ARRAY['cycle-detection','floyd'], 'Floyd''s tortoise and hare on array indices.', false),
  (v_uid, v_tid, 'Maximum Product Subarray', 'Medium', 'LeetCode', 'https://leetcode.com/problems/maximum-product-subarray/', ARRAY['dp','kadane-variant'], 'Track both max and min product (negatives can flip).', false),
  (v_uid, v_tid, 'Two Sum', 'Easy', 'LeetCode', 'https://leetcode.com/problems/two-sum/', ARRAY['hash-map'], 'HashMap: store complement → index. O(n).', false),
  (v_uid, v_tid, '3Sum', 'Medium', 'LeetCode', 'https://leetcode.com/problems/3sum/', ARRAY['two-pointer','sorting'], 'Sort + fix one, two-pointer on rest. Skip duplicates.', false),
  (v_uid, v_tid, '4Sum', 'Medium', 'LeetCode', 'https://leetcode.com/problems/4sum/', ARRAY['two-pointer','sorting'], 'Fix two, two-pointer on remaining. Handle overflow.', false),
  (v_uid, v_tid, 'Longest Consecutive Sequence', 'Medium', 'LeetCode', 'https://leetcode.com/problems/longest-consecutive-sequence/', ARRAY['hash-set','union-find'], 'HashSet: only start counting from sequence start (n-1 not in set).', false),
  (v_uid, v_tid, 'Subarray Sum Equals K', 'Medium', 'LeetCode', 'https://leetcode.com/problems/subarray-sum-equals-k/', ARRAY['prefix-sum','hash-map'], 'Prefix sum + hashmap. Count prefix_sum - k occurrences.', false),
  (v_uid, v_tid, 'Container With Most Water', 'Medium', 'LeetCode', 'https://leetcode.com/problems/container-with-most-water/', ARRAY['two-pointer','greedy'], 'Two pointers from ends. Move the shorter one.', false),
  (v_uid, v_tid, 'Trapping Rain Water', 'Hard', 'LeetCode', 'https://leetcode.com/problems/trapping-rain-water/', ARRAY['two-pointer','stack','dp'], 'Two pointers: water[i] = min(leftMax, rightMax) - height[i].', false),
  (v_uid, v_tid, 'Remove Duplicates from Sorted Array', 'Easy', 'LeetCode', 'https://leetcode.com/problems/remove-duplicates-from-sorted-array/', ARRAY['two-pointer','in-place'], 'Slow/fast pointer. Overwrite in place.', false),
  (v_uid, v_tid, 'Move Zeroes', 'Easy', 'LeetCode', 'https://leetcode.com/problems/move-zeroes/', ARRAY['two-pointer','in-place'], 'Snowball approach: swap non-zero with slow pointer.', false),
  (v_uid, v_tid, 'Missing Number', 'Easy', 'LeetCode', 'https://leetcode.com/problems/missing-number/', ARRAY['math','xor'], 'XOR all indices and values. Or sum formula.', false),
  (v_uid, v_tid, 'Max Consecutive Ones', 'Easy', 'LeetCode', 'https://leetcode.com/problems/max-consecutive-ones/', ARRAY['array','simple'], 'Track current streak and max streak.', false),
  (v_uid, v_tid, 'Single Number', 'Easy', 'LeetCode', 'https://leetcode.com/problems/single-number/', ARRAY['xor','bit-manipulation'], 'XOR all elements. Pairs cancel out.', false),
  (v_uid, v_tid, 'Majority Element', 'Easy', 'LeetCode', 'https://leetcode.com/problems/majority-element/', ARRAY['boyer-moore','voting'], 'Boyer-Moore voting algorithm. O(1) space.', false),
  (v_uid, v_tid, 'Majority Element II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/majority-element-ii/', ARRAY['boyer-moore','voting'], 'Extended Boyer-Moore with two candidates. Verify counts.', false),
  (v_uid, v_tid, 'Unique Paths', 'Medium', 'LeetCode', 'https://leetcode.com/problems/unique-paths/', ARRAY['dp','combinatorics'], 'dp[i][j] = dp[i-1][j] + dp[i][j-1]. Or C(m+n-2, m-1).', false),
  (v_uid, v_tid, 'Reverse Pairs', 'Hard', 'LeetCode', 'https://leetcode.com/problems/reverse-pairs/', ARRAY['merge-sort','divide-conquer'], 'Modified merge sort. Count pairs during merge step.', false),
  (v_uid, v_tid, 'Count Inversions', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/inversion-of-array-1587115620/1', ARRAY['merge-sort','divide-conquer'], 'Count during merge sort. If left[i] > right[j], inversions += mid - i + 1.', false),
  (v_uid, v_tid, 'Spiral Matrix', 'Medium', 'LeetCode', 'https://leetcode.com/problems/spiral-matrix/', ARRAY['matrix','simulation'], 'Use 4 boundaries: top, bottom, left, right. Shrink inward.', false),
  (v_uid, v_tid, 'Leaders in an Array', 'Easy', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/leaders-in-an-array-1587115620/1', ARRAY['array','traversal'], 'Traverse from right, track max so far.', false);

  -- =====================================================================
  -- STRINGS
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'strings';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Reverse Words in a String', 'Medium', 'LeetCode', 'https://leetcode.com/problems/reverse-words-in-a-string/', ARRAY['string','two-pointer'], 'Split by spaces, reverse the word array, join.', false),
  (v_uid, v_tid, 'Longest Palindromic Substring', 'Medium', 'LeetCode', 'https://leetcode.com/problems/longest-palindromic-substring/', ARRAY['dp','expand-around-center'], 'Expand around each center (odd + even length). O(n²).', false),
  (v_uid, v_tid, 'Roman to Integer', 'Easy', 'LeetCode', 'https://leetcode.com/problems/roman-to-integer/', ARRAY['hash-map','math'], 'If current < next, subtract; else add.', false),
  (v_uid, v_tid, 'String to Integer (atoi)', 'Medium', 'LeetCode', 'https://leetcode.com/problems/string-to-integer-atoi/', ARRAY['parsing','edge-cases'], 'Handle whitespace, sign, overflow. Clamp to INT range.', false),
  (v_uid, v_tid, 'Longest Common Prefix', 'Easy', 'LeetCode', 'https://leetcode.com/problems/longest-common-prefix/', ARRAY['string','trie'], 'Vertical scan: compare char by char across all strings.', false),
  (v_uid, v_tid, 'Valid Anagram', 'Easy', 'LeetCode', 'https://leetcode.com/problems/valid-anagram/', ARRAY['hash-map','sorting'], 'Frequency count with array[26] or hashmap.', false),
  (v_uid, v_tid, 'Group Anagrams', 'Medium', 'LeetCode', 'https://leetcode.com/problems/group-anagrams/', ARRAY['hash-map','sorting'], 'Sort each word as key → group in hashmap.', false),
  (v_uid, v_tid, 'Longest Substring Without Repeating Characters', 'Medium', 'LeetCode', 'https://leetcode.com/problems/longest-substring-without-repeating-characters/', ARRAY['sliding-window','hash-set'], 'Sliding window with set/map to track chars.', false),
  (v_uid, v_tid, 'Minimum Window Substring', 'Hard', 'LeetCode', 'https://leetcode.com/problems/minimum-window-substring/', ARRAY['sliding-window','hash-map'], 'Expand right to include all chars, shrink left to minimize.', false),
  (v_uid, v_tid, 'Repeated String Match', 'Medium', 'LeetCode', 'https://leetcode.com/problems/repeated-string-match/', ARRAY['string','rabin-karp'], 'Repeat A until len >= len(B), check B is substring. Try +1 more.', false),
  (v_uid, v_tid, 'Valid Palindrome', 'Easy', 'LeetCode', 'https://leetcode.com/problems/valid-palindrome/', ARRAY['two-pointer','string'], 'Two pointers: skip non-alphanumeric, compare lowercase.', false),
  (v_uid, v_tid, 'Count and Say', 'Medium', 'LeetCode', 'https://leetcode.com/problems/count-and-say/', ARRAY['string','simulation'], 'Build each term by describing the previous one.', false),
  (v_uid, v_tid, 'KMP Algorithm / Implement strStr()', 'Medium', 'LeetCode', 'https://leetcode.com/problems/find-the-index-of-the-first-occurrence-in-a-string/', ARRAY['kmp','pattern-matching'], 'Build failure/LPS array. Match in O(n+m).', false),
  (v_uid, v_tid, 'Longest Repeating Character Replacement', 'Medium', 'LeetCode', 'https://leetcode.com/problems/longest-repeating-character-replacement/', ARRAY['sliding-window'], 'Window is valid if window_size - maxFreq <= k.', false),
  (v_uid, v_tid, 'Palindromic Substrings', 'Medium', 'LeetCode', 'https://leetcode.com/problems/palindromic-substrings/', ARRAY['expand-around-center','dp'], 'Expand around each center, count all palindromes.', false);

  -- =====================================================================
  -- LINKED LISTS
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'linked-lists';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Reverse Linked List', 'Easy', 'LeetCode', 'https://leetcode.com/problems/reverse-linked-list/', ARRAY['iterative','recursive'], 'Iterative: prev, curr, next. Recursive: reverse rest, fix tail.', false),
  (v_uid, v_tid, 'Middle of the Linked List', 'Easy', 'LeetCode', 'https://leetcode.com/problems/middle-of-the-linked-list/', ARRAY['slow-fast-pointer'], 'Slow moves 1, fast moves 2. When fast reaches end, slow is middle.', false),
  (v_uid, v_tid, 'Merge Two Sorted Lists', 'Easy', 'LeetCode', 'https://leetcode.com/problems/merge-two-sorted-lists/', ARRAY['recursion','iteration'], 'Dummy head + iterative merge. Or recursive.', false),
  (v_uid, v_tid, 'Remove Nth Node From End of List', 'Medium', 'LeetCode', 'https://leetcode.com/problems/remove-nth-node-from-end-of-list/', ARRAY['two-pointer','one-pass'], 'Advance fast n steps, then move both. Slow lands on node before target.', false),
  (v_uid, v_tid, 'Add Two Numbers', 'Medium', 'LeetCode', 'https://leetcode.com/problems/add-two-numbers/', ARRAY['math','linked-list'], 'Traverse both lists, sum digits + carry. Create new nodes.', false),
  (v_uid, v_tid, 'Delete Node in a Linked List', 'Medium', 'LeetCode', 'https://leetcode.com/problems/delete-node-in-a-linked-list/', ARRAY['trick'], 'Copy next node''s value, then skip next node.', false),
  (v_uid, v_tid, 'Intersection of Two Linked Lists', 'Easy', 'LeetCode', 'https://leetcode.com/problems/intersection-of-two-linked-lists/', ARRAY['two-pointer'], 'When pointer reaches end, redirect to other list''s head. They meet at intersection.', false),
  (v_uid, v_tid, 'Linked List Cycle', 'Easy', 'LeetCode', 'https://leetcode.com/problems/linked-list-cycle/', ARRAY['floyd','slow-fast-pointer'], 'Slow and fast pointer. If they meet, cycle exists.', false),
  (v_uid, v_tid, 'Linked List Cycle II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/linked-list-cycle-ii/', ARRAY['floyd','cycle-detection'], 'After detection, move one pointer to head. Both move 1 step → meet at start.', false),
  (v_uid, v_tid, 'Palindrome Linked List', 'Easy', 'LeetCode', 'https://leetcode.com/problems/palindrome-linked-list/', ARRAY['slow-fast-pointer','reverse'], 'Find middle, reverse second half, compare both halves.', false),
  (v_uid, v_tid, 'Flatten a Multilevel Doubly Linked List', 'Medium', 'LeetCode', 'https://leetcode.com/problems/flatten-a-multilevel-doubly-linked-list/', ARRAY['recursion','dfs'], 'DFS/stack approach. Insert child list inline.', false),
  (v_uid, v_tid, 'Rotate List', 'Medium', 'LeetCode', 'https://leetcode.com/problems/rotate-list/', ARRAY['linked-list','math'], 'Find length, k = k % len, connect tail to head, break at new position.', false),
  (v_uid, v_tid, 'Copy List with Random Pointer', 'Medium', 'LeetCode', 'https://leetcode.com/problems/copy-list-with-random-pointer/', ARRAY['hash-map','interleaving'], 'HashMap: old→new node. Or interleave copies then separate.', false),
  (v_uid, v_tid, 'Reverse Nodes in k-Group', 'Hard', 'LeetCode', 'https://leetcode.com/problems/reverse-nodes-in-k-group/', ARRAY['recursion','reverse'], 'Check if k nodes exist, reverse them, recurse for rest.', false),
  (v_uid, v_tid, 'LRU Cache', 'Medium', 'LeetCode', 'https://leetcode.com/problems/lru-cache/', ARRAY['hash-map','doubly-linked-list','design'], 'HashMap + Doubly linked list. O(1) get and put.', false),
  (v_uid, v_tid, 'Sort List', 'Medium', 'LeetCode', 'https://leetcode.com/problems/sort-list/', ARRAY['merge-sort','divide-conquer'], 'Merge sort on linked list. Find middle, split, merge.', false);

  -- =====================================================================
  -- STACKS & QUEUES
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'stacks-queues';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Valid Parentheses', 'Easy', 'LeetCode', 'https://leetcode.com/problems/valid-parentheses/', ARRAY['stack','matching'], 'Push open brackets, pop and match on close.', false),
  (v_uid, v_tid, 'Min Stack', 'Medium', 'LeetCode', 'https://leetcode.com/problems/min-stack/', ARRAY['stack','design'], 'Auxiliary stack tracking min at each level.', false),
  (v_uid, v_tid, 'Next Greater Element I', 'Easy', 'LeetCode', 'https://leetcode.com/problems/next-greater-element-i/', ARRAY['stack','monotonic-stack'], 'Monotonic decreasing stack. Pop when current > top.', false),
  (v_uid, v_tid, 'Next Greater Element II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/next-greater-element-ii/', ARRAY['stack','circular-array'], 'Circular: iterate 2*n with modulo. Monotonic stack.', false),
  (v_uid, v_tid, 'Largest Rectangle in Histogram', 'Hard', 'LeetCode', 'https://leetcode.com/problems/largest-rectangle-in-histogram/', ARRAY['stack','monotonic-stack'], 'Stack of indices. Pop when current < top. Width = i - stack.top - 1.', false),
  (v_uid, v_tid, 'Sliding Window Maximum', 'Hard', 'LeetCode', 'https://leetcode.com/problems/sliding-window-maximum/', ARRAY['deque','monotonic-deque'], 'Monotonic decreasing deque. Front = max of window.', false),
  (v_uid, v_tid, 'Implement Queue using Stacks', 'Easy', 'LeetCode', 'https://leetcode.com/problems/implement-queue-using-stacks/', ARRAY['stack','queue','design'], 'Two stacks: push to input, move to output on pop. Amortized O(1).', false),
  (v_uid, v_tid, 'Implement Stack using Queues', 'Easy', 'LeetCode', 'https://leetcode.com/problems/implement-stack-using-queues/', ARRAY['queue','stack','design'], 'Push: enqueue, then rotate n-1 elements.', false),
  (v_uid, v_tid, 'Online Stock Span', 'Medium', 'LeetCode', 'https://leetcode.com/problems/online-stock-span/', ARRAY['stack','monotonic-stack'], 'Stack stores (price, span). Pop while top <= current price.', false),
  (v_uid, v_tid, 'Asteroid Collision', 'Medium', 'LeetCode', 'https://leetcode.com/problems/asteroid-collision/', ARRAY['stack','simulation'], 'Stack simulation. Collision only when right-moving meets left-moving.', false),
  (v_uid, v_tid, 'Daily Temperatures', 'Medium', 'LeetCode', 'https://leetcode.com/problems/daily-temperatures/', ARRAY['stack','monotonic-stack'], 'Monotonic decreasing stack of indices. Pop and set answer.', false),
  (v_uid, v_tid, 'Rotting Oranges', 'Medium', 'LeetCode', 'https://leetcode.com/problems/rotting-oranges/', ARRAY['bfs','queue','matrix'], 'Multi-source BFS from all rotten oranges simultaneously.', false),
  (v_uid, v_tid, 'Celebrity Problem', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/the-celebrity-problem/1', ARRAY['stack','elimination'], 'Stack: push all, pop two, eliminate one. Verify candidate.', false),
  (v_uid, v_tid, 'Maximal Rectangle', 'Hard', 'LeetCode', 'https://leetcode.com/problems/maximal-rectangle/', ARRAY['stack','dp','histogram'], 'Build histogram per row, apply largest rectangle in histogram.', false),
  (v_uid, v_tid, 'Trapping Rain Water', 'Hard', 'LeetCode', 'https://leetcode.com/problems/trapping-rain-water/', ARRAY['stack','two-pointer'], 'Stack approach: pop when current > top, calculate water.', false);

  -- =====================================================================
  -- TREES
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'trees';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Binary Tree Inorder Traversal', 'Easy', 'LeetCode', 'https://leetcode.com/problems/binary-tree-inorder-traversal/', ARRAY['dfs','recursion','morris'], 'Recursive trivial. Iterative with stack. Morris O(1) space.', false),
  (v_uid, v_tid, 'Binary Tree Preorder Traversal', 'Easy', 'LeetCode', 'https://leetcode.com/problems/binary-tree-preorder-traversal/', ARRAY['dfs','recursion','stack'], 'Stack: push right first, then left.', false),
  (v_uid, v_tid, 'Binary Tree Postorder Traversal', 'Easy', 'LeetCode', 'https://leetcode.com/problems/binary-tree-postorder-traversal/', ARRAY['dfs','recursion','stack'], 'Two stacks method. Or reverse of modified preorder.', false),
  (v_uid, v_tid, 'Binary Tree Level Order Traversal', 'Medium', 'LeetCode', 'https://leetcode.com/problems/binary-tree-level-order-traversal/', ARRAY['bfs','queue'], 'BFS with queue. Process level by level using size.', false),
  (v_uid, v_tid, 'Maximum Depth of Binary Tree', 'Easy', 'LeetCode', 'https://leetcode.com/problems/maximum-depth-of-binary-tree/', ARRAY['dfs','recursion'], 'max(left, right) + 1.', false),
  (v_uid, v_tid, 'Balanced Binary Tree', 'Easy', 'LeetCode', 'https://leetcode.com/problems/balanced-binary-tree/', ARRAY['dfs','recursion'], 'Return height or -1 if unbalanced. Avoid redundant height calls.', false),
  (v_uid, v_tid, 'Diameter of Binary Tree', 'Easy', 'LeetCode', 'https://leetcode.com/problems/diameter-of-binary-tree/', ARRAY['dfs','recursion'], 'At each node, diameter = leftHeight + rightHeight. Track global max.', false),
  (v_uid, v_tid, 'Same Tree', 'Easy', 'LeetCode', 'https://leetcode.com/problems/same-tree/', ARRAY['dfs','recursion'], 'Recursively check val, left, right.', false),
  (v_uid, v_tid, 'Binary Tree Zigzag Level Order Traversal', 'Medium', 'LeetCode', 'https://leetcode.com/problems/binary-tree-zigzag-level-order-traversal/', ARRAY['bfs','deque'], 'BFS, reverse alternating levels.', false),
  (v_uid, v_tid, 'Boundary Traversal of Binary Tree', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/boundary-traversal-of-binary-tree/1', ARRAY['tree','traversal'], 'Left boundary + leaves + reverse right boundary.', false),
  (v_uid, v_tid, 'Vertical Order Traversal', 'Hard', 'LeetCode', 'https://leetcode.com/problems/vertical-order-traversal-of-a-binary-tree/', ARRAY['bfs','hash-map','sorting'], 'BFS with (col, row) coordinates. Sort by col, row, val.', false),
  (v_uid, v_tid, 'Top View of Binary Tree', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/top-view-of-binary-tree/1', ARRAY['bfs','hash-map'], 'BFS with horizontal distance. First node at each HD.', false),
  (v_uid, v_tid, 'Bottom View of Binary Tree', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/bottom-view-of-binary-tree/1', ARRAY['bfs','hash-map'], 'BFS with horizontal distance. Last node at each HD.', false),
  (v_uid, v_tid, 'Symmetric Tree', 'Easy', 'LeetCode', 'https://leetcode.com/problems/symmetric-tree/', ARRAY['dfs','recursion'], 'Compare left.left with right.right and left.right with right.left.', false),
  (v_uid, v_tid, 'Path Sum', 'Easy', 'LeetCode', 'https://leetcode.com/problems/path-sum/', ARRAY['dfs','recursion'], 'Subtract node value, check if leaf with remaining = 0.', false),
  (v_uid, v_tid, 'Binary Tree Maximum Path Sum', 'Hard', 'LeetCode', 'https://leetcode.com/problems/binary-tree-maximum-path-sum/', ARRAY['dfs','recursion'], 'At each node: max path through it = left + node + right. Return max single branch.', false),
  (v_uid, v_tid, 'Construct Binary Tree from Preorder and Inorder', 'Medium', 'LeetCode', 'https://leetcode.com/problems/construct-binary-tree-from-preorder-and-inorder-traversal/', ARRAY['recursion','divide-conquer'], 'Preorder first = root. Find root in inorder → split left/right.', false),
  (v_uid, v_tid, 'Construct Binary Tree from Inorder and Postorder', 'Medium', 'LeetCode', 'https://leetcode.com/problems/construct-binary-tree-from-inorder-and-postorder-traversal/', ARRAY['recursion','divide-conquer'], 'Postorder last = root. Build right subtree first.', false),
  (v_uid, v_tid, 'Serialize and Deserialize Binary Tree', 'Hard', 'LeetCode', 'https://leetcode.com/problems/serialize-and-deserialize-binary-tree/', ARRAY['bfs','dfs','design'], 'Preorder with null markers. Deserialize with queue.', false),
  (v_uid, v_tid, 'Flatten Binary Tree to Linked List', 'Medium', 'LeetCode', 'https://leetcode.com/problems/flatten-binary-tree-to-linked-list/', ARRAY['dfs','morris'], 'Morris-like: connect left subtree''s rightmost to right child.', false),
  (v_uid, v_tid, 'Lowest Common Ancestor of a Binary Tree', 'Medium', 'LeetCode', 'https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-tree/', ARRAY['dfs','recursion'], 'If node is p or q, return it. If both sides return non-null, node is LCA.', false),
  (v_uid, v_tid, 'Validate Binary Search Tree', 'Medium', 'LeetCode', 'https://leetcode.com/problems/validate-binary-search-tree/', ARRAY['dfs','bst','inorder'], 'Pass min/max bounds. Or inorder should be strictly increasing.', false),
  (v_uid, v_tid, 'Lowest Common Ancestor of a BST', 'Medium', 'LeetCode', 'https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-search-tree/', ARRAY['bst','recursion'], 'If both < root go left, both > root go right, else root is LCA.', false),
  (v_uid, v_tid, 'Kth Smallest Element in a BST', 'Medium', 'LeetCode', 'https://leetcode.com/problems/kth-smallest-element-in-a-bst/', ARRAY['bst','inorder'], 'Inorder traversal gives sorted order. Return kth element.', false),
  (v_uid, v_tid, 'Binary Search Tree Iterator', 'Medium', 'LeetCode', 'https://leetcode.com/problems/binary-search-tree-iterator/', ARRAY['bst','stack','design'], 'Controlled inorder with stack. Push all left children.', false),
  (v_uid, v_tid, 'Two Sum IV - Input is a BST', 'Easy', 'LeetCode', 'https://leetcode.com/problems/two-sum-iv-input-is-a-bst/', ARRAY['bst','hash-set','two-pointer'], 'Inorder → sorted array → two pointers. Or BFS + HashSet.', false),
  (v_uid, v_tid, 'Recover Binary Search Tree', 'Medium', 'LeetCode', 'https://leetcode.com/problems/recover-binary-search-tree/', ARRAY['bst','inorder','morris'], 'Inorder: find two swapped nodes (violations). Swap values.', false);

  -- =====================================================================
  -- GRAPHS
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'graphs';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Number of Islands', 'Medium', 'LeetCode', 'https://leetcode.com/problems/number-of-islands/', ARRAY['dfs','bfs','union-find'], 'DFS/BFS flood fill from each unvisited ''1''.', false),
  (v_uid, v_tid, 'Flood Fill', 'Easy', 'LeetCode', 'https://leetcode.com/problems/flood-fill/', ARRAY['dfs','bfs'], 'DFS from source, change color. Skip if already target color.', false),
  (v_uid, v_tid, 'Clone Graph', 'Medium', 'LeetCode', 'https://leetcode.com/problems/clone-graph/', ARRAY['bfs','dfs','hash-map'], 'HashMap old→clone. BFS/DFS to traverse and copy.', false),
  (v_uid, v_tid, 'Detect Cycle in Undirected Graph (BFS)', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/detect-cycle-in-an-undirected-graph/1', ARRAY['bfs','cycle-detection'], 'BFS: if visited neighbor is not parent, cycle exists.', false),
  (v_uid, v_tid, 'Detect Cycle in Directed Graph (DFS)', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/detect-cycle-in-a-directed-graph/1', ARRAY['dfs','cycle-detection','coloring'], 'Three colors: white/gray/black. Gray→Gray edge = cycle.', false),
  (v_uid, v_tid, 'Topological Sort', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/topological-sort/1', ARRAY['dfs','bfs','kahn'], 'DFS: add to stack after visiting all neighbors. Or Kahn''s BFS.', false),
  (v_uid, v_tid, 'Course Schedule', 'Medium', 'LeetCode', 'https://leetcode.com/problems/course-schedule/', ARRAY['topological-sort','cycle-detection'], 'Detect cycle in directed graph. If cycle → can''t finish.', false),
  (v_uid, v_tid, 'Course Schedule II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/course-schedule-ii/', ARRAY['topological-sort','kahn'], 'Kahn''s BFS: return order if all nodes processed.', false),
  (v_uid, v_tid, 'Number of Provinces', 'Medium', 'LeetCode', 'https://leetcode.com/problems/number-of-provinces/', ARRAY['dfs','union-find'], 'DFS/BFS from each unvisited node. Count components.', false),
  (v_uid, v_tid, 'Is Graph Bipartite?', 'Medium', 'LeetCode', 'https://leetcode.com/problems/is-graph-bipartite/', ARRAY['bfs','dfs','coloring'], 'Two-color BFS/DFS. If neighbor has same color → not bipartite.', false),
  (v_uid, v_tid, 'Dijkstra''s Algorithm', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/implementing-dijkstra-set-1-adjacency-matrix/1', ARRAY['shortest-path','priority-queue'], 'Min-heap. Relax edges: if dist[u] + w < dist[v], update.', false),
  (v_uid, v_tid, 'Bellman-Ford Algorithm', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/distance-from-the-source-bellman-ford-algorithm/1', ARRAY['shortest-path','negative-weights'], 'Relax all edges V-1 times. Detects negative cycles on Vth pass.', false),
  (v_uid, v_tid, 'Floyd Warshall', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/implementing-floyd-warshall2042/1', ARRAY['all-pairs-shortest-path','dp'], 'dp[i][j] = min(dp[i][j], dp[i][k] + dp[k][j]) for each k.', false),
  (v_uid, v_tid, 'MST - Prim''s Algorithm', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/minimum-spanning-tree/1', ARRAY['mst','priority-queue','greedy'], 'Min-heap: always pick cheapest edge to unvisited node.', false),
  (v_uid, v_tid, 'MST - Kruskal''s Algorithm', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/minimum-spanning-tree/1', ARRAY['mst','union-find','sorting'], 'Sort edges by weight. Union-Find to add edges without cycle.', false),
  (v_uid, v_tid, 'Alien Dictionary', 'Hard', 'LeetCode', 'https://leetcode.com/problems/alien-dictionary/', ARRAY['topological-sort','graph-construction'], 'Build graph from adjacent word comparisons. Topological sort.', false),
  (v_uid, v_tid, 'Word Ladder', 'Hard', 'LeetCode', 'https://leetcode.com/problems/word-ladder/', ARRAY['bfs','shortest-path'], 'BFS: each level = one transformation. Try all 26 chars at each position.', false),
  (v_uid, v_tid, 'Accounts Merge', 'Medium', 'LeetCode', 'https://leetcode.com/problems/accounts-merge/', ARRAY['union-find','dfs'], 'Union-Find on emails. Group by root, sort, prepend name.', false),
  (v_uid, v_tid, 'Cheapest Flights Within K Stops', 'Medium', 'LeetCode', 'https://leetcode.com/problems/cheapest-flights-within-k-stops/', ARRAY['bfs','bellman-ford','dp'], 'Modified Bellman-Ford with K+1 iterations. Or BFS with pruning.', false),
  (v_uid, v_tid, 'Network Delay Time', 'Medium', 'LeetCode', 'https://leetcode.com/problems/network-delay-time/', ARRAY['dijkstra','shortest-path'], 'Dijkstra from source. Answer = max of all shortest distances.', false),
  (v_uid, v_tid, 'Strongly Connected Components (Kosaraju)', 'Hard', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/strongly-connected-components-kosarajus-algo/1', ARRAY['dfs','scc','transpose-graph'], 'DFS finish order → transpose graph → DFS in reverse finish order.', false),
  (v_uid, v_tid, 'Bridges in Graph (Tarjan)', 'Hard', 'LeetCode', 'https://leetcode.com/problems/critical-connections-in-a-network/', ARRAY['dfs','tarjan','bridges'], 'DFS with discovery/low arrays. Bridge if low[v] > disc[u].', false),
  (v_uid, v_tid, 'Making A Large Island', 'Hard', 'LeetCode', 'https://leetcode.com/problems/making-a-large-island/', ARRAY['dfs','union-find'], 'Label islands with sizes. For each 0, check adjacent island sizes.', false),
  (v_uid, v_tid, 'Surrounded Regions', 'Medium', 'LeetCode', 'https://leetcode.com/problems/surrounded-regions/', ARRAY['dfs','bfs','boundary'], 'DFS from border O''s to mark safe. Flip remaining O''s to X.', false),
  (v_uid, v_tid, 'Pacific Atlantic Water Flow', 'Medium', 'LeetCode', 'https://leetcode.com/problems/pacific-atlantic-water-flow/', ARRAY['dfs','bfs','multi-source'], 'BFS/DFS from each ocean inward. Intersection = answer.', false);

  -- =====================================================================
  -- DYNAMIC PROGRAMMING
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'dynamic-programming';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Climbing Stairs', 'Easy', 'LeetCode', 'https://leetcode.com/problems/climbing-stairs/', ARRAY['fibonacci','1d-dp'], 'dp[i] = dp[i-1] + dp[i-2]. Fibonacci pattern.', false),
  (v_uid, v_tid, 'Frog Jump (GFG)', 'Easy', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/geek-jump/1', ARRAY['1d-dp','memoization'], 'dp[i] = min(dp[i-1]+|h[i]-h[i-1]|, dp[i-2]+|h[i]-h[i-2]|).', false),
  (v_uid, v_tid, 'House Robber', 'Medium', 'LeetCode', 'https://leetcode.com/problems/house-robber/', ARRAY['1d-dp'], 'dp[i] = max(dp[i-1], dp[i-2] + nums[i]). Take or skip.', false),
  (v_uid, v_tid, 'House Robber II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/house-robber-ii/', ARRAY['1d-dp','circular'], 'Circular: max(rob[0..n-2], rob[1..n-1]). Two passes.', false),
  (v_uid, v_tid, 'Longest Common Subsequence', 'Medium', 'LeetCode', 'https://leetcode.com/problems/longest-common-subsequence/', ARRAY['2d-dp','string'], 'If match: dp[i][j]=dp[i-1][j-1]+1. Else: max(dp[i-1][j], dp[i][j-1]).', false),
  (v_uid, v_tid, 'Longest Increasing Subsequence', 'Medium', 'LeetCode', 'https://leetcode.com/problems/longest-increasing-subsequence/', ARRAY['dp','binary-search','patience-sort'], 'O(n²) DP. O(n log n) with patience sorting / binary search on tails.', false),
  (v_uid, v_tid, '0/1 Knapsack', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/0-1-knapsack-problem0945/1', ARRAY['2d-dp','knapsack'], 'dp[i][w] = max(skip, take if wt[i]<=w). Space optimize to 1D.', false),
  (v_uid, v_tid, 'Unbounded Knapsack', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/knapsack-with-duplicate-items4201/1', ARRAY['dp','knapsack'], 'Same as 0/1 but can pick same item again. Stay at same index on take.', false),
  (v_uid, v_tid, 'Coin Change', 'Medium', 'LeetCode', 'https://leetcode.com/problems/coin-change/', ARRAY['dp','unbounded-knapsack'], 'dp[i] = min(dp[i], dp[i-coin]+1). Init dp[0]=0, rest=INF.', false),
  (v_uid, v_tid, 'Coin Change II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/coin-change-ii/', ARRAY['dp','unbounded-knapsack'], 'Count combinations. dp[j] += dp[j-coin]. Order of loops matters.', false),
  (v_uid, v_tid, 'Target Sum', 'Medium', 'LeetCode', 'https://leetcode.com/problems/target-sum/', ARRAY['dp','subset-sum'], 'Reduce to subset sum: find subset with sum = (total+target)/2.', false),
  (v_uid, v_tid, 'Partition Equal Subset Sum', 'Medium', 'LeetCode', 'https://leetcode.com/problems/partition-equal-subset-sum/', ARRAY['dp','subset-sum'], 'Subset sum = totalSum/2. If odd total → impossible.', false),
  (v_uid, v_tid, 'Rod Cutting', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/rod-cutting0840/1', ARRAY['dp','unbounded-knapsack'], 'Unbounded knapsack variant. Try all cut lengths.', false),
  (v_uid, v_tid, 'Edit Distance', 'Medium', 'LeetCode', 'https://leetcode.com/problems/edit-distance/', ARRAY['2d-dp','string'], 'If match: dp[i-1][j-1]. Else: 1 + min(insert, delete, replace).', false),
  (v_uid, v_tid, 'Wildcard Matching', 'Hard', 'LeetCode', 'https://leetcode.com/problems/wildcard-matching/', ARRAY['2d-dp','string'], '* matches any sequence. ? matches single char. 2D DP.', false),
  (v_uid, v_tid, 'Distinct Subsequences', 'Hard', 'LeetCode', 'https://leetcode.com/problems/distinct-subsequences/', ARRAY['2d-dp','string'], 'If match: dp[i][j]=dp[i-1][j-1]+dp[i-1][j]. Else: dp[i-1][j].', false),
  (v_uid, v_tid, 'Minimum Path Sum', 'Medium', 'LeetCode', 'https://leetcode.com/problems/minimum-path-sum/', ARRAY['2d-dp','grid'], 'dp[i][j] = grid[i][j] + min(dp[i-1][j], dp[i][j-1]).', false),
  (v_uid, v_tid, 'Triangle', 'Medium', 'LeetCode', 'https://leetcode.com/problems/triangle/', ARRAY['dp','bottom-up'], 'Bottom-up: dp[j] = tri[i][j] + min(dp[j], dp[j+1]).', false),
  (v_uid, v_tid, 'Burst Balloons', 'Hard', 'LeetCode', 'https://leetcode.com/problems/burst-balloons/', ARRAY['interval-dp','mcm'], 'Think of last balloon to burst in range [i,j]. Interval DP.', false),
  (v_uid, v_tid, 'Matrix Chain Multiplication', 'Hard', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/matrix-chain-multiplication0303/1', ARRAY['interval-dp','mcm'], 'dp[i][j] = min over k of dp[i][k] + dp[k+1][j] + cost(i,k,j).', false),
  (v_uid, v_tid, 'Palindrome Partitioning II', 'Hard', 'LeetCode', 'https://leetcode.com/problems/palindrome-partitioning-ii/', ARRAY['dp','palindrome'], 'dp[i] = min cuts for s[0..i]. Precompute isPalindrome table.', false),
  (v_uid, v_tid, 'Longest Palindromic Subsequence', 'Medium', 'LeetCode', 'https://leetcode.com/problems/longest-palindromic-subsequence/', ARRAY['2d-dp','palindrome'], 'LCS of string and its reverse.', false),
  (v_uid, v_tid, 'Word Break', 'Medium', 'LeetCode', 'https://leetcode.com/problems/word-break/', ARRAY['dp','string','trie'], 'dp[i] = true if s[0..i] can be segmented. Check all j < i.', false),
  (v_uid, v_tid, 'Best Time to Buy and Sell Stock with Cooldown', 'Medium', 'LeetCode', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-with-cooldown/', ARRAY['dp','state-machine'], 'States: hold, sold, rest. Transition between states.', false),
  (v_uid, v_tid, 'Best Time to Buy and Sell Stock III', 'Hard', 'LeetCode', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-iii/', ARRAY['dp','state-machine'], 'At most 2 transactions. Track buy1, sell1, buy2, sell2.', false),
  (v_uid, v_tid, 'Best Time to Buy and Sell Stock IV', 'Hard', 'LeetCode', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-iv/', ARRAY['dp','state-machine'], 'Generalize to k transactions. dp[k][i] with buy/sell states.', false);

  -- =====================================================================
  -- BINARY SEARCH
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'binary-search';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Binary Search', 'Easy', 'LeetCode', 'https://leetcode.com/problems/binary-search/', ARRAY['binary-search'], 'Standard: lo=0, hi=n-1, mid=lo+(hi-lo)/2.', false),
  (v_uid, v_tid, 'Search Insert Position', 'Easy', 'LeetCode', 'https://leetcode.com/problems/search-insert-position/', ARRAY['binary-search','lower-bound'], 'Find lower bound. Return lo when loop ends.', false),
  (v_uid, v_tid, 'Find First and Last Position in Sorted Array', 'Medium', 'LeetCode', 'https://leetcode.com/problems/find-first-and-last-position-of-element-in-sorted-array/', ARRAY['binary-search','lower-upper-bound'], 'Two binary searches: lower bound and upper bound.', false),
  (v_uid, v_tid, 'Search in Rotated Sorted Array', 'Medium', 'LeetCode', 'https://leetcode.com/problems/search-in-rotated-sorted-array/', ARRAY['binary-search','rotated'], 'Determine which half is sorted, then narrow.', false),
  (v_uid, v_tid, 'Search in Rotated Sorted Array II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/search-in-rotated-sorted-array-ii/', ARRAY['binary-search','duplicates'], 'Same as I, but handle duplicates: shrink both ends when equal.', false),
  (v_uid, v_tid, 'Find Minimum in Rotated Sorted Array', 'Medium', 'LeetCode', 'https://leetcode.com/problems/find-minimum-in-rotated-sorted-array/', ARRAY['binary-search','rotated'], 'Compare mid with hi. If mid > hi, min is in right half.', false),
  (v_uid, v_tid, 'Single Element in a Sorted Array', 'Medium', 'LeetCode', 'https://leetcode.com/problems/single-element-in-a-sorted-array/', ARRAY['binary-search','xor'], 'Before single: pairs at (even, odd). After: (odd, even).', false),
  (v_uid, v_tid, 'Find Peak Element', 'Medium', 'LeetCode', 'https://leetcode.com/problems/find-peak-element/', ARRAY['binary-search'], 'If mid < mid+1, peak is to the right. Else left.', false),
  (v_uid, v_tid, 'Koko Eating Bananas', 'Medium', 'LeetCode', 'https://leetcode.com/problems/koko-eating-bananas/', ARRAY['binary-search-on-answer'], 'Binary search on speed k. Check if can finish in h hours.', false),
  (v_uid, v_tid, 'Minimum Number of Days to Make m Bouquets', 'Medium', 'LeetCode', 'https://leetcode.com/problems/minimum-number-of-days-to-make-m-bouquets/', ARRAY['binary-search-on-answer'], 'Binary search on days. Check if m bouquets possible.', false),
  (v_uid, v_tid, 'Capacity To Ship Packages Within D Days', 'Medium', 'LeetCode', 'https://leetcode.com/problems/capacity-to-ship-packages-within-d-days/', ARRAY['binary-search-on-answer'], 'Binary search on capacity. Check if can ship in D days.', false),
  (v_uid, v_tid, 'Aggressive Cows', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/aggressive-cows/1', ARRAY['binary-search-on-answer'], 'Binary search on min distance. Greedily place cows.', false),
  (v_uid, v_tid, 'Allocate Minimum Number of Pages', 'Hard', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/allocate-minimum-number-of-pages0937/1', ARRAY['binary-search-on-answer'], 'Binary search on max pages. Check if allocation possible.', false),
  (v_uid, v_tid, 'Split Array Largest Sum', 'Hard', 'LeetCode', 'https://leetcode.com/problems/split-array-largest-sum/', ARRAY['binary-search-on-answer','dp'], 'Binary search on the answer (largest sum). Greedy check.', false),
  (v_uid, v_tid, 'Median of Two Sorted Arrays', 'Hard', 'LeetCode', 'https://leetcode.com/problems/median-of-two-sorted-arrays/', ARRAY['binary-search','partition'], 'Binary search on shorter array. Partition both arrays.', false),
  (v_uid, v_tid, 'Kth Element of Two Sorted Arrays', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/k-th-element-of-two-sorted-array1317/1', ARRAY['binary-search','partition'], 'Binary search on partition. Adjust to find kth element.', false);

  -- =====================================================================
  -- GREEDY
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'greedy';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'N Meetings in One Room', 'Easy', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/n-meetings-in-one-room-1587115620/1', ARRAY['greedy','sorting'], 'Sort by end time. Greedily pick non-overlapping.', false),
  (v_uid, v_tid, 'Minimum Platforms', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/minimum-platforms-1587115620/1', ARRAY['greedy','sorting','two-pointer'], 'Sort arrivals and departures separately. Sweep line.', false),
  (v_uid, v_tid, 'Job Sequencing Problem', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/job-sequencing-problem-1587115620/1', ARRAY['greedy','sorting','union-find'], 'Sort by profit desc. Assign each job to latest available slot.', false),
  (v_uid, v_tid, 'Fractional Knapsack', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/fractional-knapsack-1587115620/1', ARRAY['greedy','sorting'], 'Sort by value/weight ratio. Take greedily.', false),
  (v_uid, v_tid, 'Assign Cookies', 'Easy', 'LeetCode', 'https://leetcode.com/problems/assign-cookies/', ARRAY['greedy','sorting','two-pointer'], 'Sort both arrays. Match smallest cookie to smallest child.', false),
  (v_uid, v_tid, 'Lemonade Change', 'Easy', 'LeetCode', 'https://leetcode.com/problems/lemonade-change/', ARRAY['greedy','simulation'], 'Track $5 and $10 bills. Greedily use larger bills for change.', false),
  (v_uid, v_tid, 'Jump Game', 'Medium', 'LeetCode', 'https://leetcode.com/problems/jump-game/', ARRAY['greedy'], 'Track farthest reachable index. If i > farthest → false.', false),
  (v_uid, v_tid, 'Jump Game II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/jump-game-ii/', ARRAY['greedy','bfs'], 'BFS-like: track current range end and farthest reach.', false),
  (v_uid, v_tid, 'Candy', 'Hard', 'LeetCode', 'https://leetcode.com/problems/candy/', ARRAY['greedy','two-pass'], 'Left pass: increasing from left. Right pass: increasing from right. Max both.', false),
  (v_uid, v_tid, 'Non-overlapping Intervals', 'Medium', 'LeetCode', 'https://leetcode.com/problems/non-overlapping-intervals/', ARRAY['greedy','sorting','intervals'], 'Sort by end. Count overlaps = intervals to remove.', false),
  (v_uid, v_tid, 'Valid Parenthesis String', 'Medium', 'LeetCode', 'https://leetcode.com/problems/valid-parenthesis-string/', ARRAY['greedy','two-pass'], 'Track lo/hi range of open parentheses count.', false);

  -- =====================================================================
  -- BACKTRACKING
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'backtracking';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'N-Queens', 'Hard', 'LeetCode', 'https://leetcode.com/problems/n-queens/', ARRAY['backtracking','constraint'], 'Place queen per row. Check column, diagonals with sets.', false),
  (v_uid, v_tid, 'Sudoku Solver', 'Hard', 'LeetCode', 'https://leetcode.com/problems/sudoku-solver/', ARRAY['backtracking','constraint'], 'Try 1-9 in empty cells. Validate row, col, 3x3 box.', false),
  (v_uid, v_tid, 'Rat in a Maze', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/rat-in-a-maze-problem/1', ARRAY['backtracking','dfs'], 'DFS with 4 directions. Mark visited. Backtrack on dead end.', false),
  (v_uid, v_tid, 'Word Search', 'Medium', 'LeetCode', 'https://leetcode.com/problems/word-search/', ARRAY['backtracking','dfs'], 'DFS from each cell. Mark visited during exploration, unmark on backtrack.', false),
  (v_uid, v_tid, 'Palindrome Partitioning', 'Medium', 'LeetCode', 'https://leetcode.com/problems/palindrome-partitioning/', ARRAY['backtracking','palindrome'], 'Try every prefix. If palindrome, recurse on remaining.', false),
  (v_uid, v_tid, 'Permutations', 'Medium', 'LeetCode', 'https://leetcode.com/problems/permutations/', ARRAY['backtracking','recursion'], 'Swap approach or used[] boolean array approach.', false),
  (v_uid, v_tid, 'Subsets', 'Medium', 'LeetCode', 'https://leetcode.com/problems/subsets/', ARRAY['backtracking','recursion','bit'], 'Include/exclude each element. Or bitmask approach.', false),
  (v_uid, v_tid, 'Subsets II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/subsets-ii/', ARRAY['backtracking','dedup'], 'Sort + skip duplicates at same recursion level.', false),
  (v_uid, v_tid, 'Combination Sum', 'Medium', 'LeetCode', 'https://leetcode.com/problems/combination-sum/', ARRAY['backtracking','recursion'], 'Can reuse elements. Stay at same index on include.', false),
  (v_uid, v_tid, 'Combination Sum II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/combination-sum-ii/', ARRAY['backtracking','dedup'], 'Sort + skip same value at same level. Move to next index.', false),
  (v_uid, v_tid, 'Letter Combinations of a Phone Number', 'Medium', 'LeetCode', 'https://leetcode.com/problems/letter-combinations-of-a-phone-number/', ARRAY['backtracking','recursion'], 'Map digits to letters. Recurse through each digit.', false),
  (v_uid, v_tid, 'Generate Parentheses', 'Medium', 'LeetCode', 'https://leetcode.com/problems/generate-parentheses/', ARRAY['backtracking','recursion'], 'Track open/close count. Add ( if open < n, add ) if close < open.', false),
  (v_uid, v_tid, 'M-Coloring Problem', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/m-coloring-problem-1587115620/1', ARRAY['backtracking','graph-coloring'], 'Try each color for each node. Backtrack if neighbor has same color.', false);

  -- =====================================================================
  -- HEAP / PRIORITY QUEUE
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'heap-priority-queue';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Kth Largest Element in an Array', 'Medium', 'LeetCode', 'https://leetcode.com/problems/kth-largest-element-in-an-array/', ARRAY['heap','quickselect'], 'Min-heap of size k. Or QuickSelect O(n) average.', false),
  (v_uid, v_tid, 'Top K Frequent Elements', 'Medium', 'LeetCode', 'https://leetcode.com/problems/top-k-frequent-elements/', ARRAY['heap','bucket-sort','hash-map'], 'Frequency map + min-heap of size k. Or bucket sort O(n).', false),
  (v_uid, v_tid, 'Find Median from Data Stream', 'Hard', 'LeetCode', 'https://leetcode.com/problems/find-median-from-data-stream/', ARRAY['two-heaps','design'], 'Max-heap (left half) + min-heap (right half). Balance sizes.', false),
  (v_uid, v_tid, 'Merge K Sorted Lists', 'Hard', 'LeetCode', 'https://leetcode.com/problems/merge-k-sorted-lists/', ARRAY['heap','divide-conquer'], 'Min-heap with one node from each list. Pop min, push its next.', false),
  (v_uid, v_tid, 'Task Scheduler', 'Medium', 'LeetCode', 'https://leetcode.com/problems/task-scheduler/', ARRAY['heap','greedy','math'], 'Max-heap + cooldown queue. Or formula: (maxFreq-1)*(n+1)+count(maxFreq).', false),
  (v_uid, v_tid, 'K Closest Points to Origin', 'Medium', 'LeetCode', 'https://leetcode.com/problems/k-closest-points-to-origin/', ARRAY['heap','quickselect'], 'Max-heap of size k by distance. Or QuickSelect.', false),
  (v_uid, v_tid, 'Hand of Straights', 'Medium', 'LeetCode', 'https://leetcode.com/problems/hand-of-straights/', ARRAY['heap','hash-map','greedy'], 'Sorted map. Greedily form groups starting from smallest.', false),
  (v_uid, v_tid, 'Reorganize String', 'Medium', 'LeetCode', 'https://leetcode.com/problems/reorganize-string/', ARRAY['heap','greedy'], 'Max-heap by frequency. Alternate most frequent char.', false),
  (v_uid, v_tid, 'Kth Smallest Element in a Sorted Matrix', 'Medium', 'LeetCode', 'https://leetcode.com/problems/kth-smallest-element-in-a-sorted-matrix/', ARRAY['heap','binary-search'], 'Min-heap expanding right/down. Or binary search on value.', false);

  -- =====================================================================
  -- BIT MANIPULATION
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'bit-manipulation';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Single Number', 'Easy', 'LeetCode', 'https://leetcode.com/problems/single-number/', ARRAY['xor'], 'XOR all elements. Duplicates cancel out.', false),
  (v_uid, v_tid, 'Single Number II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/single-number-ii/', ARRAY['bit-counting','state-machine'], 'Count bits mod 3 at each position. Or ones/twos state machine.', false),
  (v_uid, v_tid, 'Single Number III', 'Medium', 'LeetCode', 'https://leetcode.com/problems/single-number-iii/', ARRAY['xor','bit-trick'], 'XOR all → xor of two singles. Use rightmost set bit to split groups.', false),
  (v_uid, v_tid, 'Power of Two', 'Easy', 'LeetCode', 'https://leetcode.com/problems/power-of-two/', ARRAY['bit-trick'], 'n > 0 && (n & (n-1)) == 0. Only one bit set.', false),
  (v_uid, v_tid, 'Counting Bits', 'Easy', 'LeetCode', 'https://leetcode.com/problems/counting-bits/', ARRAY['dp','bit'], 'dp[i] = dp[i >> 1] + (i & 1). Or dp[i] = dp[i & (i-1)] + 1.', false),
  (v_uid, v_tid, 'Number of 1 Bits', 'Easy', 'LeetCode', 'https://leetcode.com/problems/number-of-1-bits/', ARRAY['bit-trick'], 'n & (n-1) removes last set bit. Count iterations.', false),
  (v_uid, v_tid, 'Reverse Bits', 'Easy', 'LeetCode', 'https://leetcode.com/problems/reverse-bits/', ARRAY['bit-manipulation'], 'Extract LSB, add to result shifted left, shift n right.', false),
  (v_uid, v_tid, 'Divide Two Integers', 'Medium', 'LeetCode', 'https://leetcode.com/problems/divide-two-integers/', ARRAY['bit-manipulation','math'], 'Repeated doubling of divisor. Subtract largest multiple.', false),
  (v_uid, v_tid, 'Subsets (Bit Masking)', 'Medium', 'LeetCode', 'https://leetcode.com/problems/subsets/', ARRAY['bitmask','enumeration'], 'Iterate 0 to 2^n-1. Each bit = include/exclude.', false),
  (v_uid, v_tid, 'XOR Queries of a Subarray', 'Medium', 'LeetCode', 'https://leetcode.com/problems/xor-queries-of-a-subarray/', ARRAY['prefix-xor'], 'Prefix XOR array. xor(l,r) = prefix[r+1] ^ prefix[l].', false);

  -- =====================================================================
  -- TRIE
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'trie';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Implement Trie (Prefix Tree)', 'Medium', 'LeetCode', 'https://leetcode.com/problems/implement-trie-prefix-tree/', ARRAY['trie','design'], 'Node with children[26] and isEnd flag. Insert/search/startsWith.', false),
  (v_uid, v_tid, 'Word Search II', 'Hard', 'LeetCode', 'https://leetcode.com/problems/word-search-ii/', ARRAY['trie','backtracking'], 'Build trie from words. DFS on board with trie pruning.', false),
  (v_uid, v_tid, 'Maximum XOR of Two Numbers in an Array', 'Medium', 'LeetCode', 'https://leetcode.com/problems/maximum-xor-of-two-numbers-in-an-array/', ARRAY['trie','bit'], 'Binary trie. For each number, greedily pick opposite bit.', false),
  (v_uid, v_tid, 'Count Distinct Substrings', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/count-of-distinct-substrings/1', ARRAY['trie','string'], 'Insert all suffixes into trie. Count total nodes.', false),
  (v_uid, v_tid, 'Longest Word in Dictionary', 'Medium', 'LeetCode', 'https://leetcode.com/problems/longest-word-in-dictionary/', ARRAY['trie','dfs'], 'Build trie. DFS only through nodes with isEnd = true.', false);

  -- =====================================================================
  -- SLIDING WINDOW
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'sliding-window';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Maximum Sum Subarray of Size K', 'Easy', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/max-sum-subarray-of-size-k5313/1', ARRAY['fixed-window'], 'Fixed window: add right, subtract left, track max.', false),
  (v_uid, v_tid, 'Longest Substring Without Repeating Characters', 'Medium', 'LeetCode', 'https://leetcode.com/problems/longest-substring-without-repeating-characters/', ARRAY['variable-window','hash-map'], 'Expand right, shrink left on duplicate. Map stores last index.', false),
  (v_uid, v_tid, 'Minimum Window Substring', 'Hard', 'LeetCode', 'https://leetcode.com/problems/minimum-window-substring/', ARRAY['variable-window','hash-map'], 'Expand to include all chars, shrink to minimize.', false),
  (v_uid, v_tid, 'Fruit Into Baskets', 'Medium', 'LeetCode', 'https://leetcode.com/problems/fruit-into-baskets/', ARRAY['variable-window','hash-map'], 'Longest subarray with at most 2 distinct elements.', false),
  (v_uid, v_tid, 'Subarrays with K Different Integers', 'Hard', 'LeetCode', 'https://leetcode.com/problems/subarrays-with-k-different-integers/', ARRAY['variable-window','hash-map'], 'atMost(k) - atMost(k-1). Two sliding windows.', false),
  (v_uid, v_tid, 'Max Consecutive Ones III', 'Medium', 'LeetCode', 'https://leetcode.com/problems/max-consecutive-ones-iii/', ARRAY['variable-window'], 'Sliding window. Shrink when zero count > k.', false),
  (v_uid, v_tid, 'Binary Subarrays With Sum', 'Medium', 'LeetCode', 'https://leetcode.com/problems/binary-subarrays-with-sum/', ARRAY['sliding-window','prefix-sum'], 'atMost(goal) - atMost(goal-1). Or prefix sum + hashmap.', false),
  (v_uid, v_tid, 'Count Number of Nice Subarrays', 'Medium', 'LeetCode', 'https://leetcode.com/problems/count-number-of-nice-subarrays/', ARRAY['sliding-window','prefix-sum'], 'atMost(k) - atMost(k-1) for exactly k odd numbers.', false);

  -- =====================================================================
  -- TWO POINTERS
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'two-pointers';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Two Sum II - Input Array Is Sorted', 'Medium', 'LeetCode', 'https://leetcode.com/problems/two-sum-ii-input-array-is-sorted/', ARRAY['two-pointer'], 'Left and right pointers. Move left if sum < target, right if >.', false),
  (v_uid, v_tid, '3Sum', 'Medium', 'LeetCode', 'https://leetcode.com/problems/3sum/', ARRAY['two-pointer','sorting'], 'Fix one element, two-pointer on rest. Skip duplicates.', false),
  (v_uid, v_tid, '3Sum Closest', 'Medium', 'LeetCode', 'https://leetcode.com/problems/3sum-closest/', ARRAY['two-pointer','sorting'], 'Same as 3Sum but track closest sum to target.', false),
  (v_uid, v_tid, 'Container With Most Water', 'Medium', 'LeetCode', 'https://leetcode.com/problems/container-with-most-water/', ARRAY['two-pointer','greedy'], 'Move the shorter line inward for potentially more water.', false),
  (v_uid, v_tid, 'Sort Colors', 'Medium', 'LeetCode', 'https://leetcode.com/problems/sort-colors/', ARRAY['three-pointer','dutch-national-flag'], 'lo, mid, hi pointers. Swap 0s to lo, 2s to hi.', false),
  (v_uid, v_tid, 'Remove Duplicates from Sorted Array II', 'Medium', 'LeetCode', 'https://leetcode.com/problems/remove-duplicates-from-sorted-array-ii/', ARRAY['two-pointer','in-place'], 'Allow at most 2 duplicates. Compare with nums[slow-2].', false);

  -- =====================================================================
  -- MATH
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'math';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Count Primes (Sieve of Eratosthenes)', 'Medium', 'LeetCode', 'https://leetcode.com/problems/count-primes/', ARRAY['sieve','prime'], 'Mark multiples of each prime. O(n log log n).', false),
  (v_uid, v_tid, 'GCD of Two Numbers', 'Easy', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/gcd-of-two-numbers3459/1', ARRAY['euclidean','recursion'], 'gcd(a, b) = gcd(b, a % b). Base: gcd(a, 0) = a.', false),
  (v_uid, v_tid, 'Pow(x, n)', 'Medium', 'LeetCode', 'https://leetcode.com/problems/powx-n/', ARRAY['binary-exponentiation','recursion'], 'If n even: x^n = (x^(n/2))^2. If odd: x * x^(n-1). Handle negative n.', false),
  (v_uid, v_tid, 'Reverse Integer', 'Medium', 'LeetCode', 'https://leetcode.com/problems/reverse-integer/', ARRAY['math','overflow'], 'Pop last digit (% 10), push to result (* 10). Check overflow before push.', false),
  (v_uid, v_tid, 'Palindrome Number', 'Easy', 'LeetCode', 'https://leetcode.com/problems/palindrome-number/', ARRAY['math'], 'Reverse half the number and compare. Negative → false.', false),
  (v_uid, v_tid, 'Trailing Zeroes in Factorial', 'Medium', 'LeetCode', 'https://leetcode.com/problems/factorial-trailing-zeroes/', ARRAY['math'], 'Count factors of 5: n/5 + n/25 + n/125 + ...', false),
  (v_uid, v_tid, 'Happy Number', 'Easy', 'LeetCode', 'https://leetcode.com/problems/happy-number/', ARRAY['math','floyd','hash-set'], 'Sum of squares of digits. Detect cycle with slow/fast or set.', false),
  (v_uid, v_tid, 'Excel Sheet Column Title', 'Easy', 'LeetCode', 'https://leetcode.com/problems/excel-sheet-column-title/', ARRAY['math','base-conversion'], 'Base 26 conversion. Note: 1-indexed (subtract 1 before modulo).', false);

  -- =====================================================================
  -- SORTING
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'sorting';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Merge Sort', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/merge-sort/1', ARRAY['divide-conquer','stable'], 'Divide, sort halves, merge. O(n log n) stable. O(n) space.', false),
  (v_uid, v_tid, 'Quick Sort', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/quick-sort/1', ARRAY['divide-conquer','partition'], 'Partition around pivot. O(n log n) average, O(n²) worst.', false),
  (v_uid, v_tid, 'Sort an Array (various methods)', 'Medium', 'LeetCode', 'https://leetcode.com/problems/sort-an-array/', ARRAY['merge-sort','heap-sort'], 'Practice merge sort / heap sort implementation.', false),
  (v_uid, v_tid, 'Largest Number', 'Medium', 'LeetCode', 'https://leetcode.com/problems/largest-number/', ARRAY['custom-sort','string'], 'Custom comparator: compare a+b vs b+a as strings.', false),
  (v_uid, v_tid, 'Merge Intervals', 'Medium', 'LeetCode', 'https://leetcode.com/problems/merge-intervals/', ARRAY['sorting','intervals'], 'Sort by start. Merge overlapping. O(n log n).', false);

  -- =====================================================================
  -- HASHING
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'hashing';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Two Sum', 'Easy', 'LeetCode', 'https://leetcode.com/problems/two-sum/', ARRAY['hash-map'], 'Store num → index. Check if complement exists.', false),
  (v_uid, v_tid, 'Longest Consecutive Sequence', 'Medium', 'LeetCode', 'https://leetcode.com/problems/longest-consecutive-sequence/', ARRAY['hash-set'], 'Only start counting from sequence start (num-1 not in set). O(n).', false),
  (v_uid, v_tid, 'Subarray Sum Equals K', 'Medium', 'LeetCode', 'https://leetcode.com/problems/subarray-sum-equals-k/', ARRAY['prefix-sum','hash-map'], 'prefix_sum map. Count occurrences of prefix_sum - k.', false),
  (v_uid, v_tid, 'Largest Subarray with 0 Sum', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/largest-subarray-with-0-sum/1', ARRAY['prefix-sum','hash-map'], 'Store first occurrence of each prefix sum. Length = i - map[sum].', false),
  (v_uid, v_tid, 'Count Subarrays with XOR K', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/count-subarray-with-given-xor/1', ARRAY['prefix-xor','hash-map'], 'prefix_xor map. Count occurrences of prefix_xor ^ k.', false),
  (v_uid, v_tid, 'Group Anagrams', 'Medium', 'LeetCode', 'https://leetcode.com/problems/group-anagrams/', ARRAY['hash-map','sorting'], 'Sorted string as key → group anagrams.', false);

  -- =====================================================================
  -- RECURSION
  -- =====================================================================
  SELECT id INTO v_tid FROM public.dsa_topics WHERE slug = 'recursion';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, platform, platform_link, tags, notes, is_solved) VALUES
  (v_uid, v_tid, 'Pow(x, n)', 'Medium', 'LeetCode', 'https://leetcode.com/problems/powx-n/', ARRAY['binary-exponentiation'], 'Divide exponent by 2 each step. O(log n).', false),
  (v_uid, v_tid, 'Generate Parentheses', 'Medium', 'LeetCode', 'https://leetcode.com/problems/generate-parentheses/', ARRAY['backtracking'], 'open < n → add (. close < open → add ). Base: len = 2n.', false),
  (v_uid, v_tid, 'Subsets', 'Medium', 'LeetCode', 'https://leetcode.com/problems/subsets/', ARRAY['recursion','backtracking'], 'Include/exclude pattern. Pick or not pick each element.', false),
  (v_uid, v_tid, 'Combination Sum', 'Medium', 'LeetCode', 'https://leetcode.com/problems/combination-sum/', ARRAY['recursion','backtracking'], 'Include (stay at index) or exclude (move to next). Target reduces.', false),
  (v_uid, v_tid, 'Tower of Hanoi', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/tower-of-hanoi-1587115621/1', ARRAY['recursion','classic'], 'Move n-1 to aux, move nth to dest, move n-1 from aux to dest.', false),
  (v_uid, v_tid, 'Sort a Stack using Recursion', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/sort-a-stack/1', ARRAY['recursion','stack'], 'Pop all, sort remaining, insert current in sorted position.', false),
  (v_uid, v_tid, 'Reverse a Stack using Recursion', 'Medium', 'GeeksForGeeks', 'https://www.geeksforgeeks.org/problems/reverse-a-stack/1', ARRAY['recursion','stack'], 'Pop all, reverse remaining, insert at bottom.', false);

  -- =====================================================================
  -- DSA Playlists
  -- =====================================================================
  INSERT INTO public.dsa_playlists (user_id, name, description) VALUES
    (v_uid, 'Striver A2Z - Must Do', 'Complete Striver A2Z DSA Course Sheet'),
    (v_uid, 'Weak Topics - Revision', 'Problems from topics that need more practice'),
    (v_uid, 'Hard Problems Only', 'Collection of hard problems for advanced practice');

  RAISE NOTICE 'Seeded ~230 DSA questions from Striver A2Z sheet for user %', v_uid;
END $$;
