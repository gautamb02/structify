-- ============================================================
-- Comprehensive LLD + HLD Seed Data
-- Provides study notes and interview questions for all topics
-- ============================================================

DO $$
DECLARE
  v_user_id UUID;
  v_concept_id UUID;
  v_topic_id UUID;
BEGIN
  SELECT id INTO v_user_id FROM auth.users LIMIT 1;
  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'No user found. Please sign up first, then run this script.';
  END IF;

  -- ============================================================
  -- LLD CONCEPT NOTES
  -- ============================================================

  -- ************************************************************
  -- SOLID PRINCIPLES
  -- ************************************************************
  SELECT id INTO v_concept_id FROM public.lld_concepts WHERE slug = 'solid-principles';

  -- Note: SRP and OCP already exist in 00006, so we add LSP, ISP, DIP

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_user_id, v_concept_id, 'Liskov Substitution Principle',
   '## Liskov Substitution Principle (LSP)

Objects of a superclass should be **replaceable with objects of its subclasses** without breaking the application. If S is a subtype of T, then objects of type T may be replaced with objects of type S without altering the correctness of the program.

### Core Rules
- Subclass must not **strengthen preconditions** (accept less input)
- Subclass must not **weaken postconditions** (return weaker guarantees)
- Subclass must preserve the **invariants** of the parent class
- Subclass methods should not throw **new exceptions** the parent did not

### Classic Violation: Rectangle-Square Problem
A Square IS-A Rectangle mathematically, but in code, if `Rectangle` has independent `setWidth()` and `setHeight()`, then `Square` (which forces width == height) violates LSP because calling `setWidth()` on a Square unexpectedly changes height too.

### How to Fix LSP Violations
1. **Favor composition over inheritance** -- use "has-a" instead of "is-a"
2. **Program to interfaces** -- define contracts that both can satisfy independently
3. **Use the "Tell, Don''t Ask" principle** -- push behavior into the objects

### Interview Tip
LSP is the most commonly misunderstood SOLID principle. The key insight is that **behavioral compatibility** matters, not just structural compatibility. A subclass can add new methods but must honor all behavioral contracts of the parent.',
   '[{"language":"java","code":"// VIOLATION: Square breaks Rectangle contract\nclass Rectangle {\n  protected int width, height;\n  void setWidth(int w) { this.width = w; }\n  void setHeight(int h) { this.height = h; }\n  int area() { return width * height; }\n}\n\nclass Square extends Rectangle {\n  // Violates LSP: changes both dimensions\n  void setWidth(int w) { this.width = w; this.height = w; }\n  void setHeight(int h) { this.width = h; this.height = h; }\n}\n\n// Client code breaks:\nvoid resize(Rectangle r) {\n  r.setWidth(5);\n  r.setHeight(10);\n  assert r.area() == 50; // Fails for Square! area = 100\n}","label":"LSP Violation"},{"language":"java","code":"// FIX: Use a common interface\ninterface Shape {\n  int area();\n}\n\nclass Rectangle implements Shape {\n  private final int width, height;\n  Rectangle(int w, int h) { this.width = w; this.height = h; }\n  int area() { return width * height; }\n}\n\nclass Square implements Shape {\n  private final int side;\n  Square(int s) { this.side = s; }\n  int area() { return side * side; }\n}\n// Now they are siblings, not parent-child","label":"LSP Fix"}]'::jsonb,
   ARRAY['solid','design-principles','inheritance']);

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_user_id, v_concept_id, 'Interface Segregation Principle',
   '## Interface Segregation Principle (ISP)

**No client should be forced to depend on methods it does not use.** Instead of one fat interface, create multiple smaller, focused interfaces.

### Why ISP Matters
- Fat interfaces create **unnecessary coupling** -- a change to an unused method forces recompilation
- Implementing classes end up with **dummy/empty method implementations**
- Violating ISP often indicates a violation of SRP too

### Signs of ISP Violation
- Interfaces with 10+ methods
- Implementing classes that throw `UnsupportedOperationException`
- Methods that only make sense for some implementors
- Parameters or return types that are always null for certain implementations

### How to Apply ISP
1. **Split by client need** -- group methods by which clients use them
2. **Role interfaces** -- name interfaces by the role they represent (e.g., `Printable`, `Serializable`)
3. **Compose interfaces** -- a class can implement multiple small interfaces
4. **Use the adapter pattern** if you cannot change the existing fat interface

