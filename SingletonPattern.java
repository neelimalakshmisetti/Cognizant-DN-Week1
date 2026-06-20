package DesignPatterns;

/**
 * SINGLETON PATTERN
 * 
 * Purpose: Ensure that a class has only one instance and provide a global point of access to it.
 * 
 * Use Case: Database connections, Logger instances, Configuration managers
 * 
 * Key Characteristics:
 * - Private constructor prevents direct instantiation
 * - Static instance of the class
 * - Static method to get the single instance
 * 
 * Example: DatabaseConnection.getInstance() returns the same instance every time
 */

public class SingletonPattern {
    
    // Static instance - initialized when class is loaded
    private static SingletonPattern instance;
    
    // Private constructor - prevents new instantiation
    private SingletonPattern() {
        System.out.println("DatabaseConnection instance created");
    }
    
    // Public method to get singleton instance (NOT thread-safe)
    // Note: For production, use synchronized block or eager initialization
    public static SingletonPattern getInstance() {
        if (instance == null) {
            instance = new SingletonPattern();
        }
        return instance;
    }
    
    // Simulated database methods
    public void connect() {
        System.out.println("Connecting to database...");
    }
    
    public void query(String sql) {
        System.out.println("Executing query: " + sql);
    }
    
    public void disconnect() {
        System.out.println("Disconnecting from database...");
    }
    
    // Main method to demonstrate Singleton
    public static void main(String[] args) {
        System.out.println("=== SINGLETON PATTERN DEMO ===\n");
        
        // Get first instance
        System.out.println("Getting first instance...");
        SingletonPattern db1 = SingletonPattern.getInstance();
        db1.connect();
        db1.query("SELECT * FROM users");
        
        System.out.println("\n");
        
        // Get second instance - should be the SAME instance
        System.out.println("Getting second instance...");
        SingletonPattern db2 = SingletonPattern.getInstance();
        db2.query("SELECT * FROM orders");
        
        System.out.println("\n");
        
        // Verify they are the same instance
        System.out.println("Are db1 and db2 the same instance? " + (db1 == db2));
        // Output: true
        
        db1.disconnect();
        
        System.out.println("\n=== KEY POINTS ===");
        System.out.println("1. getInstance() called 2 times but constructor called only ONCE");
        System.out.println("2. db1 and db2 point to the SAME memory location");
        System.out.println("3. This ensures single connection to database throughout application");
    }
}

/*
 * OUTPUT EXPLANATION:
 * 
 * First getInstance() call:
 * - instance is null
 * - Constructor is called, new instance created
 * - Same instance is returned
 * 
 * Second getInstance() call:
 * - instance is not null
 * - No new instance created
 * - Same instance is returned
 * 
 * ADVANTAGES:
 * - Single instance ensures consistent state
 * - Global access point
 * - Memory efficient - only one instance
 * - Useful for shared resources like database connections
 * 
 * DISADVANTAGES:
 * - Hard to test (can't easily mock)
 * - Can hide design issues
 * - Thread safety issues in multi-threaded environment
 * 
 * THREAD-SAFE VERSIONS:
 * 
 * 1. Synchronized method (slower):
 *    public synchronized static SingletonPattern getInstance() { ... }
 * 
 * 2. Eager initialization (faster):
 *    private static SingletonPattern instance = new SingletonPattern();
 * 
 * 3. Bill Pugh Singleton (best):
 *    Use inner static helper class
 */
