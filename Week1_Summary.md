# Week 1 Learning Summary - Cognizant DN 5.0

## 📚 Overview

This document summarizes all the core concepts covered in Week 1 of the Java Full Stack Engineering program, including design patterns, data structures, algorithms, database programming, and testing frameworks.

---

## 🏗️ 1. SOLID Principles

### What are SOLID Principles?
SOLID is an acronym for five design principles that make code more understandable, flexible, and maintainable:

### **S - Single Responsibility Principle (SRP)**
- **Definition:** A class should have only one reason to change
- **Example:** A User class should only handle user data, not database operations
- **Benefit:** Easier to test, maintain, and understand

### **O - Open/Closed Principle (OCP)**
- **Definition:** Software entities should be open for extension, closed for modification
- **Example:** Use abstract classes or interfaces to extend functionality without modifying existing code
- **Benefit:** Reduces risk when adding new features

### **L - Liskov Substitution Principle (LSP)**
- **Definition:** Subclasses should be substitutable for their parent classes
- **Example:** A Square should be usable anywhere a Shape is expected
- **Benefit:** Ensures polymorphism works correctly

### **I - Interface Segregation Principle (ISP)**
- **Definition:** Many client-specific interfaces are better than one general-purpose interface
- **Example:** Don't force a class to implement methods it doesn't need
- **Benefit:** Reduces unnecessary dependencies

### **D - Dependency Inversion Principle (DIP)**
- **Definition:** Depend on abstractions, not on concrete implementations
- **Example:** Inject dependencies rather than creating them inside the class
- **Benefit:** Makes code more flexible and testable

---

## 🎨 2. Design Patterns (Creational)

### **Singleton Pattern**
**Purpose:** Ensure only one instance of a class exists throughout the application

**When to Use:**
- Database connections
- Logger instances
- Configuration managers
- Thread pools

**Implementation:**
- Private constructor to prevent instantiation
- Static instance of the class
- Public static method to get the instance

**Advantages:**
- Controlled single instance
- Memory efficient
- Thread-safe access (with proper implementation)

**Disadvantages:**
- Difficult to test (hard to mock)
- Can hide design issues
- Reduces flexibility

---

### **Factory Pattern**
**Purpose:** Create objects without specifying their exact classes

**When to Use:**
- Creating different types of shapes, animals, or vehicles
- Database connection factories
- Object creation logic is complex
- You want to decouple object creation from usage

**Implementation:**
- Factory class with static methods
- Based on parameters, returns appropriate object type
- Clients call factory method instead of using `new` keyword

**Advantages:**
- Encapsulates object creation
- Easier to change object creation logic
- Follows Open/Closed Principle

**Disadvantages:**
- Can add unnecessary complexity for simple cases
- More classes to maintain

---

### **Builder Pattern**
**Purpose:** Construct complex objects step by step

**When to Use:**
- Objects with many optional parameters
- Creating immutable objects
- Complex initialization logic
- Fluent interface desired

**Implementation:**
- Builder class with setter methods
- Each setter returns the builder itself
- Final `build()` method returns the constructed object

**Advantages:**
- Makes code more readable
- Handles optional parameters elegantly
- Creates immutable objects
- Improves code maintainability

**Disadvantages:**
- More boilerplate code
- Overkill for simple objects

---

## 📊 3. Data Structures & Algorithms

### **Array Traversal**
- **Time Complexity:** O(n)
- **Space Complexity:** O(1)
- **Use Case:** Accessing all elements, searching, filtering
- **Example:** `for (int i = 0; i < arr.length; i++)`

### **Linear Search**
- **Time Complexity:** O(n)
- **Space Complexity:** O(1)
- **Best for:** Small arrays or unsorted data
- **Process:** Check each element sequentially until found

### **Binary Search**
- **Time Complexity:** O(log n)
- **Space Complexity:** O(1)
- **Requirement:** Array must be sorted
- **Best for:** Large sorted arrays
- **Process:** Divide and conquer approach

### **Sorting Algorithms**

