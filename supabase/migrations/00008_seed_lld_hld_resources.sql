-- ============================================================
-- LLD Design Patterns + GRASP + LLD Questions + HLD Resources
-- Run AFTER 00007_seed_lld_hld_content.sql
-- ============================================================

DO $$
DECLARE
  v_uid UUID;
  v_cid UUID;
  v_tid UUID;
BEGIN
  SELECT id INTO v_uid FROM auth.users LIMIT 1;
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'No user found. Sign up first, then run this.';
  END IF;

  -- ============================================================
  -- LLD: DESIGN PATTERNS (CREATIONAL)
  -- ============================================================
  SELECT id INTO v_cid FROM public.lld_concepts WHERE slug = 'design-patterns-creational';

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_uid, v_cid, 'Singleton Pattern',
   '## Singleton Pattern

Ensures a class has **only one instance** and provides a global point of access to it.

### When to Use
- Database connection pool, Logger, Configuration manager, Thread pool
- When exactly one object is needed to coordinate actions across the system

### Implementation Approaches
1. **Eager initialization**: Instance created at class loading (simplest, thread-safe)
2. **Lazy initialization**: Instance created on first use (saves resources)
3. **Double-checked locking**: Thread-safe lazy init (Java)
4. **Enum singleton**: Best approach in Java (handles serialization + reflection)

### Pitfalls
- Makes unit testing harder (global state)
- Hides dependencies (not passed via constructor)
- Can become a "God object" if overused
- Thread safety issues in naive implementations

### Interview Tip
Know the double-checked locking pattern and why `volatile` is needed in Java. In modern code, prefer dependency injection with a singleton scope over the classic Singleton pattern.',
   '[{"language":"typescript","code":"// TypeScript Singleton (Module pattern - simplest)\nclass DatabasePool {\n  private static instance: DatabasePool;\n  private connections: Connection[] = [];\n\n  private constructor() {\n    // Initialize pool\n  }\n\n  static getInstance(): DatabasePool {\n    if (!DatabasePool.instance) {\n      DatabasePool.instance = new DatabasePool();\n    }\n    return DatabasePool.instance;\n  }\n\n  getConnection(): Connection {\n    // Return available connection from pool\n  }\n}","label":"Singleton in TypeScript"},{"language":"java","code":"// Java: Thread-safe with double-checked locking\npublic class Singleton {\n  private static volatile Singleton instance;\n\n  private Singleton() {}\n\n  public static Singleton getInstance() {\n    if (instance == null) {\n      synchronized (Singleton.class) {\n        if (instance == null) {\n          instance = new Singleton();\n        }\n      }\n    }\n    return instance;\n  }\n}\n\n// Best Java approach: Enum Singleton\npublic enum Logger {\n  INSTANCE;\n  public void log(String msg) { System.out.println(msg); }\n}","label":"Java Thread-safe Singleton"}]'::jsonb,
   ARRAY['creational','singleton','design-pattern']),

  (v_uid, v_cid, 'Factory Method & Abstract Factory',
   '## Factory Method Pattern

Defines an interface for creating an object, but lets **subclasses decide** which class to instantiate. Factory Method lets a class defer instantiation to subclasses.

### When to Use
- When you don''t know ahead of time which concrete class to create
- When you want to centralize object creation logic
- When the creation process involves complex logic or configuration

## Abstract Factory Pattern

Provides an interface for creating **families of related objects** without specifying their concrete classes.

### Factory Method vs Abstract Factory
| Factory Method | Abstract Factory |
|----------------|------------------|
| Creates **one** product | Creates **families** of products |
| Uses inheritance | Uses composition |
| Single method | Multiple factory methods |

### Real-World Examples
- UI toolkit: `createButton()`, `createCheckbox()` for Windows/Mac/Linux
- Database access: `createConnection()`, `createCommand()` for MySQL/PostgreSQL
- Document parser: `createReader()`, `createWriter()` for JSON/XML/CSV',
   '[{"language":"typescript","code":"// Factory Method\ninterface Notification {\n  send(message: string): void;\n}\n\nclass EmailNotification implements Notification {\n  send(message: string) { console.log(`Email: ${message}`); }\n}\nclass SMSNotification implements Notification {\n  send(message: string) { console.log(`SMS: ${message}`); }\n}\nclass PushNotification implements Notification {\n  send(message: string) { console.log(`Push: ${message}`); }\n}\n\nclass NotificationFactory {\n  static create(type: \"email\" | \"sms\" | \"push\"): Notification {\n    switch (type) {\n      case \"email\": return new EmailNotification();\n      case \"sms\": return new SMSNotification();\n      case \"push\": return new PushNotification();\n    }\n  }\n}\n\nconst notif = NotificationFactory.create(\"email\");\nnotif.send(\"Hello!\");","label":"Factory Method"},{"language":"typescript","code":"// Abstract Factory: families of related UI components\ninterface Button { render(): string; }\ninterface Checkbox { render(): string; }\n\n// Abstract Factory\ninterface UIFactory {\n  createButton(): Button;\n  createCheckbox(): Checkbox;\n}\n\n// Concrete Families\nclass MaterialButton implements Button {\n  render() { return \"<MaterialButton/>\"; }\n}\nclass MaterialCheckbox implements Checkbox {\n  render() { return \"<MaterialCheckbox/>\"; }\n}\nclass MaterialUIFactory implements UIFactory {\n  createButton() { return new MaterialButton(); }\n  createCheckbox() { return new MaterialCheckbox(); }\n}\n\n// Client code works with any factory\nfunction buildUI(factory: UIFactory) {\n  const btn = factory.createButton();\n  const cb = factory.createCheckbox();\n  return btn.render() + cb.render();\n}","label":"Abstract Factory"}]'::jsonb,
   ARRAY['creational','factory','abstract-factory','design-pattern']),

  (v_uid, v_cid, 'Builder Pattern',
   '## Builder Pattern

Separates the **construction** of a complex object from its **representation**, allowing the same construction process to create different representations.

### When to Use
- Object has many optional parameters (telescoping constructor anti-pattern)
- Object creation involves multiple steps that can vary
- You need to create immutable objects with many fields

### Structure
1. **Builder** interface with step methods
2. **ConcreteBuilder** implements the steps
3. **Director** (optional) orchestrates the build order
4. **Product** is the complex object being built

### Builder vs Factory
| Builder | Factory |
|---------|---------|
| Step-by-step construction | One-step creation |
| Complex objects with many params | Simple objects, decide which class |
| Returns product at final step | Returns product immediately |

### Interview Tip
The Builder pattern is one of the most commonly used in real codebases (e.g., StringBuilder, HttpRequest.Builder, SQL query builders). Show you know both the GoF version and the fluent/method-chaining version.',
   '[{"language":"typescript","code":"// Fluent Builder (most common in practice)\nclass QueryBuilder {\n  private table = \"\";\n  private conditions: string[] = [];\n  private orderField = \"\";\n  private limitVal = 0;\n\n  from(table: string) { this.table = table; return this; }\n  where(condition: string) { this.conditions.push(condition); return this; }\n  orderBy(field: string) { this.orderField = field; return this; }\n  limit(n: number) { this.limitVal = n; return this; }\n\n  build(): string {\n    let sql = `SELECT * FROM ${this.table}`;\n    if (this.conditions.length) sql += ` WHERE ${this.conditions.join(\" AND \")}`;\n    if (this.orderField) sql += ` ORDER BY ${this.orderField}`;\n    if (this.limitVal) sql += ` LIMIT ${this.limitVal}`;\n    return sql;\n  }\n}\n\nconst query = new QueryBuilder()\n  .from(\"users\")\n  .where(\"age > 18\")\n  .where(\"active = true\")\n  .orderBy(\"name\")\n  .limit(10)\n  .build();\n// SELECT * FROM users WHERE age > 18 AND active = true ORDER BY name LIMIT 10","label":"Fluent Builder"}]'::jsonb,
   ARRAY['creational','builder','design-pattern']);

  -- ============================================================
  -- LLD: DESIGN PATTERNS (STRUCTURAL)
  -- ============================================================
  SELECT id INTO v_cid FROM public.lld_concepts WHERE slug = 'design-patterns-structural';

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_uid, v_cid, 'Adapter & Facade Patterns',
   '## Adapter Pattern

