package DSA;

/**
 * QUICK SORT
 * 
 * Efficient divide-and-conquer sorting algorithm
 * Works by partitioning array around a pivot element
 * 
 * How it works:
 * 1. Choose a pivot element
 * 2. Partition: move smaller to left, larger to right
 * 3. Recursively sort left and right partitions
 * 
 * Time Complexity:
 * - Best Case: O(n log n) - balanced partitions
 * - Average Case: O(n log n)
 * - Worst Case: O(n²) - bad pivot choice
 * 
 * Space Complexity: O(log n) - recursion stack
 * 
 * Stability: No - unstable sort
 * 
 * When to use:
 * - Large datasets
 * - In-place sorting preferred
 * - Average performance matters more than worst case
 * - Most efficient general-purpose sort
 */

public class QuickSort {
    
    /**
     * Main quicksort method
     */
    public static void quickSort(int[] arr) {
        if (arr.length == 0) {
            return;
        }
        
        quickSortHelper(arr, 0, arr.length - 1);
    }
    
    /**
     * Recursive helper method
     */
    private static void quickSortHelper(int[] arr, int low, int high) {
        if (low < high) {
            // Partition and get pivot index
            int pivotIndex = partition(arr, low, high);
            
            // Recursively sort left partition
            quickSortHelper(arr, low, pivotIndex - 1);
            
            // Recursively sort right partition
            quickSortHelper(arr, pivotIndex + 1, high);
        }
    }
    
    /**
     * Partition using last element as pivot
     */
    private static int partition(int[] arr, int low, int high) {
        int pivot = arr[high];
        int i = low - 1;  // Index of smaller element
        
        for (int j = low; j < high; j++) {
            if (arr[j] < pivot) {
                i++;
                swap(arr, i, j);
            }
        }
        
        swap(arr, i + 1, high);
        return i + 1;
    }
    
    /**
     * Helper method to swap two elements
     */
    private static void swap(int[] arr, int i, int j) {
        int temp = arr[i];
        arr[i] = arr[j];
        arr[j] = temp;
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
        System.out.println("=== QUICK SORT DEMO ===\n");
        
        // Example 1: Basic quicksort
        System.out.println("--- Example 1: Basic Quick Sort ---");
        int[] arr1 = {64, 34, 25, 12, 22, 11, 90};
        System.out.println("Original:  ");
        printArray(arr1);
        quickSort(arr1);
        System.out.println("Sorted:    ");
        printArray(arr1);
        
        // Example 2: Partitioning visualization
        System.out.println("\n--- Example 2: Partitioning Process ---");
        int[] arr2 = {38, 27, 43, 3, 9, 82, 10};
        System.out.println("Original array: ");
        printArray(arr2);
        System.out.println("\nPartitioning around pivot 10:");
        System.out.println("Elements < 10: [3, 9]");
        System.out.println("Pivot: 10");
        System.out.println("Elements > 10: [38, 27, 43, 82]");
        System.out.println("After first partition: [3, 9, 10, 38, 27, 43, 82]");
        
        int[] arr2Copy = {38, 27, 43, 3, 9, 82, 10};
        quickSort(arr2Copy);
        System.out.println("Final sorted: ");
        printArray(arr2Copy);
        
        // Example 3: Larger array
        System.out.println("\n--- Example 3: Larger Array ---");
        int[] arr3 = {64, 34, 25, 12, 22, 11, 90, 88, 7, 33, 55, 44};
        System.out.println("Original:  ");
        printArray(arr3);
        quickSort(arr3);
        System.out.println("Sorted:    ");
        printArray(arr3);
        
        // Example 4: Best case (balanced partitions)
        System.out.println("\n--- Example 4: Best Case Scenario ---");
        int[] arr4 = {5, 2, 9, 1, 7, 6, 3, 8, 4};
        System.out.println("Original:  ");
        printArray(arr4);
        quickSort(arr4);
        System.out.println("Sorted:    ");
        printArray(arr4);
        System.out.println("(Good: pivot choice divides array roughly equally)");
        
        // Example 5: Worst case attempt (already sorted)
        System.out.println("\n--- Example 5: Worst Case Scenario ---");
        int[] arr5 = {1, 2, 3, 4, 5, 6, 7, 8, 9};
        System.out.println("Original (already sorted):  ");
        printArray(arr5);
        System.out.println("(Note: With last element as pivot, sorted array causes worst case)");
        quickSort(arr5);
        System.out.println("Sorted:    ");
        printArray(arr5);
        
        // Example 6: With duplicates
        System.out.println("\n--- Example 6: Array with Duplicates ---");
        int[] arr6 = {5, 2, 8, 2, 9, 1, 5, 2};
        System.out.println("Original:  ");
        printArray(arr6);
        quickSort(arr6);
        System.out.println("Sorted:    ");
        printArray(arr6);
        
        // Example 7: Single and small arrays
        System.out.println("\n--- Example 7: Edge Cases ---");
        int[] arr7 = {42};
        System.out.println("Single element: ");
        quickSort(arr7);
        printArray(arr7);
        
        int[] arr8 = {5, 3};
        System.out.println("Two elements: ");
        quickSort(arr8);
        printArray(arr8);
        
        System.out.println("\n=== KEY POINTS ===");
        System.out.println("1. Divide and conquer approach");
        System.out.println("2. Average case O(n log n) - very efficient");
        System.out.println("3. Worst case O(n²) - but rare in practice");
        System.out.println("4. In-place sorting - O(log n) space");
        System.out.println("5. Not stable - equal elements may change order");
        System.out.println("6. Used in many standard libraries");
    }
}