| Algorithm | Best | Average | Worst | Space | Stable |
|-----------|------|---------|-------|-------|--------|
| Bubble Sort | O(n) | O(n²) | O(n²) | O(1) | Yes |
| Insertion Sort | O(n) | O(n²) | O(n²) | O(1) | Yes |
| Merge Sort | O(n log n) | O(n log n) | O(n log n) | O(n) | Yes |
| Quick Sort | O(n log n) | O(n log n) | O(n²) | O(log n) | No |

### **Linked List Operations**
- **Insert:** Add element at beginning, middle, or end
- **Delete:** Remove element, handle edge cases
- **Search:** Traverse and find element
- **Display:** Print all elements in order
- **Advantages:** Dynamic size, efficient insertions/deletions
- **Disadvantages:** No random access, more memory overhead

---

## 🗄️ 4. PL/SQL Concepts

### **Variables and Data Types**
- **VARCHAR2:** Variable-length string (preferred over CHAR)
- **NUMBER:** Numeric values with precision and scale
- **DATE:** Date and time values
- **BOOLEAN:** TRUE, FALSE, NULL
- **CONSTANT:** Read-only variables declared with `CONSTANT` keyword

### **Anonymous Blocks**
```
DECLARE
  -- Variable declarations
BEGIN
  -- Executable statements
EXCEPTION
  -- Exception handling
END;
```

### **Control Structures**

**IF-ELSIF-ELSE:**
```sql
IF condition THEN
  -- statements
ELSIF condition THEN
  -- statements
ELSE
  -- statements
END IF;
```

**CASE Statement:**
```sql
CASE expression
  WHEN value1 THEN result1
  WHEN value2 THEN result2
  ELSE result
END;
```

### **Loops**
- **FOR Loop:** Iterate fixed number of times with counter
- **WHILE Loop:** Continue while condition is true
- **Loop with EXIT:** Infinite loop with exit condition

### **Stored Procedures**
- Compiled PL/SQL code stored in database
- Accept parameters (IN, OUT, IN OUT)
- Execute business logic on server
- Improve performance and security

### **Functions**
- Similar to procedures but return a value
- Can be used in SQL expressions
- Used for computations and validations

### **Explicit Cursors**
- Manual control over row-by-row processing
- Declare, Open, Fetch, Close
- Used for complex data retrieval and processing
- Better performance than implicit cursors for bulk operations

### **Packages**
- Group related procedures and functions
- Include package specification (interface) and body (implementation)
- Provide encapsulation and code organization
- Improve maintainability

### **Triggers**
- Automatically execute code when DML events occur (INSERT, UPDATE, DELETE)
- Can be BEFORE or AFTER event
- ROW or STATEMENT level
- Common uses: Audit trails, data validation, enforcing business rules

---

## 🧪 5. Testing Frameworks

### **JUnit**

**What is JUnit?**
- Framework for writing and running unit tests
- Uses annotations like `@Test`, `@Before`, `@After`
- Assertions: `assertEquals()`, `assertTrue()`, `assertFalse()`, `assertNull()`, etc.

**Key Methods:**
```java
@Test
public void testAddition() {
    assertEquals(4, 2 + 2);  // Verify expected equals actual
}

@Test
public void testCondition() {
    assertTrue(5 > 3);  // Verify condition is true
}
```

**Test Lifecycle:**
1. `@Before` - Runs before each test
2. `@Test` - The actual test
3. `@After` - Runs after each test
4. `@BeforeClass` - Runs once before all tests
5. `@AfterClass` - Runs once after all tests

---

### **Mockito**

**What is Mockito?**
- Framework for creating mock objects in tests
- Isolate units under test from dependencies
- Verify interactions between objects

**Key Methods:**
```java
// Create mock
UserRepository mockRepo = mock(UserRepository.class);

// Define behavior
when(mockRepo.findUser(1)).thenReturn(user);

// Verify interaction
verify(mockRepo, times(1)).findUser(1);
```