Converts the **interface of a class** into another interface clients expect. Lets classes work together that couldn''t otherwise due to incompatible interfaces.

### Real-World Analogy
A power adapter lets a US plug work in a European socket.

### When to Use
- Integrating a third-party library with a different interface
- Working with legacy code that has an incompatible API
- Wrapping multiple different APIs behind a unified interface

---

## Facade Pattern

Provides a **simplified interface** to a complex subsystem. It doesn''t add new functionality; it just makes the subsystem easier to use.

### Adapter vs Facade
| Adapter | Facade |
|---------|--------|
| Makes incompatible interfaces work together | Simplifies a complex interface |
| Wraps **one** class/interface | Wraps a **subsystem** of classes |
| Changes interface | Simplifies interface |

### Real-World Facade Examples
- jQuery: Facade over DOM APIs
- ORMs: Facade over SQL
- SDK clients: Facade over REST APIs',
   '[{"language":"typescript","code":"// ADAPTER: Make third-party logger work with our interface\ninterface Logger {\n  info(msg: string): void;\n  error(msg: string): void;\n}\n\n// Third-party library with different API\nclass PinoLogger {\n  write(level: string, message: string) { /* ... */ }\n}\n\n// Adapter bridges the gap\nclass PinoAdapter implements Logger {\n  constructor(private pino: PinoLogger) {}\n  info(msg: string) { this.pino.write(\"INFO\", msg); }\n  error(msg: string) { this.pino.write(\"ERROR\", msg); }\n}","label":"Adapter Pattern"},{"language":"typescript","code":"// FACADE: Simplify a complex subsystem\nclass VideoConverter {\n  convert(file: string, format: string) { /* complex */ }\n}\nclass AudioExtractor {\n  extract(file: string) { /* complex */ }\n}\nclass SubtitleEncoder {\n  encode(file: string, lang: string) { /* complex */ }\n}\n\n// Facade provides simple API\nclass MediaFacade {\n  private video = new VideoConverter();\n  private audio = new AudioExtractor();\n  private subs = new SubtitleEncoder();\n\n  processMedia(file: string, format: string, subtitleLang?: string) {\n    this.video.convert(file, format);\n    this.audio.extract(file);\n    if (subtitleLang) this.subs.encode(file, subtitleLang);\n  }\n}","label":"Facade Pattern"}]'::jsonb,
   ARRAY['structural','adapter','facade','design-pattern']),

  (v_uid, v_cid, 'Decorator & Proxy Patterns',
   '## Decorator Pattern

Attaches **additional responsibilities** to an object dynamically. Provides a flexible alternative to subclassing for extending functionality.

### When to Use
- Adding features to objects at runtime (logging, caching, validation)
- When subclassing would create too many classes (combinatorial explosion)
- Java I/O streams are the classic example: `BufferedReader(InputStreamReader(FileInputStream))`

### Structure
- Component interface → ConcreteComponent + Decorator (wraps Component, IS-A Component)
- Decorators are stackable: `new LoggingDecorator(new CachingDecorator(new UserService()))`

---

## Proxy Pattern

Provides a **surrogate or placeholder** for another object to control access to it.

### Types of Proxies
1. **Virtual Proxy**: Lazy initialization (load heavy object on demand)
2. **Protection Proxy**: Access control (check permissions before delegating)
3. **Caching Proxy**: Cache results of expensive operations
4. **Logging Proxy**: Log method calls before/after delegation

### Decorator vs Proxy
| Decorator | Proxy |
|-----------|-------|
| **Enhances** behavior | **Controls access** to the object |
| Client knows it is decorated | Client often doesn''t know it is a proxy |
| Stacks multiple decorators | Usually single proxy wrapping |',
   '[{"language":"typescript","code":"// DECORATOR: Stackable middleware for HTTP handler\ninterface HttpHandler {\n  handle(req: Request): Response;\n}\n\nclass AppHandler implements HttpHandler {\n  handle(req: Request) { return new Response(\"OK\"); }\n}\n\nclass LoggingDecorator implements HttpHandler {\n  constructor(private inner: HttpHandler) {}\n  handle(req: Request) {\n    console.log(`${req.method} ${req.url}`);\n    const res = this.inner.handle(req);\n    console.log(`Response: ${res.status}`);\n    return res;\n  }\n}\n\nclass AuthDecorator implements HttpHandler {\n  constructor(private inner: HttpHandler) {}\n  handle(req: Request) {\n    if (!req.headers.get(\"Authorization\")) {\n      return new Response(\"Unauthorized\", { status: 401 });\n    }\n    return this.inner.handle(req);\n  }\n}\n\n// Stack decorators:\nconst handler = new LoggingDecorator(\n  new AuthDecorator(\n    new AppHandler()\n  )\n);","label":"Decorator Pattern"}]'::jsonb,
   ARRAY['structural','decorator','proxy','design-pattern']);

  -- ============================================================
  -- LLD: DESIGN PATTERNS (BEHAVIORAL)
  -- ============================================================
  SELECT id INTO v_cid FROM public.lld_concepts WHERE slug = 'design-patterns-behavioral';

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_uid, v_cid, 'Observer Pattern',
   '## Observer Pattern