### Real-World Example
Java''s `Collection` hierarchy: `Iterable`, `Collection`, `List`, `Set`, `Queue` are separate interfaces rather than one giant `DataStructure` interface.',
   '[{"language":"typescript","code":"// BAD: Fat interface forces unnecessary implementations\ninterface Worker {\n  work(): void;\n  eat(): void;\n  sleep(): void;\n  attendMeeting(): void;\n}\n\nclass Robot implements Worker {\n  work() { /* OK */ }\n  eat() { throw new Error(\"Robots don''t eat!\"); }  // forced\n  sleep() { throw new Error(\"Robots don''t sleep!\"); }  // forced\n  attendMeeting() { /* OK */ }\n}","label":"ISP Violation"},{"language":"typescript","code":"// GOOD: Segregated interfaces\ninterface Workable {\n  work(): void;\n}\n\ninterface Feedable {\n  eat(): void;\n}\n\ninterface Restable {\n  sleep(): void;\n}\n\ninterface MeetingAttendee {\n  attendMeeting(): void;\n}\n\nclass Human implements Workable, Feedable, Restable, MeetingAttendee {\n  work() { /* ... */ }\n  eat() { /* ... */ }\n  sleep() { /* ... */ }\n  attendMeeting() { /* ... */ }\n}\n\nclass Robot implements Workable, MeetingAttendee {\n  work() { /* ... */ }\n  attendMeeting() { /* ... */ }\n  // No forced empty methods!\n}","label":"ISP Applied"}]'::jsonb,
   ARRAY['solid','design-principles','interfaces']);

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_user_id, v_concept_id, 'Dependency Inversion Principle',
   '## Dependency Inversion Principle (DIP)

1. **High-level modules should not depend on low-level modules.** Both should depend on abstractions.
2. **Abstractions should not depend on details.** Details should depend on abstractions.

### What DIP Really Means
Traditional layered architecture has top layers depending on bottom layers. DIP inverts this: define interfaces at the high level, and low-level modules implement those interfaces. The dependency arrow points **upward**.

### Benefits
- **Decoupling**: Swap implementations without touching business logic
- **Testability**: Mock dependencies easily in unit tests
- **Flexibility**: Support multiple implementations (e.g., MySQL vs PostgreSQL)

### DIP vs Dependency Injection
- **DIP** is a design principle (depend on abstractions)
- **Dependency Injection (DI)** is a technique to achieve DIP (pass dependencies from outside)
- DI frameworks (Spring, Inversify) automate the injection but DIP can be applied without them

### The Three Types of Injection
1. **Constructor Injection** (preferred): Pass dependencies via constructor
2. **Setter Injection**: Set dependencies via setter methods
3. **Interface Injection**: Implement an injector interface

### Interview Tip
When asked about DIP, always clarify the difference from Dependency Injection. DIP is about the **direction of the dependency arrow** in your architecture. DI is about **how** you supply the concrete implementation.',
   '[{"language":"typescript","code":"// BAD: High-level depends on low-level\nclass MySQLDatabase {\n  save(data: string) { /* MySQL-specific code */ }\n}\n\nclass UserService {\n  private db = new MySQLDatabase(); // tight coupling!\n  \n  createUser(name: string) {\n    this.db.save(name);\n  }\n}\n// Cannot test without MySQL, cannot switch to PostgreSQL","label":"Without DIP"},{"language":"typescript","code":"// GOOD: Both depend on abstraction\ninterface Database {\n  save(data: string): void;\n}\n\nclass MySQLDatabase implements Database {\n  save(data: string) { /* MySQL code */ }\n}\n\nclass PostgreSQLDatabase implements Database {\n  save(data: string) { /* PostgreSQL code */ }\n}\n\nclass UserService {\n  constructor(private db: Database) {} // depends on abstraction\n  \n  createUser(name: string) {\n    this.db.save(name);\n  }\n}\n\n// Easy to swap and test:\nconst service = new UserService(new PostgreSQLDatabase());\n// For tests:\nconst mockDb: Database = { save: jest.fn() };\nconst testService = new UserService(mockDb);","label":"With DIP + Constructor Injection"}]'::jsonb,
   ARRAY['solid','design-principles','dependency-injection','testing']);

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_user_id, v_concept_id, 'SOLID Principles - Summary & Relationships',
   '## SOLID Principles - How They Work Together

### Quick Reference

| Principle | One-Liner | Violation Smell |
|-----------|-----------|-----------------|
| **SRP** | One class, one reason to change | God class, 500+ line classes |
| **OCP** | Extend without modifying | Giant switch/if-else chains |
| **LSP** | Subtypes must be substitutable | Overridden methods that throw exceptions |
| **ISP** | No forced method dependencies | Empty method implementations |
| **DIP** | Depend on abstractions | `new` keyword in business logic |