**Common Patterns:**
- Mocking external dependencies (databases, APIs)
- Stubbing return values
- Verifying method calls and arguments
- Testing exception handling

---

## 📝 6. Logging & Utility Libraries

### **SLF4J (Simple Logging Facade for Java)**

**Why SLF4J?**
- Abstraction layer for various logging frameworks
- Decouples application from logging implementation
- Supports parameterized messages (efficient)

**Log Levels (in order of severity):**
1. **TRACE** - Very detailed information, typically of interest only when diagnosing problems
2. **DEBUG** - Detailed information on the flow through the system
3. **INFO** - Informational messages, highlighting overall progress
4. **WARN** - Potentially harmful situations
5. **ERROR** - Error events, but application may continue
6. **FATAL** - Very severe error events that will presumably lead to application abort

**Usage:**
```java
Logger logger = LoggerFactory.getLogger(MyClass.class);

logger.info("Processing user: {}", userId);  // Parameterized
logger.warn("Connection timeout: {}", timeout);
logger.error("Failed to save data", exception);
```

### **Lombok**

**What is Lombok?**
- Annotation processing library that reduces boilerplate code
- Automatically generates getters, setters, constructors, etc.
- At compile time only - no runtime overhead

**Common Annotations:**
- `@Getter` - Generates getter methods
- `@Setter` - Generates setter methods
- `@Data` - Combines @Getter, @Setter, @ToString, @EqualsAndHashCode, @RequiredArgsConstructor
- `@Builder` - Generates builder pattern implementation
- `@NoArgsConstructor` - Generates no-argument constructor
- `@AllArgsConstructor` - Generates constructor with all fields as parameters
- `@ToString` - Generates toString() method
- `@EqualsAndHashCode` - Generates equals() and hashCode() methods

**Example:**
```java
@Data
@Builder
public class Student {
    private String name;
    private int age;
    private String email;
}
```

This generates: getters, setters, constructor, toString(), equals(), hashCode(), and builder pattern!

---

## 🎯 Key Takeaways

### Design Patterns are Essential
- Provide proven solutions to common design problems
- Improve code maintainability and scalability
- Communicate design intent to team members

### Algorithms Affect Performance
- Choose appropriate data structures and algorithms for your use case
- Understand time and space complexity
- Balance between readability and optimization

### Database Programming is Critical
- PL/SQL allows server-side processing
- Procedures and functions improve security and performance
- Triggers enforce business rules automatically

### Testing Ensures Quality
- Unit tests catch bugs early
- Mocking isolates components under test
- Good logging helps in production debugging

### Modern Tools Save Time
- Lombok reduces boilerplate significantly
- SLF4J provides flexible logging
- Mockito makes testing easier

---

## 📖 Further Reading

- **Design Patterns:** "Design Patterns: Elements of Reusable Object-Oriented Software" by Gang of Four
- **Algorithms:** "Introduction to Algorithms" by Cormen, Leiserson, Rivest, Stein
- **PL/SQL:** Oracle PL/SQL Language Reference Documentation
- **Testing:** JUnit and Mockito official documentation

---

## 📝 Practice Exercises

1. Create a complex builder using Lombok and compare to manual implementation
2. Implement binary search on a 2D array
3. Write a PL/SQL package with procedures and functions
4. Write comprehensive unit tests for a Calculator class using JUnit
5. Create mock objects for a UserService that uses a UserRepository
6. Implement a logger that logs to both file and console

---

## ✅ Self-Assessment Checklist

- [ ] I understand all SOLID principles
- [ ] I can implement Singleton, Factory, and Builder patterns
- [ ] I can implement and analyze DSA algorithms
- [ ] I can write PL/SQL procedures and functions
- [ ] I can write unit tests using JUnit
- [ ] I can create mocks using Mockito
- [ ] I understand logging best practices
- [ ] I can use Lombok to reduce boilerplate

---

## 📧 Notes for Reviewers

This week focused on foundational concepts. The code examples are intentionally kept simple for clarity. As we progress, we'll build more complex applications using these principles.

