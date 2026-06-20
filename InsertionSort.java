package DSA;

/**
 * INSERTION SORT
 * 
 * Builds sorted array one element at a time
 * Iterates through array and inserts each element into its correct position
 * 
 * How it works:
 * - Assume first element is sorted
 * - For each next element, find its position in sorted part
 * - Shift elements and insert
 * 
 * Time Complexity:
 * - Best Case: O(n) - already sorted
 * - Average Case: O(n²)
 * - Worst Case: O(n²) - reverse sorted
 * 
 * Space Complexity: O(1) - in place
 * Stability: Yes - stable sort
 * 
 * When to use:
 * - Small arrays
 * - Nearly sorted arrays (very efficient!)
 * - Online sorting (data arrives in stream)
 */

public class InsertionSort {
    
    /**
     * Standard insertion sort
     */
    public static void insertionSort(int[] arr) {
        // Start from second element (index 1)
        for (int i = 1; i < arr.length; i++) {
            int key = arr[i];  // Element to be inserted
            int j = i - 1;      // Index of last element in sorted part
            
            // Shift elements greater than key to the right
            while (j >= 0 && arr[j] > key) {
                arr[j + 1] = arr[j];
                j--;
            }
            
            // Insert key at its correct position
            arr[j + 1] = key;
        }
    }
    
    /**
     * Insertion sort with statistics
     */
    public static class SortStats {
        public int comparisons;
        public int shifts;
        
        public SortStats(int comparisons, int shifts) {
            this.comparisons = comparisons;
            this.shifts = shifts;
        }
    }
    
    public static SortStats insertionSortWithStats(int[] arr) {
        int comparisons = 0;
        int shifts = 0;
        
        for (int i = 1; i < arr.length; i++) {
            int key = arr[i];
            int j = i - 1;
            
            while (j >= 0 && arr[j] > key) {
                comparisons++;
                arr[j + 1] = arr[j];
                shifts++;
                j--;
            }
            
            if (j >= 0) comparisons++;  // Last comparison in while loop
            arr[j + 1] = key;
        }
        
        return new SortStats(comparisons, shifts);
    }
    
    /**
     * Helper method to print array
     */
    public static void printArray(int[] arr) {
        for (int element : arr) {
            System.out.print(element + " ");
        }
        System.out.println();
    }
    
    public static void main(String[] args) {
        System.out.println("=== INSERTION SORT DEMO ===\n");
        
        // Example 1: Basic insertion sort
        System.out.println("--- Example 1: Basic Insertion Sort ---");
        int[] arr1 = {64, 34, 25, 12, 22, 11, 90};
        System.out.println("Original:  ");
        printArray(arr1);
        insertionSort(arr1);
        System.out.println("Sorted:    ");
        printArray(arr1);
        
        // Example 2: Step-by-step explanation
        System.out.println("\n--- Example 2: Step-by-Step Process ---");
        int[] arr2 = {38, 27, 43, 3};
        System.out.println("Original array: ");
        printArray(arr2);
        System.out.println("\nStep-by-step (visualization):");
        System.out.println("Sorted: [38]");
        System.out.println("Insert 27: [27, 38]");
        System.out.println("Insert 43: [27, 38, 43]");
        System.out.println("Insert 3:  [3, 27, 38, 43]");
        
        int[] arr2Copy = {38, 27, 43, 3};
        insertionSort(arr2Copy);
        System.out.println("Final:     ");
        printArray(arr2Copy);
        
        // Example 3: Best case (already sorted)
        System.out.println("\n--- Example 3: Best Case (Already Sorted) ---");
        int[] arr3 = {10, 20, 30, 40, 50};
        System.out.println("Original:  ");
        printArray(arr3);
        
        SortStats stats1 = insertionSortWithStats(arr3);
        System.out.println("Sorted:    ");
        printArray(arr3);
        System.out.println("Comparisons: " + stats1.comparisons + 
                         ", Shifts: " + stats1.shifts);
        
        // Example 4: Worst case (reverse sorted)
        System.out.println("\n--- Example 4: Worst Case (Reverse Sorted) ---");
        int[] arr4 = {50, 40, 30, 20, 10};
        System.out.println("Original:  ");
        printArray(arr4);
        
        SortStats stats2 = insertionSortWithStats(arr4);
        System.out.println("Sorted:    ");
        printArray(arr4);
        System.out.println("Comparisons: " + stats2.comparisons + 
                         ", Shifts: " + stats2.shifts);
        
        // Example 5: Nearly sorted array (advantage case)
        System.out.println("\n--- Example 5: Nearly Sorted Array ---");
        int[] arr5 = {10, 11, 12, 15, 13, 14, 16, 20, 18, 19};
        System.out.println("Original:  ");
        printArray(arr5);
        
        SortStats stats3 = insertionSortWithStats(arr5);
        System.out.println("Sorted:    ");
        printArray(arr5);
        System.out.println("Comparisons: " + stats3.comparisons + 
                         ", Shifts: " + stats3.shifts);
        
        System.out.println("\n=== KEY POINTS ===");
        System.out.println("1. Very efficient for small arrays");
        System.out.println("2. Excellent for nearly sorted data");
        System.out.println("3. Stable sort - maintains order of equal elements");
        System.out.println("4. In-place sorting - no extra space");
        System.out.println("5. Online sorting - can sort streaming data");
        System.out.println("6. Best case O(n), worst case O(n²)");
    }
}

/*
 * COMPARISON:
 * Array        | Comparisons | Shifts
 * -------------|-------------|-------
 * Already sorted|      4     |   0
 * Reverse sorted|     10     |  10
 * Nearly sorted |      7     |   7
 * 
 * ADVANTAGES:
 * - Very simple implementation
 * - Efficient for small arrays
 * - Excellent for nearly sorted arrays
 * - Stable sort
 * - Online sorting capability
 * - Requires O(1) extra space
 * 
 * DISADVANTAGES:
 * - O(n²) in average and worst case
 * - Not suitable for large datasets
 * 
 * WHEN TO USE:
 * - Small arrays (< 100 elements)
 * - Nearly sorted data
 * - Streaming/online data
 * - When stability is required
 * - As part of hybrid algorithms (e.g., Tim Sort)
 * 
 * REAL-WORLD EXAMPLES:
 * - Sorting playing cards by hand
 * - Used in Python's Tim Sort (hybrid algorithm)
 * - Sorting in embedded systems
 */