### How They Reinforce Each Other
- **SRP + ISP**: Both fight against bloated classes/interfaces. SRP focuses on classes, ISP on interfaces.
- **OCP + DIP**: OCP says "extend, don''t modify." DIP gives you the mechanism (abstractions) to achieve that.
- **LSP + OCP**: If LSP is violated, you will need `if (type == ...)` checks, violating OCP.
- **DIP + ISP**: Small interfaces (ISP) make it easier to depend on abstractions (DIP).

### Applying SOLID in Practice
1. **Start with SRP**: Break large classes into focused ones
2. **Define interfaces (ISP)**: Create role-based abstractions
3. **Inject dependencies (DIP)**: Wire implementations through constructors
4. **Verify substitutability (LSP)**: Ensure subclasses honor parent contracts
5. **Extend via polymorphism (OCP)**: Add new behaviors without modifying existing code

### Common Interview Questions
- "Which SOLID principle is most important?" -- SRP, because it is the foundation for the others
- "Can you over-apply SOLID?" -- Yes. Over-abstraction leads to indirection hell. Apply when there is a real need to vary
- "How does SOLID relate to design patterns?" -- Patterns are proven solutions that embody SOLID principles (e.g., Strategy = OCP + DIP)',
   '[]'::jsonb,
   ARRAY['solid','design-principles','summary']);

  -- ************************************************************
  -- OBJECT-ORIENTED PROGRAMMING
  -- ************************************************************
  SELECT id INTO v_concept_id FROM public.lld_concepts WHERE slug = 'object-oriented-programming';

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_user_id, v_concept_id, 'Encapsulation',
   '## Encapsulation

Encapsulation is the bundling of **data (fields) and methods (behavior)** that operate on that data into a single unit (class), while **restricting direct access** to the internals.

### Two Aspects of Encapsulation
1. **Data Hiding**: Make fields private; expose controlled access through methods
2. **Bundling**: Keep related data and behavior together in one class

### Why Encapsulation Matters
- **Control**: Validate data before setting (e.g., age cannot be negative)
- **Flexibility**: Change internal representation without affecting clients
- **Invariant Protection**: Ensure the object is always in a valid state
- **Reduced Coupling**: Clients depend on the interface, not the implementation

### Levels of Access
| Modifier | Class | Package | Subclass | World |
|----------|-------|---------|----------|-------|
| private | Yes | No | No | No |
| default (package) | Yes | Yes | No | No |
| protected | Yes | Yes | Yes | No |
| public | Yes | Yes | Yes | Yes |

### Encapsulation vs Information Hiding
- Encapsulation is the mechanism (using classes + access modifiers)
- Information hiding is the principle (minimize what you expose)
- You can have encapsulation without information hiding (all public fields in a class)

### Best Practices
- Default to **private** -- only make things public when needed
- Use **immutable objects** when possible (all fields final, no setters)
- Return **defensive copies** of mutable internal collections
- Expose **behavior**, not data (tell, don''t ask)',
   '[{"language":"java","code":"// BAD: No encapsulation\nclass BankAccount {\n  public double balance; // anyone can set to -9999\n}\n\n// GOOD: Encapsulated with invariant protection\nclass BankAccount {\n  private double balance;\n  \n  public BankAccount(double initialBalance) {\n    if (initialBalance < 0) throw new IllegalArgumentException(\"Negative balance\");\n    this.balance = initialBalance;\n  }\n  \n  public double getBalance() { return balance; }\n  \n  public void deposit(double amount) {\n    if (amount <= 0) throw new IllegalArgumentException(\"Must be positive\");\n    this.balance += amount;\n  }\n  \n  public void withdraw(double amount) {\n    if (amount > balance) throw new InsufficientFundsException();\n    this.balance -= amount;\n  }\n}","label":"Encapsulation Example"},{"language":"java","code":"// Defensive copy for mutable internal state\nclass Order {\n  private final List<Item> items;\n  \n  public Order(List<Item> items) {\n    this.items = new ArrayList<>(items); // defensive copy in\n  }\n  \n  public List<Item> getItems() {\n    return Collections.unmodifiableList(items); // defensive copy out\n  }\n}","label":"Defensive Copies"}]'::jsonb,
   ARRAY['oop','fundamentals','access-control']);

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_user_id, v_concept_id, 'Inheritance & Composition',
   '## Inheritance

Inheritance allows a class to **inherit fields and methods** from another class, establishing an "is-a" relationship.

