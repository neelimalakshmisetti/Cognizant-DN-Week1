package DesignPatterns;

/**
 * BUILDER PATTERN
 * 
 * Purpose: Construct complex objects step-by-step with optional parameters.
 * Provides fluent interface for object creation.
 * 
 * Use Case: Creating objects with many optional parameters
 * Example: Building a Student object with various details
 * 
 * Components:
 * 1. Product: Student
 * 2. Builder: StudentBuilder
 */

// Product class with many optional parameters
public class BuilderPattern {
    
    private String name;
    private int age;
    private String email;
    private String phone;
    private String address;
    private String course;
    private double gpa;
    private String batch;
    private boolean isActive;
    
    // Private constructor - can only be called from Builder
    private BuilderPattern(StudentBuilder builder) {
        this.name = builder.name;
        this.age = builder.age;
        this.email = builder.email;
        this.phone = builder.phone;
        this.address = builder.address;
        this.course = builder.course;
        this.gpa = builder.gpa;
        this.batch = builder.batch;
        this.isActive = builder.isActive;
    }
    
    // Getters (no setters - immutable object)
    public String getName() { return name; }
    public int getAge() { return age; }
    public String getEmail() { return email; }
    public String getPhone() { return phone; }
    public String getAddress() { return address; }
    public String getCourse() { return course; }
    public double getGpa() { return gpa; }
    public String getBatch() { return batch; }
    public boolean isActive() { return isActive; }
    
    @Override
    public String toString() {
        return "Student{\n" +
                "  name='" + name + "'\n" +
                "  age=" + age + "\n" +
                "  email='" + email + "'\n" +
                "  phone='" + phone + "'\n" +
                "  address='" + address + "'\n" +
                "  course='" + course + "'\n" +
                "  gpa=" + gpa + "\n" +
                "  batch='" + batch + "'\n" +
                "  isActive=" + isActive + "\n" +
                '}';
    }
    
    // ===== BUILDER CLASS =====
    public static class StudentBuilder {
        // Required parameters
        private String name;
        private int age;
        
        // Optional parameters with default values
        private String email = "";
        private String phone = "";
        private String address = "";
        private String course = "";
        private double gpa = 0.0;
        private String batch = "";
        private boolean isActive = true;
        
        /**
         * Constructor with required parameters
         */
        public StudentBuilder(String name, int age) {
            this.name = name;
            this.age = age;
        }
        
        /**
         * Setter methods for optional parameters
         * Each method returns 'this' for chaining
         */
        public StudentBuilder email(String email) {
            this.email = email;
            return this;
        }
        
        public StudentBuilder phone(String phone) {
            this.phone = phone;
            return this;
        }
        
        public StudentBuilder address(String address) {
            this.address = address;
            return this;
        }
        
        public StudentBuilder course(String course) {
            this.course = course;
            return this;
        }
        
        public StudentBuilder gpa(double gpa) {
            this.gpa = gpa;
            return this;
        }
        
        public StudentBuilder batch(String batch) {
            this.batch = batch;
            return this;
        }
        
        public StudentBuilder isActive(boolean isActive) {
            this.isActive = isActive;
            return this;
        }
        
        /**
         * Final build method - creates the Product object
         */
        public BuilderPattern build() {
            return new BuilderPattern(this);
        }
    }
    
    // ===== DEMO =====
    public static void main(String[] args) {
        System.out.println("=== BUILDER PATTERN DEMO ===\n");
        
        // Example 1: Minimal object creation (only required parameters)
        System.out.println("--- Creating Student with Minimal Info ---");
        BuilderPattern student1 = new StudentBuilder("Neelima", 24)
                .build();
        System.out.println(student1);
        System.out.println();
        
        // Example 2: Creating complete object with fluent interface
        System.out.println("--- Creating Complete Student Object ---");
        BuilderPattern student2 = new StudentBuilder("Rahul Kumar", 23)
                .email("rahul.kumar@cognizant.com")
                .phone("9876543210")
                .address("Bangalore, India")
                .course("Java Full Stack Engineering")
                .gpa(3.8)
                .batch("DN5-Batch1")
                .isActive(true)
                .build();
        System.out.println(student2);
        System.out.println();
        
        // Example 3: Another student with different combination of properties
        System.out.println("--- Creating Another Student ---");
        BuilderPattern student3 = new StudentBuilder("Priya Singh", 22)
                .email("priya.singh@cognizant.com")
                .phone("8765432109")
                .course("Java Full Stack Engineering")
                .gpa(3.9)
                .batch("DN5-Batch2")
                .build();
        System.out.println(student3);
        System.out.println();
        
        // Example 4: Student without optional fields
        System.out.println("--- Creating Inactive Student ---");
        BuilderPattern student4 = new StudentBuilder("Inactive User", 25)
                .email("inactive@example.com")
                .isActive(false)
                .build();
        System.out.println(student4);
        
        System.out.println("\n=== KEY POINTS ===");
        System.out.println("1. Fluent interface: Methods are chained for readability");
        System.out.println("2. Optional parameters: Only set what you need");
        System.out.println("3. Immutability: Once built, object cannot be changed");
        System.out.println("4. Readable: Code is self-documenting");
        System.out.println("5. Flexible: Add optional parameters without breaking existing code");
    }
}

/*
 * ADVANTAGES:
 * - Makes code more readable (fluent interface)
 * - Handles optional parameters elegantly
 * - Creates immutable objects
 * - Improves object instantiation with many parameters
 * - Easy to add new optional parameters without changing constructor
 * 
 * DISADVANTAGES:
 * - More boilerplate code (can be reduced with Lombok)
 * - Overkill for objects with few parameters
 * - Two classes instead of one (Product + Builder)
 * 
 * COMPARISON WITH CONSTRUCTOR APPROACH:
 * 
 * WITHOUT Builder (hard to read):
 * Student s = new Student("Neelima", 24, "neelima@mail.com", "9876543210", 
 *                        "Bangalore", "Java FSE", 3.8, "DN5-Batch1", true);
 * 
 * WITH Builder (readable):
 * Student s = new StudentBuilder("Neelima", 24)
 *     .email("neelima@mail.com")
 *     .phone("9876543210")
 *     .address("Bangalore")
 *     .course("Java FSE")
 *     .gpa(3.8)
 *     .batch("DN5-Batch1")
 *     .build();
 * 
 * LOMBOK SHORTCUT:
 * With Lombok @Builder annotation, you don't need to write the builder class!
 * @Data
 * @Builder
 * class Student {
 *     private String name;
 *     private int age;
 *     private String email;
 *     // ... more fields
 * }
 * 
 * Then use:
 * Student s = Student.builder()
 *     .name("Neelima")
 *     .age(24)
 *     .email("neelima@mail.com")
 *     .build();
 */