/*
 * QUICK SORT PROCESS EXAMPLE:
 * 
 * Original: [38, 27, 43, 3, 9, 82, 10]
 * 
 * First partition (pivot = 10):
 * Compare each element with 10
 * Move smaller elements left: [3, 9, 10]
 * Leave larger elements right: [38, 27, 43, 82]
 * Result: [3, 9, 10, 38, 27, 43, 82]
 *         Position 2 is now correct (pivot is in place)
 * 
 * Recursively partition left [3, 9] and right [38, 27, 43, 82]
 * Continue until all elements are in place
 * Final: [3, 9, 10, 27, 38, 43, 82]
 * 
 * TIME COMPLEXITY ANALYSIS:
 * 
 * Best Case O(n log n):
 * - Pivot divides array roughly in half
 * - log n levels of partitioning
 * - n comparisons per level
 * - Total: n * log n
 * 
 * Average Case O(n log n):
 * - Pivot is reasonably centered
 * - Random pivot usually gives good performance
 * 
 * Worst Case O(n²):
 * - Pivot is always smallest or largest
 * - Partitions are very unbalanced
 * - Results in n levels instead of log n
 * - Example: Sorting already sorted array with last element as pivot
 * 
 * SPACE COMPLEXITY: O(log n)
 * - Recursion stack depth
 * - No extra array needed (in-place)
 * 
 * ADVANTAGES:
 * - Very efficient average case O(n log n)
 * - In-place sorting (O(log n) space)
 * - Cache-friendly (sequential memory access)
 * - Used in std::sort (C++) and Arrays.sort (Java)
 * - Parallelizable
 * 
 * DISADVANTAGES:
 * - O(n²) worst case (rare but possible)
 * - Not stable sort
 * - Requires careful pivot selection for good performance
 * - Slower than mergesort on already sorted data
 * 
 * PIVOT SELECTION STRATEGIES:
 * 1. Last element (simple, but bad for sorted arrays)
 * 2. First element
 * 3. Middle element
 * 4. Random element (good for worst case avoidance)
 * 5. Median-of-three (good compromise)
 * 
 * WHEN TO USE:
 * - General purpose sorting
 * - Large datasets
 * - When average performance matters most
 * - In-place sorting needed
 * - Cache efficiency important
 * - Production code (most libraries use variants of quicksort)
 * 
 * WHEN NOT TO USE:
 * - When worst-case O(n²) is unacceptable
 * - When stability is required
 * - Real-time systems with strict time limits
 * - Sorted or nearly-sorted data (unless good pivot selection)
 */