### Types of Inheritance
- **Single**: Class B extends Class A
- **Multilevel**: C extends B, B extends A
- **Hierarchical**: B and C both extend A
- **Multiple** (interfaces only in Java/C#): Class implements multiple interfaces

### Problems with Deep Inheritance
1. **Fragile Base Class**: Changing a parent can break all children
2. **Tight Coupling**: Children are tightly bound to parent implementation
3. **Diamond Problem**: Ambiguity when inheriting from two classes with same method
4. **Inflexibility**: You cannot change the "is-a" relationship at runtime

---

## Composition Over Inheritance

Composition establishes a **"has-a"** relationship. Instead of inheriting behavior, objects contain references to other objects that provide that behavior.

### When to Use Inheritance
- There is a genuine **is-a** relationship (Cat IS-A Animal)
- You want to leverage **polymorphism** (treat subtypes uniformly)
- The hierarchy is **shallow** (1-2 levels max)
- The parent class is **designed for extension** (abstract class or documented contract)

### When to Use Composition
- You need **"has-a"** or **"uses-a"** relationships
- You want to **change behavior at runtime** (Strategy pattern)
- You need **multiple behaviors** from different sources
- You want to **avoid coupling** to a specific implementation

### The Rule of Thumb
"Favor composition over inheritance" -- Gang of Four

Use inheritance for **type hierarchies** (what things ARE).
Use composition for **behavior reuse** (what things DO).',
   '[{"language":"typescript","code":"// INHERITANCE approach -- rigid\nclass Animal {\n  move() { console.log(\"Moving...\"); }\n}\nclass Bird extends Animal {\n  move() { console.log(\"Flying...\"); }\n}\nclass Penguin extends Bird {\n  move() { console.log(\"Swimming...\"); } // Wait, Bird said flying!\n  // Violates LSP: Penguin is-a Bird but cannot fly\n}\n\n// COMPOSITION approach -- flexible\ninterface MovementStrategy {\n  move(): void;\n}\nclass FlyMovement implements MovementStrategy {\n  move() { console.log(\"Flying...\"); }\n}\nclass SwimMovement implements MovementStrategy {\n  move() { console.log(\"Swimming...\"); }\n}\nclass WalkMovement implements MovementStrategy {\n  move() { console.log(\"Walking...\"); }\n}\n\nclass Animal {\n  constructor(private movement: MovementStrategy) {}\n  move() { this.movement.move(); }\n  // Can change at runtime!\n  setMovement(m: MovementStrategy) { this.movement = m; }\n}","label":"Inheritance vs Composition"}]'::jsonb,
   ARRAY['oop','fundamentals','composition','inheritance']);

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_user_id, v_concept_id, 'Polymorphism',
   '## Polymorphism

Polymorphism means **"many forms"** -- the ability of different objects to respond to the same message/method call in different ways.

### Types of Polymorphism

#### 1. Compile-Time (Static) Polymorphism
- **Method Overloading**: Same method name, different parameter lists
- **Operator Overloading**: Same operator, different types (C++, Python)
- Resolved at compile time by the compiler

#### 2. Runtime (Dynamic) Polymorphism
- **Method Overriding**: Subclass provides its own implementation of a parent method
- Resolved at runtime via **virtual method dispatch** (vtable)
- This is the polymorphism most interviewers care about

### Why Runtime Polymorphism Matters
- Enables **programming to interfaces** (depend on abstractions)
- Supports the **Open-Closed Principle** (extend without modifying)
- Foundation of **design patterns** (Strategy, Template Method, Observer, etc.)
- Allows **generic algorithms** that work with any conforming type

### Abstract Classes vs Interfaces
| Feature | Abstract Class | Interface |
|---------|---------------|-----------|
| Methods | Can have concrete + abstract | All abstract (Java 8+ allows default) |
| Fields | Can have instance fields | Only constants |
| Constructor | Yes | No |
| Inheritance | Single | Multiple |
| Use when | Shared code among related classes | Defining a capability/contract |

