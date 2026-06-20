package DesignPatterns;

/**
 * FACTORY PATTERN
 * 
 * Purpose: Create objects without specifying their exact classes.
 * Encapsulates object creation logic.
 * 
 * Use Case: Creating different types of shapes, animals, or vehicles
 * 
 * Components:
 * 1. Product Interface: Shape
 * 2. Concrete Products: Circle, Rectangle, Triangle
 * 3. Factory: ShapeFactory
 */

// Step 1: Create a common interface for all shapes
interface Shape {
    void draw();
    void calculateArea();
}

// Step 2: Create concrete implementations

class Circle implements Shape {
    private double radius;
    
    public Circle(double radius) {
        this.radius = radius;
    }
    
    @Override
    public void draw() {
        System.out.println("Drawing Circle");
    }
    
    @Override
    public void calculateArea() {
        double area = Math.PI * radius * radius;
        System.out.println("Circle Area: " + String.format("%.2f", area));
    }
}

class Rectangle implements Shape {
    private double length;
    private double width;
    
    public Rectangle(double length, double width) {
        this.length = length;
        this.width = width;
    }
    
    @Override
    public void draw() {
        System.out.println("Drawing Rectangle");
    }
    
    @Override
    public void calculateArea() {
        double area = length * width;
        System.out.println("Rectangle Area: " + area);
    }
}

class Triangle implements Shape {
    private double base;
    private double height;
    
    public Triangle(double base, double height) {
        this.base = base;
        this.height = height;
    }
    
    @Override
    public void draw() {
        System.out.println("Drawing Triangle");
    }
    
    @Override
    public void calculateArea() {
        double area = (base * height) / 2;
        System.out.println("Triangle Area: " + String.format("%.2f", area));
    }
}

// Step 3: Create the Factory class
class ShapeFactory {
    
    /**
     * Factory method to create shapes based on type
     * This method encapsulates all object creation logic
     * 
     * @param shapeType Type of shape to create (CIRCLE, RECTANGLE, TRIANGLE)
     * @param params Parameters needed for the shape (radius, length/width, etc.)
     * @return Appropriate Shape object
     */
    public static Shape createShape(String shapeType, double... params) {
        
        switch (shapeType.toUpperCase()) {
            case "CIRCLE":
                if (params.length < 1) {
                    throw new IllegalArgumentException("Circle needs radius");
                }
                return new Circle(params[0]);
                
            case "RECTANGLE":
                if (params.length < 2) {
                    throw new IllegalArgumentException("Rectangle needs length and width");
                }
                return new Rectangle(params[0], params[1]);
                
            case "TRIANGLE":
                if (params.length < 2) {
                    throw new IllegalArgumentException("Triangle needs base and height");
                }
                return new Triangle(params[0], params[1]);
                
            default:
                throw new IllegalArgumentException("Unknown shape type: " + shapeType);
        }
    }
}

// Step 4: Demonstrate the Factory Pattern
public class FactoryPattern {
    
    public static void main(String[] args) {
        System.out.println("=== FACTORY PATTERN DEMO ===\n");
        
        // Example 1: Create a Circle using factory
        System.out.println("--- Creating Circle ---");
        Shape circle = ShapeFactory.createShape("CIRCLE", 5.0);
        circle.draw();
        circle.calculateArea();
        // Output: 
        // Drawing Circle
        // Circle Area: 78.54
        
        System.out.println("\n--- Creating Rectangle ---");
        Shape rectangle = ShapeFactory.createShape("RECTANGLE", 10.0, 5.0);
        rectangle.draw();
        rectangle.calculateArea();
        // Output:
        // Drawing Rectangle
        // Rectangle Area: 50.0
        
        System.out.println("\n--- Creating Triangle ---");
        Shape triangle = ShapeFactory.createShape("TRIANGLE", 8.0, 6.0);
        triangle.draw();
        triangle.calculateArea();
        // Output:
        // Drawing Triangle
        // Triangle Area: 24.00
        
        System.out.println("\n--- Using Factory in a Loop ---");
        String[] shapes = {"CIRCLE", "RECTANGLE", "TRIANGLE"};
        double[][] params = {{3.0}, {4.0, 5.0}, {6.0, 4.0}};
        
        for (int i = 0; i < shapes.length; i++) {
            System.out.println("\nCreating: " + shapes[i]);
            Shape shape = ShapeFactory.createShape(shapes[i], params[i]);
            shape.draw();
            shape.calculateArea();
        }
        
        System.out.println("\n=== KEY POINTS ===");
        System.out.println("1. Client code doesn't know about concrete classes (Circle, Rectangle, Triangle)");
        System.out.println("2. Object creation is centralized in ShapeFactory");
        System.out.println("3. Easy to add new shapes without modifying client code");
        System.out.println("4. If creation logic changes, only factory needs to be updated");
    }
}

/*
 * ADVANTAGES:
 * - Loose coupling: Client doesn't depend on concrete classes
 * - Centralized creation: All object creation in one place
 * - Easy to extend: Add new shape types without changing existing code
 * - Follows Open/Closed Principle: Open for extension, closed for modification
 * 
 * DISADVANTAGES:
 * - Can add unnecessary complexity for simple cases
 * - May result in many factory classes for complex systems
 * 
 * REAL-WORLD EXAMPLES:
 * - Creating different types of database connections (MySQL, PostgreSQL, Oracle)
 * - Creating different file parsers (JSON, XML, CSV)
 * - Creating different report generators (PDF, Excel, HTML)
 * 
 * VARIATIONS:
 * 1. Simple Factory (shown above)
 * 2. Factory Method Pattern (virtual constructor)
 * 3. Abstract Factory Pattern (family of related objects)
 */