Defines a **one-to-many dependency** between objects so that when one object (subject) changes state, all its dependents (observers) are notified and updated automatically.

### Also Known As
Publish-Subscribe, Event-Listener, Callback

### When to Use
- Event handling systems (UI events, DOM events)
- Notification services (email, push, SMS on state change)
- Data binding (React state, Vue reactivity, Angular change detection)
- Message brokers and event buses

### Structure
- **Subject** (Observable): Maintains a list of observers, notifies them of changes
- **Observer**: Defines an update interface
- **ConcreteSubject**: Stores state, sends notification when state changes
- **ConcreteObserver**: Implements update to react to changes

### Push vs Pull Model
- **Push**: Subject sends detailed data in the notification
- **Pull**: Subject sends minimal notification; observer queries for what it needs

### Interview Tip
The Observer pattern is fundamental to reactive programming and event-driven architectures. Know how it relates to RxJS, event emitters in Node.js, and React''s state management.',
   '[{"language":"typescript","code":"// Observer with TypeScript generics\ntype Listener<T> = (data: T) => void;\n\nclass EventEmitter<Events extends Record<string, unknown>> {\n  private listeners = new Map<keyof Events, Set<Listener<any>>>();\n\n  on<K extends keyof Events>(event: K, listener: Listener<Events[K]>) {\n    if (!this.listeners.has(event)) this.listeners.set(event, new Set());\n    this.listeners.get(event)!.add(listener);\n    return () => this.listeners.get(event)!.delete(listener); // unsubscribe\n  }\n\n  emit<K extends keyof Events>(event: K, data: Events[K]) {\n    this.listeners.get(event)?.forEach(fn => fn(data));\n  }\n}\n\n// Usage\ninterface StoreEvents {\n  userLoggedIn: { userId: string };\n  cartUpdated: { itemCount: number };\n}\n\nconst store = new EventEmitter<StoreEvents>();\nconst unsub = store.on(\"cartUpdated\", ({ itemCount }) => {\n  console.log(`Cart now has ${itemCount} items`);\n});\nstore.emit(\"cartUpdated\", { itemCount: 3 });","label":"Type-safe Observer"}]'::jsonb,
   ARRAY['behavioral','observer','event-driven','design-pattern']),

  (v_uid, v_cid, 'Strategy & State Patterns',
   '## Strategy Pattern

Defines a **family of algorithms**, encapsulates each one, and makes them **interchangeable**. Strategy lets the algorithm vary independently from the clients that use it.

### When to Use
- Multiple algorithms for the same task (sorting, compression, pricing)
- Want to eliminate conditional statements (if/else, switch)
- Need to swap behavior at runtime

### Real-World Examples
- Payment processing: CreditCard, PayPal, Crypto strategies
- Compression: ZIP, GZIP, RAR strategies
- Sorting: QuickSort, MergeSort, HeapSort strategies

---

## State Pattern

Allows an object to **alter its behavior** when its internal state changes. The object will appear to change its class.

### Strategy vs State
| Strategy | State |
|----------|-------|
| Client **chooses** the algorithm | Object **transitions** between states |
| Strategies are independent | States know about each other (transitions) |
| No state transitions | State changes trigger behavior changes |

### Classic State Example
- Vending machine: HasMoney → Dispensing → NoCoin
- TCP connection: Listen → Established → Closed
- Order: Created → Paid → Shipped → Delivered',
   '[{"language":"typescript","code":"// STRATEGY: Interchangeable pricing algorithms\ninterface PricingStrategy {\n  calculate(basePrice: number): number;\n}\n\nclass RegularPricing implements PricingStrategy {\n  calculate(basePrice: number) { return basePrice; }\n}\nclass PremiumPricing implements PricingStrategy {\n  calculate(basePrice: number) { return basePrice * 0.8; } // 20% off\n}\nclass HolidayPricing implements PricingStrategy {\n  calculate(basePrice: number) { return basePrice * 0.5; } // 50% off\n}\n\nclass ShoppingCart {\n  constructor(private pricing: PricingStrategy) {}\n  setPricing(p: PricingStrategy) { this.pricing = p; }\n  checkout(items: { price: number }[]) {\n    return items.reduce((sum, i) => sum + this.pricing.calculate(i.price), 0);\n  }\n}\n\nconst cart = new ShoppingCart(new RegularPricing());\ncart.setPricing(new HolidayPricing()); // swap at runtime","label":"Strategy Pattern"}]'::jsonb,
   ARRAY['behavioral','strategy','state','design-pattern']);

  -- ============================================================
  -- LLD: GRASP PRINCIPLES
  -- ============================================================
  SELECT id INTO v_cid FROM public.lld_concepts WHERE slug = 'grasp-principles';

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_uid, v_cid, 'GRASP Principles Overview',
   '## GRASP: General Responsibility Assignment Software Patterns