### Interview Tip
When asked "what is polymorphism," always give an example of runtime polymorphism with a real scenario. The interviewer wants to see that you understand how a `List<Shape>` can contain `Circle`, `Rectangle`, `Triangle` and each responds to `draw()` differently.',
   '[{"language":"java","code":"// Runtime Polymorphism\nabstract class PaymentProcessor {\n  abstract void processPayment(double amount);\n  \n  // Template method using polymorphism\n  void checkout(double amount) {\n    validate(amount);\n    processPayment(amount); // dispatched at runtime\n    sendReceipt();\n  }\n  \n  void validate(double amount) {\n    if (amount <= 0) throw new IllegalArgumentException();\n  }\n  void sendReceipt() { System.out.println(\"Receipt sent\"); }\n}\n\nclass CreditCardProcessor extends PaymentProcessor {\n  void processPayment(double amount) {\n    System.out.println(\"Charging credit card: $\" + amount);\n  }\n}\n\nclass PayPalProcessor extends PaymentProcessor {\n  void processPayment(double amount) {\n    System.out.println(\"PayPal transfer: $\" + amount);\n  }\n}\n\n// Usage -- polymorphic behavior\nPaymentProcessor processor = getProcessor(userChoice);\nprocessor.checkout(99.99); // correct processPayment called","label":"Runtime Polymorphism"},{"language":"java","code":"// Compile-Time Polymorphism (Overloading)\nclass Calculator {\n  int add(int a, int b) { return a + b; }\n  double add(double a, double b) { return a + b; }\n  int add(int a, int b, int c) { return a + b + c; }\n  // Compiler picks the right one based on argument types\n}","label":"Method Overloading"}]'::jsonb,
   ARRAY['oop','fundamentals','polymorphism','interfaces']);

  INSERT INTO public.lld_concept_notes (user_id, concept_id, title, content, code_snippets, tags) VALUES
  (v_user_id, v_concept_id, 'Abstraction & OOP Summary',
   '## Abstraction

Abstraction is the process of **hiding implementation complexity** and exposing only the essential features. Users interact with a simplified interface without needing to understand the underlying mechanics.

### Abstraction in Practice
- **Abstract Classes**: Partial implementation that forces subclasses to fill in the gaps
- **Interfaces**: Pure contracts with no implementation details
- **APIs**: Public methods hide internal algorithms and data structures
- **Modules/Packages**: Group related functionality behind a clean boundary

### Abstraction vs Encapsulation
| Abstraction | Encapsulation |
|-------------|---------------|
| Design-level concept | Implementation-level mechanism |
| Hides **complexity** | Hides **data** |
| Focuses on **what** an object does | Focuses on **how** it does it |
| Achieved via interfaces/abstract classes | Achieved via access modifiers |

---

## The Four Pillars of OOP - Summary

| Pillar | Purpose | Mechanism |
|--------|---------|-----------|
| **Encapsulation** | Protect data, enforce invariants | Access modifiers, getters/setters |
| **Inheritance** | Code reuse, type hierarchies | extends/implements |
| **Polymorphism** | Flexible, extensible code | Method overriding, interfaces |
| **Abstraction** | Manage complexity | Abstract classes, interfaces, APIs |

### How They Work Together
1. **Abstraction** defines WHAT the system does (interfaces)
2. **Encapsulation** hides HOW it does it (private implementation)
3. **Inheritance** enables reuse and IS-A relationships
4. **Polymorphism** allows treating different types uniformly

### Common Interview Questions
- "Explain OOP in the context of a real system you built"
- "How does polymorphism help in testing?" -- You can mock dependencies
- "Why prefer composition over inheritance?" -- Flexibility, less coupling
- "What is the difference between abstraction and encapsulation?"',
   '[{"language":"typescript","code":"// Abstraction in action: the caller doesn''t know HOW\n// the data is fetched -- file, API, database, etc.\ninterface DataSource<T> {\n  getAll(): Promise<T[]>;\n  getById(id: string): Promise<T | null>;\n  save(item: T): Promise<void>;\n  delete(id: string): Promise<void>;\n}\n\n// Concrete implementations hide complexity\nclass PostgresDataSource<T> implements DataSource<T> {\n  constructor(private pool: Pool, private table: string) {}\n  async getAll() { /* SQL queries, connection pooling, etc. */ }\n  async getById(id: string) { /* ... */ }\n  async save(item: T) { /* ... */ }\n  async delete(id: string) { /* ... */ }\n}\n\nclass InMemoryDataSource<T> implements DataSource<T> {\n  private store = new Map<string, T>();\n  async getAll() { return [...this.store.values()]; }\n  // ... perfect for testing!\n}\n\n// Service only knows about the abstraction\nclass UserService {\n  constructor(private ds: DataSource<User>) {}\n  async getUser(id: string) { return this.ds.getById(id); }\n}","label":"Abstraction with Repository Pattern"}]'::jsonb,
   ARRAY['oop','fundamentals','abstraction','summary']);

  RAISE NOTICE 'LLD Part 1 (SOLID + OOP) seeded successfully';
END $$;
