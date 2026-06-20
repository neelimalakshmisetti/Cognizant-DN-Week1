package DSA;

/**
 * ARRAY TRAVERSAL
 * 
 * Basic operation to access all elements in an array
 * Time Complexity: O(n)
 * Space Complexity: O(1)
 * 
 * Different ways to traverse an array:
 * 1. For loop
 * 2. Enhanced for loop
 * 3. While loop
 */

public class ArrayTraversal {
    
    // Method 1: Traditional for loop
    public static void traverseWithForLoop(int[] arr) {
        System.out.println("Using traditional for loop:");
        for (int i = 0; i < arr.length; i++) {
            System.out.print(arr[i] + " ");
        }
        System.out.println();
    }
    
    // Method 2: Enhanced for loop (for-each)
    public static void traverseWithEnhancedForLoop(int[] arr) {
        System.out.println("Using enhanced for loop:");
        for (int element : arr) {
            System.out.print(element + " ");
        }
        System.out.println();
    }
    
    // Method 3: While loop
    public static void traverseWithWhileLoop(int[] arr) {
        System.out.println("Using while loop:");
        int i = 0;
        while (i < arr.length) {
            System.out.print(arr[i] + " ");
            i++;
        }
        System.out.println();
    }
    
    // Method 4: Reverse traversal
    public static void traverseReverse(int[] arr) {
        System.out.println("Reverse traversal:");
        for (int i = arr.length - 1; i >= 0; i--) {
            System.out.print(arr[i] + " ");
        }
        System.out.println();
    }
    
    // Method 5: Find sum of all elements
    public static int findSum(int[] arr) {
        int sum = 0;
        for (int element : arr) {
            sum += element;
        }
        return sum;
    }
    
    // Method 6: Find maximum element
    public static int findMax(int[] arr) {
        int max = arr[0];
        for (int element : arr) {
            if (element > max) {
                max = element;
            }
        }
        return max;
    }
    
    // Method 7: Find minimum element
    public static int findMin(int[] arr) {
        int min = arr[0];
        for (int element : arr) {
            if (element < min) {
                min = element;
            }
        }
        return min;
    }
    
    // Method 8: Count occurrences of a specific element
    public static int countOccurrences(int[] arr, int target) {
        int count = 0;
        for (int element : arr) {
            if (element == target) {
                count++;
            }
        }
        return count;
    }
    
    // Main method
    public static void main(String[] args) {
        System.out.println("=== ARRAY TRAVERSAL DEMO ===\n");
        
        int[] arr = {10, 20, 30, 40, 50, 60};
        
        System.out.println("Array: [10, 20, 30, 40, 50, 60]\n");
        
        // Traversal methods
        traverseWithForLoop(arr);
        traverseWithEnhancedForLoop(arr);
        traverseWithWhileLoop(arr);
        traverseReverse(arr);
        
        System.out.println("\n--- Array Operations ---");
        System.out.println("Sum: " + findSum(arr));
        System.out.println("Maximum: " + findMax(arr));
        System.out.println("Minimum: " + findMin(arr));
        System.out.println("Count of 30: " + countOccurrences(arr, 30));
        System.out.println("Count of 20: " + countOccurrences(arr, 20));
    }
}

/*
 * OUTPUT:
 * Array: [10, 20, 30, 40, 50, 60]
 * 
 * Using traditional for loop:
 * 10 20 30 40 50 60
 * 
 * Using enhanced for loop:
 * 10 20 30 40 50 60
 * 
 * Using while loop:
 * 10 20 30 40 50 60
 * 
 * Reverse traversal:
 * 60 50 40 30 20 10
 * 
 * --- Array Operations ---
 * Sum: 210
 * Maximum: 60
 * Minimum: 10
 * Count of 30: 1
 * Count of 20: 1
 * 
 * KEY POINTS:
 * - All methods have O(n) time complexity
 * - All methods have O(1) space complexity (no extra space needed)
 * - Enhanced for loop is cleaner for simple traversal
 * - Traditional for loop gives index access when needed
 * - While loop is useful when index needs custom increments
 */
