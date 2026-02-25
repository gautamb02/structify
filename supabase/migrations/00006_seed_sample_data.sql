-- Seed sample data for all modules
-- Uses the first registered user's ID
DO $$
DECLARE
  v_user_id UUID;
  v_topic_id UUID;
BEGIN
  SELECT id INTO v_user_id FROM auth.users LIMIT 1;
  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'No user found. Please sign up first, then run this script.';
  END IF;

  -- ============================================
  -- DSA Questions (across multiple topics)
  -- ============================================

  -- Arrays topic
  SELECT id INTO v_topic_id FROM public.dsa_topics WHERE slug = 'arrays';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, tags, platform, platform_url, notes, is_solved, revision_count) VALUES
    (v_user_id, v_topic_id, 'Two Sum', 'Easy', ARRAY['hash-map','brute-force'], 'LeetCode', 'https://leetcode.com/problems/two-sum/', 'Use a hash map to store complement. O(n) time, O(n) space.', true, 3),
    (v_user_id, v_topic_id, 'Best Time to Buy and Sell Stock', 'Easy', ARRAY['sliding-window','greedy'], 'LeetCode', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock/', 'Track min price so far, compute max profit at each step.', true, 2),
    (v_user_id, v_topic_id, 'Container With Most Water', 'Medium', ARRAY['two-pointer','greedy'], 'LeetCode', 'https://leetcode.com/problems/container-with-most-water/', 'Two pointers from both ends, move the shorter one inward.', false, 1),
    (v_user_id, v_topic_id, 'Trapping Rain Water', 'Hard', ARRAY['two-pointer','stack','dp'], 'LeetCode', 'https://leetcode.com/problems/trapping-rain-water/', 'Multiple approaches: two pointers O(1) space, stack O(n), DP with prefix arrays.', false, 0);

  -- Strings topic
  SELECT id INTO v_topic_id FROM public.dsa_topics WHERE slug = 'strings';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, tags, platform, notes, is_solved, revision_count) VALUES
    (v_user_id, v_topic_id, 'Valid Anagram', 'Easy', ARRAY['hash-map','sorting'], 'LeetCode', 'Count character frequencies. O(n) with hash map.', true, 2),
    (v_user_id, v_topic_id, 'Longest Substring Without Repeating Characters', 'Medium', ARRAY['sliding-window','hash-set'], 'LeetCode', 'Sliding window with a set to track characters in current window.', true, 1),
    (v_user_id, v_topic_id, 'Longest Palindromic Substring', 'Medium', ARRAY['dp','expand-around-center'], 'LeetCode', 'Expand around center approach is O(n^2) time, O(1) space.', false, 0);

  -- Linked List topic
  SELECT id INTO v_topic_id FROM public.dsa_topics WHERE slug = 'linked-list';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, tags, platform, notes, is_solved, revision_count) VALUES
    (v_user_id, v_topic_id, 'Reverse Linked List', 'Easy', ARRAY['iterative','recursive'], 'LeetCode', 'Iterative: use prev, curr, next pointers. Recursive: reverse rest, then fix pointers.', true, 3),
    (v_user_id, v_topic_id, 'Merge Two Sorted Lists', 'Easy', ARRAY['recursion','iteration'], 'LeetCode', 'Use a dummy head node and iterate through both lists.', true, 2),
    (v_user_id, v_topic_id, 'LRU Cache', 'Medium', ARRAY['hash-map','doubly-linked-list'], 'LeetCode', 'HashMap + Doubly linked list. O(1) get and put.', false, 1);

  -- Trees topic
  SELECT id INTO v_topic_id FROM public.dsa_topics WHERE slug = 'trees';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, tags, platform, notes, is_solved, revision_count) VALUES
    (v_user_id, v_topic_id, 'Maximum Depth of Binary Tree', 'Easy', ARRAY['dfs','recursion'], 'LeetCode', 'Simple recursion: max(left depth, right depth) + 1.', true, 2),
    (v_user_id, v_topic_id, 'Validate Binary Search Tree', 'Medium', ARRAY['dfs','inorder'], 'LeetCode', 'Inorder traversal should give sorted order. Or pass min/max bounds recursively.', true, 1),
    (v_user_id, v_topic_id, 'Binary Tree Level Order Traversal', 'Medium', ARRAY['bfs','queue'], 'LeetCode', 'BFS with queue. Process level by level.', false, 0),
    (v_user_id, v_topic_id, 'Serialize and Deserialize Binary Tree', 'Hard', ARRAY['dfs','bfs','design'], 'LeetCode', 'Preorder DFS with null markers. Use queue for deserialization.', false, 0);

  -- Graphs topic
  SELECT id INTO v_topic_id FROM public.dsa_topics WHERE slug = 'graphs';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, tags, platform, notes, is_solved, revision_count) VALUES
    (v_user_id, v_topic_id, 'Number of Islands', 'Medium', ARRAY['dfs','bfs','union-find'], 'LeetCode', 'DFS/BFS to flood-fill each island. Mark visited cells.', true, 2),
    (v_user_id, v_topic_id, 'Course Schedule', 'Medium', ARRAY['topological-sort','dfs'], 'LeetCode', 'Detect cycle in directed graph using topological sort (Kahn''s or DFS).', false, 1),
    (v_user_id, v_topic_id, 'Word Ladder', 'Hard', ARRAY['bfs','graph'], 'LeetCode', 'BFS shortest path. Generate all one-char-diff neighbors.', false, 0);

  -- Dynamic Programming topic
  SELECT id INTO v_topic_id FROM public.dsa_topics WHERE slug = 'dynamic-programming';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, tags, platform, notes, is_solved, revision_count) VALUES
    (v_user_id, v_topic_id, 'Climbing Stairs', 'Easy', ARRAY['fibonacci','memoization'], 'LeetCode', 'dp[i] = dp[i-1] + dp[i-2]. Same as Fibonacci.', true, 3),
    (v_user_id, v_topic_id, 'Longest Common Subsequence', 'Medium', ARRAY['2d-dp','string'], 'LeetCode', '2D DP table. If chars match, dp[i][j] = dp[i-1][j-1]+1.', true, 1),
    (v_user_id, v_topic_id, 'Coin Change', 'Medium', ARRAY['dp','bottom-up'], 'LeetCode', 'dp[amount] = min coins needed. dp[i] = min(dp[i], dp[i-coin]+1).', false, 1),
    (v_user_id, v_topic_id, 'Edit Distance', 'Medium', ARRAY['2d-dp','string'], 'LeetCode', '2D DP. Three operations: insert, delete, replace.', false, 0);

  -- Binary Search topic
  SELECT id INTO v_topic_id FROM public.dsa_topics WHERE slug = 'binary-search';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, tags, platform, notes, is_solved, revision_count) VALUES
    (v_user_id, v_topic_id, 'Binary Search', 'Easy', ARRAY['binary-search'], 'LeetCode', 'Standard template: lo, hi, mid. Watch for overflow with (lo + hi) / 2.', true, 2),
    (v_user_id, v_topic_id, 'Search in Rotated Sorted Array', 'Medium', ARRAY['binary-search','modified'], 'LeetCode', 'Determine which half is sorted, then narrow search.', true, 1),
    (v_user_id, v_topic_id, 'Median of Two Sorted Arrays', 'Hard', ARRAY['binary-search','divide-conquer'], 'LeetCode', 'Binary search on the shorter array. Partition both arrays.', false, 0);

  -- Stack topic
  SELECT id INTO v_topic_id FROM public.dsa_topics WHERE slug = 'stack';
  INSERT INTO public.dsa_questions (user_id, topic_id, title, difficulty, tags, platform, notes, is_solved, revision_count) VALUES
    (v_user_id, v_topic_id, 'Valid Parentheses', 'Easy', ARRAY['stack','matching'], 'LeetCode', 'Push open brackets, pop and match on close brackets.', true, 2),
    (v_user_id, v_topic_id, 'Min Stack', 'Medium', ARRAY['stack','design'], 'LeetCode', 'Maintain a parallel stack tracking min at each level.', true, 1);

  -- ============================================
  -- DSA Playlists
  -- ============================================
  INSERT INTO public.dsa_playlists (user_id, name, description) VALUES
    (v_user_id, 'Blind 75 - Must Do', 'Essential problems from the Blind 75 list'),
    (v_user_id, 'Weak Topics - Revision', 'Problems from topics I need more practice on');

  -- ============================================
  -- LLD Concept Notes
  -- ============================================

  -- SOLID Principles
  SELECT id INTO v_topic_id FROM public.lld_concepts WHERE slug = 'solid-principles';
  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
    (v_user_id, v_topic_id, 'Single Responsibility Principle',
     '## Single Responsibility Principle (SRP)

A class should have only **one reason to change**. Each class should encapsulate a single responsibility.

### Key Benefits
- Easier to understand and maintain
- Reduced coupling between components
- Better testability

### Common Violations
- God classes that do everything
- Mixing business logic with persistence
- UI logic in domain objects',
     '[{"language":"java","code":"// Bad: UserService handles auth, email, AND persistence\nclass UserService {\n  void authenticate(String user, String pass) { ... }\n  void sendEmail(String to, String body) { ... }\n  void saveUser(User u) { ... }\n}\n\n// Good: Separate responsibilities\nclass AuthService { void authenticate(String user, String pass) { ... } }\nclass EmailService { void send(String to, String body) { ... } }\nclass UserRepository { void save(User u) { ... } }","label":"SRP Example"}]'::jsonb,
     ARRAY['solid','design-principles','clean-code']),
    (v_user_id, v_topic_id, 'Open-Closed Principle',
     '## Open-Closed Principle (OCP)

Software entities should be **open for extension** but **closed for modification**.

Use abstractions (interfaces, abstract classes) so new behavior can be added without changing existing code.

### How to Apply
- Use Strategy pattern for varying algorithms
- Use Template Method for varying steps
- Depend on abstractions, not concretions',
     '[{"language":"java","code":"// Use Strategy pattern\ninterface DiscountStrategy {\n  double apply(double price);\n}\n\nclass PercentageDiscount implements DiscountStrategy {\n  double percent;\n  public double apply(double price) { return price * (1 - percent/100); }\n}\n\nclass FlatDiscount implements DiscountStrategy {\n  double amount;\n  public double apply(double price) { return price - amount; }\n}\n\n// Adding new discount = new class, no modification needed","label":"OCP with Strategy"}]'::jsonb,
     ARRAY['solid','design-principles']);

  -- Design Patterns
  SELECT id INTO v_topic_id FROM public.lld_concepts WHERE slug = 'design-patterns';
  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
    (v_user_id, v_topic_id, 'Observer Pattern',
     '## Observer Pattern

Defines a **one-to-many** dependency between objects. When one object (subject) changes state, all dependents (observers) are notified automatically.

### Use Cases
- Event handling systems
- MVC architecture (Model notifies Views)
- Pub/Sub messaging
- Real-time data feeds',
     '[{"language":"typescript","code":"interface Observer {\n  update(data: unknown): void;\n}\n\nclass EventEmitter {\n  private observers: Map<string, Observer[]> = new Map();\n\n  subscribe(event: string, observer: Observer) {\n    const list = this.observers.get(event) ?? [];\n    list.push(observer);\n    this.observers.set(event, list);\n  }\n\n  notify(event: string, data: unknown) {\n    this.observers.get(event)?.forEach(o => o.update(data));\n  }\n}","label":"Observer in TypeScript"}]'::jsonb,
     ARRAY['behavioral','gof','event-driven']),
    (v_user_id, v_topic_id, 'Factory Pattern',
     '## Factory Pattern

Provides an interface for creating objects without specifying exact classes. Lets subclasses decide which class to instantiate.

### Variants
- **Simple Factory**: Single method with switch/if
- **Factory Method**: Subclass overrides creation method
- **Abstract Factory**: Family of related objects',
     '[{"language":"typescript","code":"interface Notification {\n  send(message: string): void;\n}\n\nclass EmailNotification implements Notification {\n  send(msg: string) { console.log(\"Email:\", msg); }\n}\nclass SMSNotification implements Notification {\n  send(msg: string) { console.log(\"SMS:\", msg); }\n}\n\nfunction createNotification(type: string): Notification {\n  switch (type) {\n    case \"email\": return new EmailNotification();\n    case \"sms\": return new SMSNotification();\n    default: throw new Error(\"Unknown type\");\n  }\n}","label":"Simple Factory"}]'::jsonb,
     ARRAY['creational','gof']);

  -- ============================================
  -- LLD Questions
  -- ============================================
  INSERT INTO public.lld_questions (user_id, title, description, difficulty, question_type, tags, code_snippets, notes, is_solved) VALUES
    (v_user_id, 'Design a Parking Lot System', 'Design a parking lot system that can handle multiple floors, different vehicle types, and ticket-based entry/exit.', 'Medium', 'machine_coding',
     ARRAY['oop','design-patterns','state-management'],
     '[{"language":"typescript","code":"enum VehicleType { MOTORCYCLE, CAR, TRUCK }\n\nclass ParkingSpot {\n  id: string;\n  floor: number;\n  type: VehicleType;\n  isOccupied: boolean;\n}\n\nclass ParkingLot {\n  private spots: ParkingSpot[];\n  private tickets: Map<string, ParkingTicket>;\n\n  park(vehicle: Vehicle): ParkingTicket | null { ... }\n  unpark(ticketId: string): number { ... }\n}","label":"Core Classes"}]'::jsonb,
     'Use Strategy pattern for pricing. State pattern for spot availability.', true),
    (v_user_id, 'Design a Library Management System', 'Design a system to manage books, members, borrowing, and returns with fine calculation.', 'Easy', 'interview_problem',
     ARRAY['oop','crud','relationships'],
     '[]'::jsonb,
     'Focus on class relationships: Book, Member, Loan. Use Observer for due date reminders.', false),
    (v_user_id, 'Design an Elevator System', 'Design an elevator system for a building with multiple elevators. Handle requests efficiently.', 'Hard', 'machine_coding',
     ARRAY['oop','scheduling','state-machine'],
     '[]'::jsonb,
     'State pattern for elevator states (IDLE, MOVING_UP, MOVING_DOWN). Strategy for scheduling algorithm (SCAN, LOOK).', false);

  -- ============================================
  -- HLD Concept Notes
  -- ============================================

  -- Scalability topic
  SELECT id INTO v_topic_id FROM public.hld_concept_topics WHERE slug = 'scalability';
  INSERT INTO public.hld_concept_notes (user_id, topic_id, title, content, tags) VALUES
    (v_user_id, v_topic_id, 'Horizontal vs Vertical Scaling',
     '## Scaling Strategies

### Vertical Scaling (Scale Up)
- Add more CPU, RAM, disk to existing machine
- Simpler but has hardware limits
- Single point of failure

### Horizontal Scaling (Scale Out)
- Add more machines to the pool
- Requires load balancer
- Better fault tolerance
- Need to handle data consistency

### When to Choose What
- Start vertical (simpler), move to horizontal as you grow
- Stateless services → easy to scale horizontally
- Stateful services → need session affinity or external state store',
     ARRAY['fundamentals','architecture']);

  -- Caching topic
  SELECT id INTO v_topic_id FROM public.hld_concept_topics WHERE slug = 'caching';
  INSERT INTO public.hld_concept_notes (user_id, topic_id, title, content, tags) VALUES
    (v_user_id, v_topic_id, 'Caching Strategies Overview',
     '## Cache Strategies

### Cache-Aside (Lazy Loading)
1. App checks cache first
2. On miss → fetch from DB → store in cache
3. Pros: Only caches what is needed
4. Cons: Cache miss penalty, stale data possible

### Write-Through
1. App writes to cache AND DB simultaneously
2. Pros: Cache always consistent
3. Cons: Higher write latency

### Write-Behind (Write-Back)
1. App writes to cache only
2. Cache async writes to DB
3. Pros: Low write latency
4. Cons: Risk of data loss if cache crashes

### Cache Invalidation
- **TTL**: Set expiry time
- **Event-based**: Invalidate on write
- **Version-based**: Compare version numbers',
     ARRAY['caching','redis','performance']);

  -- ============================================
  -- HLD Questions
  -- ============================================
  INSERT INTO public.hld_questions (user_id, title, difficulty, tags, answer_template, notes, is_solved) VALUES
    (v_user_id, 'Design a URL Shortener (like bit.ly)', 'Medium',
     ARRAY['hashing','database','api'],
     '{
       "requirements": "## Functional\n- Shorten long URLs to short aliases\n- Redirect short URL to original\n- Custom aliases (optional)\n- Analytics (click count)\n\n## Non-Functional\n- Low latency redirects (<100ms)\n- High availability (99.99%)\n- Short URLs should not be predictable",
       "capacity_estimation": "## Traffic\n- 100M URLs created/month\n- 10:1 read/write ratio → 1B redirects/month\n- ~400 reads/sec, ~40 writes/sec\n\n## Storage\n- 500 bytes/URL × 100M × 12 months × 5 years = ~3.6 TB\n- Cache: 20% of daily reads × 500 bytes ≈ 35 GB",
       "api_design": "## REST API\n```\nPOST /api/shorten\n  Body: { long_url, custom_alias?, expiry? }\n  Response: { short_url, created_at }\n\nGET /:shortCode\n  Response: 301 Redirect to long_url\n\nGET /api/stats/:shortCode\n  Response: { clicks, created_at, long_url }\n```",
       "database_design": "## Schema\n- URLs table: id, short_code (indexed), long_url, user_id, created_at, expires_at\n- Analytics table: id, short_code, timestamp, ip, user_agent\n\n## Choice: NoSQL (DynamoDB/Cassandra)\n- Simple key-value lookups\n- High read throughput\n- Easy horizontal scaling",
       "high_level_design": "Client → Load Balancer → App Servers → Cache (Redis) → Database\n\nFlow:\n1. Write: Generate short code → Store in DB + Cache\n2. Read: Check Cache → If miss, check DB → 301 Redirect",
       "detailed_design": "## Short Code Generation\n- Base62 encoding of auto-increment ID\n- Or MD5/SHA256 hash → take first 7 chars\n- Counter-based with multiple ranges (avoid collision)\n\n## Caching Layer\n- Redis for hot URLs\n- LRU eviction\n- TTL matching URL expiry",
       "scalability": "- Database sharding by short_code hash\n- Read replicas for analytics queries\n- CDN for popular redirects\n- Rate limiting per user/IP",
       "monitoring": "- Redirect latency (p50, p95, p99)\n- Cache hit ratio\n- Error rates (404s, 5xx)\n- Storage growth rate"
     }'::jsonb,
     'Classic interview question. Focus on the encoding algorithm and caching strategy.', true),
    (v_user_id, 'Design Twitter/X News Feed', 'Hard',
     ARRAY['feed','fanout','caching','messaging'],
     '{
       "requirements": "## Functional\n- Post tweets\n- Follow/unfollow users\n- News feed (timeline of followed users tweets)\n- Like and retweet\n\n## Non-Functional\n- Feed generation < 200ms\n- Eventual consistency acceptable\n- Handle celebrity accounts (millions of followers)",
       "capacity_estimation": "## Assumptions\n- 500M users, 200M DAU\n- Each user follows 200 people on average\n- 500M tweets/day\n\n## Storage\n- Tweet: ~300 bytes × 500M/day = 150 GB/day\n- Media: separate object storage",
       "api_design": "",
       "database_design": "",
       "high_level_design": "## Fan-out Approaches\n- **Fan-out on write (push)**: When user tweets, push to all follower feeds\n- **Fan-out on read (pull)**: When user opens feed, fetch from all followed users\n- **Hybrid**: Push for normal users, pull for celebrities",
       "detailed_design": "",
       "scalability": "",
       "monitoring": ""
     }'::jsonb,
     'Hybrid fan-out approach is the key insight. Discuss trade-offs between push vs pull.', false),
    (v_user_id, 'Design a Chat Application (like WhatsApp)', 'Hard',
     ARRAY['websockets','messaging','presence','encryption'],
     '{
       "requirements": "## Functional\n- 1:1 messaging\n- Group chats (up to 256 members)\n- Online/offline status\n- Read receipts\n- Media sharing\n\n## Non-Functional\n- Real-time delivery (<100ms for online users)\n- Message ordering guaranteed\n- End-to-end encryption\n- Offline message delivery",
       "capacity_estimation": "",
       "api_design": "",
       "database_design": "",
       "high_level_design": "",
       "detailed_design": "",
       "scalability": "",
       "monitoring": ""
     }'::jsonb,
     'Focus on WebSocket connection management and message queue for offline delivery.', false);

  RAISE NOTICE 'Sample data seeded successfully for user %', v_user_id;
END $$;