GRASP provides **guidelines for assigning responsibilities** to classes and objects in object-oriented design. Created by Craig Larman.

### The 9 GRASP Principles

| Principle | Core Idea |
|-----------|-----------|
| **Information Expert** | Assign responsibility to the class that has the information needed |
| **Creator** | Assign class B the responsibility to create A if B contains/aggregates/records A |
| **Controller** | Assign a non-UI class to handle system events (use case controller) |
| **Low Coupling** | Minimize dependencies between classes |
| **High Cohesion** | Keep related responsibilities together in one class |
| **Polymorphism** | Use polymorphism to handle alternatives based on type |
| **Pure Fabrication** | Create a class that doesn''t represent a domain concept to achieve low coupling/high cohesion |
| **Indirection** | Assign responsibility to an intermediate object to decouple |
| **Protected Variations** | Wrap unstable areas behind stable interfaces |

### Most Important for Interviews
1. **Information Expert**: Who should calculate the order total? The `Order` class -- it has the line items
2. **Low Coupling + High Cohesion**: These two go hand in hand and are the most universal design principles
3. **Creator**: Helps decide where to put `new` statements

### GRASP vs SOLID
- **GRASP** focuses on **responsibility assignment** -- where to put code
- **SOLID** focuses on **module structure** -- how to organize code
- They are complementary, not competing. Use both.',
   '[{"language":"typescript","code":"// INFORMATION EXPERT: Order knows its items, so it calculates total\nclass OrderItem {\n  constructor(public product: string, public price: number, public qty: number) {}\n  subtotal() { return this.price * this.qty; } // Expert: item knows its own subtotal\n}\n\nclass Order {\n  private items: OrderItem[] = [];\n  addItem(item: OrderItem) { this.items.push(item); }\n  \n  // Expert: Order has the items, so it calculates the total\n  total() { return this.items.reduce((sum, i) => sum + i.subtotal(), 0); }\n}\n\n// CREATOR: Order creates OrderItems (it aggregates them)\nclass OrderService {\n  createOrder(cartItems: CartItem[]): Order {\n    const order = new Order();\n    for (const item of cartItems) {\n      order.addItem(new OrderItem(item.name, item.price, item.qty));\n    }\n    return order;\n  }\n}","label":"Information Expert & Creator"}]'::jsonb,
   ARRAY['grasp','responsibility-assignment','design-principles']);

  -- ============================================================
  -- LLD QUESTIONS (Machine Coding / Interview Problems)
  -- ============================================================
  INSERT INTO public.lld_questions (user_id, title, description, difficulty, question_type, tags, notes, is_solved) VALUES
  (v_uid, 'Design a Parking Lot', 'Design an object-oriented parking lot system that supports multiple vehicle types, multiple floors, and different parking spot sizes.', 'Medium', 'machine_coding', ARRAY['oop','design-patterns','state'], 'Key classes: ParkingLot, Floor, ParkingSpot, Vehicle, Ticket. Use Strategy for pricing, Observer for availability updates.', false),
  (v_uid, 'Design an Elevator System', 'Design an elevator system for a building with multiple elevators. Handle requests, scheduling, and direction optimization.', 'Hard', 'machine_coding', ARRAY['oop','state-pattern','scheduling'], 'State pattern for elevator states (Idle, MovingUp, MovingDown). Strategy for scheduling (SCAN, LOOK, SSTF). Observer for floor displays.', false),
  (v_uid, 'Design a Tic-Tac-Toe Game', 'Design a Tic-Tac-Toe game that supports nxn board size and k-in-a-row win condition.', 'Easy', 'machine_coding', ARRAY['oop','game-design'], 'Board class with 2D array, Player class, Game controller. Check win after each move using row/col/diagonal sums.', false),
  (v_uid, 'Design a Snake and Ladder Game', 'Design the classic Snake and Ladder board game supporting multiple players.', 'Easy', 'machine_coding', ARRAY['oop','game-design','simulation'], 'Board with snakes/ladders map, Dice, Player, Game loop. Use Strategy for different dice types.', false),
  (v_uid, 'Design a Library Management System', 'Design a system to manage books, members, borrowing, returns, and fines.', 'Medium', 'machine_coding', ARRAY['oop','crud','state'], 'Book, Member, Loan classes. State pattern for book (Available, Borrowed, Reserved). Observer for due date reminders.', false),
  (v_uid, 'Design an ATM Machine', 'Design the software for an ATM that handles authentication, balance inquiry, withdrawal, deposit, and transfer.', 'Medium', 'machine_coding', ARRAY['oop','state-pattern','chain-of-responsibility'], 'State pattern for ATM states. Chain of Responsibility for cash dispensing (100s, 50s, 20s). Strategy for authentication.', false),
  (v_uid, 'Design a Vending Machine', 'Design a vending machine that handles product selection, payment, and dispensing.', 'Medium', 'machine_coding', ARRAY['oop','state-pattern'], 'Classic State pattern example: IdleState, HasMoneyState, DispensingState. Products with slots, inventory tracking.', false),
  (v_uid, 'Design a Chess Game', 'Design an object-oriented chess game with all standard rules including castling, en passant, and promotion.', 'Hard', 'machine_coding', ARRAY['oop','strategy-pattern','game-design'], 'Piece hierarchy with polymorphic move validation. Board as 8x8 grid. Command pattern for move history/undo.', false),
  (v_uid, 'Design a Hotel Booking System', 'Design a hotel room booking system with different room types, search, and reservation management.', 'Medium', 'machine_coding', ARRAY['oop','booking','strategy'], 'Room, Reservation, Guest, Hotel classes. Strategy for pricing (seasonal, dynamic). Observer for booking confirmations.', false),
  (v_uid, 'Design a Splitwise-like Expense Sharing App', 'Design a system to split expenses among groups, track balances, and simplify debts.', 'Medium', 'interview_problem', ARRAY['oop','graph','strategy'], 'User, Group, Expense, Split classes. Strategy for split types (Equal, Exact, Percentage). Debt simplification using graph/greedy.', false),
  (v_uid, 'Design an Online Shopping Cart', 'Design a shopping cart system with products, cart, discounts, and checkout.', 'Easy', 'machine_coding', ARRAY['oop','strategy','observer'], 'Cart, CartItem, Product, Discount classes. Strategy for discount types (percentage, flat, BOGO). Observer for price updates.', false),
  (v_uid, 'Design a Rate Limiter', 'Design a rate limiter that supports multiple algorithms: Fixed Window, Sliding Window, Token Bucket, Leaky Bucket.', 'Medium', 'interview_problem', ARRAY['design-pattern','strategy','system-design'], 'Strategy pattern for different algorithms. Interface: boolean allowRequest(userId). Track timestamps/tokens per user.', false);

  -- ============================================================
  -- HLD CONCEPT NOTES
  -- ============================================================

  -- ************************************************************
  -- SCALABILITY
  -- ************************************************************
  SELECT id INTO v_tid FROM public.hld_concept_topics WHERE slug = 'scalability';

  INSERT INTO public.hld_concept_notes (user_id, topic_id, title, content, tags) VALUES
  (v_uid, v_tid, 'Horizontal vs Vertical Scaling',
   '## Scaling Strategies

### Vertical Scaling (Scale Up)
- Add more power to existing machine (CPU, RAM, SSD)
- **Pros**: Simple, no code changes, no distributed complexity
- **Cons**: Hardware limits, single point of failure, expensive at high end
- **Use when**: Database reads are bottleneck, small-medium traffic

### Horizontal Scaling (Scale Out)
- Add more machines to the pool
- **Pros**: Near-infinite scaling, fault tolerance, cost-effective at scale
- **Cons**: Distributed systems complexity, data consistency challenges
- **Use when**: Stateless services, high traffic, need high availability

### Key Concepts
- **Stateless services**: Easy to scale horizontally (any instance can handle any request)
- **Stateful services**: Require sticky sessions or externalized state (Redis, DB)
- **Database scaling**: Read replicas (horizontal reads), sharding (horizontal writes)

### Scaling Metrics
- **Throughput**: Requests per second (RPS)
- **Latency**: Response time (p50, p95, p99)
- **Availability**: Uptime percentage (99.9% = 8.76 hours downtime/year)',
   ARRAY['scalability','fundamentals','system-design']),

  (v_uid, v_tid, 'System Design Numbers to Know',
   '## Back-of-the-Envelope Estimation

### Latency Numbers (approximate)
| Operation | Time |
|-----------|------|
| L1 cache reference | 0.5 ns |
| L2 cache reference | 7 ns |
| RAM reference | 100 ns |
| SSD random read | 150 us |
| HDD seek | 10 ms |
| Network round trip (same datacenter) | 0.5 ms |
| Network round trip (cross-continent) | 150 ms |

### Throughput Estimates
| System | Throughput |
|--------|-----------|
| Single web server | ~1K-10K RPS |
| Single SQL database | ~1K-5K queries/s |
| Redis | ~100K ops/s |
| Kafka | ~1M messages/s per partition |

### Storage Estimates
- 1 character = 1-4 bytes (UTF-8)
- Average tweet = ~300 bytes
- Average image = ~300 KB
- Average video minute = ~50 MB
- 1 million users x 1 KB profile = ~1 GB

### Power of 2 Quick Reference
| Power | Value | Approx |
|-------|-------|--------|
| 10 | 1,024 | ~1 Thousand |
| 20 | 1,048,576 | ~1 Million |
| 30 | ~1 Billion | ~1 Billion |
| 40 | ~1 Trillion | ~1 Trillion |',
   ARRAY['scalability','estimation','numbers','system-design']);

  -- ************************************************************
  -- CACHING
  -- ************************************************************
  SELECT id INTO v_tid FROM public.hld_concept_topics WHERE slug = 'caching';

  INSERT INTO public.hld_concept_notes (user_id, topic_id, title, content, tags) VALUES
  (v_uid, v_tid, 'Caching Strategies',
   '## Caching Strategies

### Cache-Aside (Lazy Loading)
1. App checks cache first
2. On cache miss, app reads from DB
3. App writes the data to cache
- **Pros**: Only requested data is cached, cache failure is not fatal
- **Cons**: Cache miss = 3 round trips, data can become stale

### Write-Through
1. App writes to cache
2. Cache synchronously writes to DB
- **Pros**: Data always consistent
- **Cons**: Higher write latency, cache may fill with rarely-read data

### Write-Behind (Write-Back)
1. App writes to cache
2. Cache asynchronously writes to DB (batched)
- **Pros**: Low write latency, batching reduces DB load
- **Cons**: Risk of data loss if cache crashes before flush

### Read-Through
1. Cache sits between app and DB
2. On miss, cache loads from DB automatically
- **Pros**: App code is simpler (just reads from cache)
- **Cons**: First request is always slow

### Cache Eviction Policies
- **LRU** (Least Recently Used): Evict the oldest-accessed item
- **LFU** (Least Frequently Used): Evict the least-accessed item
- **TTL** (Time-to-Live): Expire after a fixed duration
- **FIFO**: First in, first out

### Where to Cache
1. **Client-side**: Browser cache, CDN
2. **Application-level**: In-memory (Map), Redis, Memcached
3. **Database-level**: Query cache, buffer pool
4. **CDN**: Static assets, API responses',
   ARRAY['caching','redis','performance','system-design']);

  -- ************************************************************
  -- LOAD BALANCING
  -- ************************************************************
  SELECT id INTO v_tid FROM public.hld_concept_topics WHERE slug = 'load-balancing';

  INSERT INTO public.hld_concept_notes (user_id, topic_id, title, content, tags) VALUES
  (v_uid, v_tid, 'Load Balancing Fundamentals',
   '## Load Balancing

Distributes incoming traffic across multiple servers to ensure no single server bears too much load.

### Load Balancing Algorithms
1. **Round Robin**: Rotate through servers in order
2. **Weighted Round Robin**: Servers get requests proportional to their weight/capacity
3. **Least Connections**: Send to the server with fewest active connections
4. **IP Hash**: Hash client IP to consistently route to the same server
5. **Least Response Time**: Send to the fastest responding server

### Layers of Load Balancing
- **L4 (Transport)**: Routes based on IP + port. Fast but no content awareness. (e.g., AWS NLB)
- **L7 (Application)**: Routes based on HTTP headers, URL path, cookies. Slower but flexible. (e.g., AWS ALB, Nginx)

### Health Checks
- **Active**: Load balancer periodically pings servers (HTTP GET /health)
- **Passive**: Monitor responses; remove servers that return errors
- Unhealthy servers are removed from the pool, re-added when healthy

### High Availability
- **Active-Passive**: One LB active, one standby (failover)
- **Active-Active**: Both handle traffic (DNS-based or floating IP)

### Common Tools
- **Hardware**: F5, Citrix NetScaler
- **Software**: Nginx, HAProxy, Envoy, Traefik
- **Cloud**: AWS ALB/NLB, GCP Load Balancer, Azure LB',
   ARRAY['load-balancing','infrastructure','system-design']);

  -- ************************************************************
  -- DATABASE DESIGN
  -- ************************************************************
  SELECT id INTO v_tid FROM public.hld_concept_topics WHERE slug = 'database-design';

  INSERT INTO public.hld_concept_notes (user_id, topic_id, title, content, tags) VALUES
  (v_uid, v_tid, 'SQL vs NoSQL Decision Guide',
   '## SQL vs NoSQL

### SQL (Relational Databases)
- **Structure**: Fixed schema, tables with rows and columns
- **Examples**: PostgreSQL, MySQL, Oracle, SQL Server
- **Best for**: Complex queries, JOINs, transactions (ACID), structured data
- **Scale**: Vertical primarily; read replicas for horizontal read scaling

### NoSQL Types
| Type | Examples | Best For |
|------|----------|----------|
| **Key-Value** | Redis, DynamoDB | Caching, sessions, simple lookups |
| **Document** | MongoDB, Firestore | Flexible schemas, nested data, rapid development |
| **Wide-Column** | Cassandra, HBase | Time-series, high write throughput, distributed |
| **Graph** | Neo4j, Neptune | Relationships, social networks, recommendations |

### Decision Framework
Choose **SQL** when:
- You need ACID transactions (banking, e-commerce)
- Data is structured and relationships are important
- Complex queries with JOINs are needed
- Data integrity is critical

Choose **NoSQL** when:
- Schema changes frequently (rapid iteration)
- Massive write throughput needed (logs, IoT)
- Horizontal scaling is a must
- Data is denormalized or hierarchical

### CAP Theorem Implications
- **SQL**: Typically CP (Consistent + Partition-tolerant)
- **NoSQL**: Often AP (Available + Partition-tolerant) or tunable',
   ARRAY['database','sql','nosql','system-design']);

  -- ************************************************************
  -- MESSAGE QUEUES
  -- ************************************************************
  SELECT id INTO v_tid FROM public.hld_concept_topics WHERE slug = 'message-queues';

  INSERT INTO public.hld_concept_notes (user_id, topic_id, title, content, tags) VALUES
  (v_uid, v_tid, 'Message Queues & Event-Driven Architecture',
   '## Message Queues

A message queue is a form of **asynchronous communication** where producers send messages to a queue and consumers process them independently.

### Why Use Message Queues?
1. **Decoupling**: Producer and consumer don''t need to know about each other
2. **Buffering**: Handle traffic spikes by queuing requests
3. **Async Processing**: Offload slow operations (email, image processing)
4. **Reliability**: Messages persist until processed (at-least-once delivery)

### Queue vs Pub/Sub
| Message Queue | Pub/Sub |
|---------------|---------|
| One consumer per message | Many consumers per message |
| Point-to-point | Broadcast |
| Work distribution | Event notification |
| RabbitMQ, SQS | Kafka, SNS, Redis Pub/Sub |

### Key Concepts
- **At-most-once**: Fire and forget (may lose messages)
- **At-least-once**: Retry until acknowledged (may duplicate)
- **Exactly-once**: Hardest to achieve (Kafka with idempotent producers)

### Popular Tools
| Tool | Best For |
|------|----------|
| **Kafka** | High-throughput event streaming, log aggregation |
| **RabbitMQ** | Complex routing, priority queues, traditional messaging |
| **SQS** | Simple cloud queue, serverless integration |
| **Redis Streams** | Lightweight streaming with existing Redis |

### When NOT to Use
- Synchronous request-response needed (use HTTP/gRPC)
- Simple CRUD with no processing delay
- Adds operational complexity (monitoring, dead letter queues)',
   ARRAY['message-queue','kafka','event-driven','system-design']);

  -- ************************************************************
  -- MICROSERVICES
  -- ************************************************************
  SELECT id INTO v_tid FROM public.hld_concept_topics WHERE slug = 'microservices';

  INSERT INTO public.hld_concept_notes (user_id, topic_id, title, content, tags) VALUES
  (v_uid, v_tid, 'Microservices Architecture',
   '## Microservices vs Monolith

### Monolith
- Single deployable unit containing all functionality
- **Pros**: Simple to develop, test, deploy initially; easy debugging
- **Cons**: Scaling is all-or-nothing, deployment risk, technology lock-in

### Microservices
- Each service is independently deployable, owns its data, has a single responsibility
- **Pros**: Independent scaling, technology diversity, team autonomy, fault isolation
- **Cons**: Distributed systems complexity, network latency, data consistency challenges

### When to Use Microservices
- Large team (multiple teams working independently)
- Different parts of the system have different scaling needs
- Need technology diversity (ML service in Python, API in Go)
- The monolith has become a bottleneck for deployment speed

### Key Patterns
| Pattern | Purpose |
|---------|---------|
| **API Gateway** | Single entry point, routing, auth, rate limiting |
| **Service Discovery** | Services find each other (Consul, Eureka) |
| **Circuit Breaker** | Prevent cascade failures (Hystrix, Resilience4j) |
| **Saga** | Distributed transactions across services |
| **CQRS** | Separate read and write models |
| **Event Sourcing** | Store events instead of current state |

### Communication
- **Synchronous**: REST, gRPC (request-response)
- **Asynchronous**: Message queues, event bus (fire-and-forget)
- **Rule of thumb**: Prefer async for cross-service communication',
   ARRAY['microservices','architecture','system-design']);

  -- ============================================================
  -- HLD QUESTIONS (System Design Problems)
  -- ============================================================
  INSERT INTO public.hld_questions (user_id, title, difficulty, tags, answer_template, notes, is_solved) VALUES
  (v_uid, 'Design a URL Shortener (TinyURL)', 'Easy', ARRAY['hashing','database','caching'],
   '{"requirements":"Shorten long URLs to short 6-8 char codes. Redirect short URL to original. Track click analytics. Handle 100M URLs, 1B redirects/month.","capacity_estimation":"Write: ~40 URLs/s. Read: ~400 redirects/s (10:1 read:write). Storage: 500 bytes/URL x 100M = 50GB/5 years.","api_design":"POST /api/shorten {longUrl} -> {shortUrl}. GET /{shortCode} -> 301 Redirect.","database_design":"URLs table: id, short_code (indexed), long_url, created_at, user_id, click_count. Use NoSQL (DynamoDB) or SQL with read replicas.","high_level_design":"Client -> API Gateway -> URL Service -> DB + Cache (Redis). Redirect: check cache first, then DB.","detailed_design":"Hash generation: Base62 encoding of auto-increment ID or MD5 hash truncated to 6 chars. Use counter-based approach to avoid collisions. Cache hot URLs in Redis with TTL.","scalability":"Read replicas for DB. Redis cluster for caching. CDN for static content. Partition by short_code hash.","monitoring":"Track: redirect latency (p99), cache hit rate, URL creation rate, error rate (404s). Alert on high error rates."}'::jsonb,
   'Classic system design interview question. Focus on hashing strategy and read-heavy optimization.', false),

  (v_uid, 'Design a Chat Application (WhatsApp)', 'Medium', ARRAY['websocket','message-queue','real-time'],
   '{"requirements":"1-on-1 and group messaging. Read receipts. Online/offline status. Media sharing. Message history. 500M DAU.","capacity_estimation":"Messages: 40 msgs/user/day = 20B msgs/day. Storage: 100 bytes/msg = 2TB/day. Connections: 500M concurrent WebSocket connections.","api_design":"WebSocket for real-time. REST for history, auth, media upload. WS events: send_message, message_received, typing, read_receipt.","database_design":"Messages: message_id, chat_id, sender_id, content, timestamp, status. Use Cassandra (write-heavy, time-series). User presence in Redis.","high_level_design":"Client <-> WebSocket Gateway <-> Chat Service <-> Message Queue (Kafka) <-> Storage. Presence Service via Redis pub/sub.","detailed_design":"WebSocket connection manager maps userId -> server. For offline users, store messages and push via notification service. Group messages: fan-out on write (small groups) or fan-out on read (large groups).","scalability":"Shard by chat_id. WebSocket servers behind L4 load balancer. Kafka for async message processing. CDN for media.","monitoring":"Message delivery latency, WebSocket connection count, message queue lag, media upload success rate."}'::jsonb,
   'Focus on real-time delivery, offline handling, and group messaging fan-out strategy.', false),

  (v_uid, 'Design a News Feed (Facebook/Twitter)', 'Hard', ARRAY['fan-out','caching','ranking'],
   '{"requirements":"Users post content. Followers see posts in feed. Feed ranked by relevance/time. Support 500M users, 10M posts/day.","capacity_estimation":"Feed reads: 500M users x 10 reads/day = 5B reads/day (~58K RPS). Posts: 10M/day (~115/s). Feed size: top 500 posts per user.","api_design":"POST /api/posts {content, media}. GET /api/feed?cursor=X&limit=20. GET /api/posts/{id}.","database_design":"Posts table, Followers table (adjacency list), Feed cache (per-user sorted set in Redis). Media in object storage (S3).","high_level_design":"Post Service -> Fan-out Service -> Feed Cache (Redis). Read path: Feed Service reads from cache, falls back to DB + ranking.","detailed_design":"Fan-out on write for normal users (push model): when user posts, write to all followers'' feed caches. Fan-out on read for celebrities (pull model): fetch and merge at read time. Hybrid approach for best results.","scalability":"Shard feed cache by user_id. Separate celebrity and normal user paths. Async fan-out via Kafka. Ranking ML model runs offline, scores cached.","monitoring":"Feed generation latency, fan-out queue depth, cache hit rate, post ingestion rate."}'::jsonb,
   'Key decision: fan-out on write vs read. Hybrid approach is the best answer. Celebrity problem is the gotcha.', false),

  (v_uid, 'Design a Rate Limiter', 'Easy', ARRAY['rate-limiting','distributed-systems','redis'],
   '{"requirements":"Limit API requests per user/IP. Support multiple rate limiting rules. Distributed across servers. Low latency (<1ms overhead).","capacity_estimation":"1M active users. Each request needs 1 rate limit check. Peak: 100K RPS.","api_design":"Middleware: checkRateLimit(userId, endpoint) -> allow/deny. Config: {userId, endpoint, maxRequests, windowSec}.","database_design":"Redis: key = rate_limit:{userId}:{endpoint}, value = counter or sorted set of timestamps. TTL = window size.","high_level_design":"Client -> API Gateway -> Rate Limiter (Redis) -> Backend Service. Rate limit rules in config store.","detailed_design":"Algorithms: (1) Fixed Window: counter per time window. (2) Sliding Window Log: sorted set of timestamps. (3) Token Bucket: tokens refill at fixed rate. (4) Sliding Window Counter: weighted combination of current and previous window. Token Bucket is most flexible.","scalability":"Redis cluster for distributed counting. Race conditions: use Redis Lua scripts for atomic check-and-increment. Local cache for rate limit rules.","monitoring":"Rate limit hits per user/endpoint, false positive rate, Redis latency, rule configuration changes."}'::jsonb,
   'Know all 4 algorithms. Token Bucket is most commonly used. Redis Lua scripts for atomicity.', false),

  (v_uid, 'Design a Notification System', 'Medium', ARRAY['message-queue','push-notification','email'],
   '{"requirements":"Send notifications via email, SMS, push. Support priorities (urgent vs batched). Template management. Delivery tracking. 10M notifications/day.","capacity_estimation":"10M/day = ~115 notifs/sec average, 1K/sec peak. Storage: 500 bytes/notif = 5GB/day.","api_design":"POST /api/notifications {userId, type, channel, template, data, priority}. GET /api/notifications/{userId} (history). PUT /api/preferences/{userId}.","database_design":"Notifications table: id, user_id, channel, template_id, data, status, sent_at. User preferences: channels enabled, quiet hours. Templates table.","high_level_design":"API -> Validation -> Priority Queue (Kafka) -> Channel Workers (Email/SMS/Push) -> Delivery Tracking.","detailed_design":"Priority queues: urgent (real-time), high (within 1 min), normal (batched every 5 min). Each channel has dedicated worker pool. Retry with exponential backoff. Dead letter queue for failures. User preference check before sending.","scalability":"Kafka partitions per channel. Separate worker pools scale independently. Rate limit per channel (email providers have limits). Batch similar notifications.","monitoring":"Delivery rate per channel, bounce/failure rates, queue depth, latency p99, opt-out rates."}'::jsonb,
   'Focus on priority handling, multi-channel delivery, and user preferences. Kafka is the backbone.', false),

  (v_uid, 'Design a Distributed Cache (Redis)', 'Hard', ARRAY['caching','distributed-systems','consistent-hashing'],
   '{"requirements":"Key-value store with sub-millisecond latency. Support eviction policies. Handle 1M ops/sec. Data replication for HA.","capacity_estimation":"1M ops/sec peak. 10M keys avg. Average value: 1KB. Total memory: ~10GB per node. Need 5+ nodes for HA.","api_design":"GET(key) -> value. SET(key, value, ttl). DELETE(key). MGET(keys[]). Support atomic operations (INCR, SETNX).","database_design":"In-memory hash table. Eviction: LRU (doubly linked list + hash map). Persistence: RDB snapshots + AOF logs. Data types: String, List, Set, SortedSet, Hash.","high_level_design":"Client -> Consistent Hashing -> Cache Node -> Replication to Replica. Client-side routing or proxy-based routing.","detailed_design":"Consistent hashing with virtual nodes for even distribution. Master-replica replication (async by default). Cluster mode: hash slots (16384) distributed across nodes. Pipeline and batch operations for throughput.","scalability":"Add nodes: rehash only K/N keys (consistent hashing). Replication factor of 2-3. Sentinel for automatic failover. Read from replicas for read-heavy workloads.","monitoring":"Memory usage, hit/miss ratio, eviction rate, replication lag, slow queries, connection count."}'::jsonb,
   'Focus on consistent hashing, eviction policies (LRU implementation), and replication strategies.', false);

  RAISE NOTICE 'LLD Design Patterns + GRASP + LLD Questions + HLD Resources seeded for user %', v_uid;
END $$;
