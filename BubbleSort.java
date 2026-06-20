package DSA;

/**
 * BUBBLE SORT
 * 
 * Simple sorting algorithm that repeatedly steps through the array
 * and swaps adjacent elements if they are in wrong order
 * 
 * How it works:
 * - Compare adjacent pairs
 * - Swap if first > second
 * - Repeat until array is sorted
 * - Largest element "bubbles up" to end in each pass
 * 
 * Time Complexity:
 * - Best Case: O(n) - already sorted
 * - Average Case: O(n²)
 * - Worst Case: O(n²) - reverse sorted
 * 
 * Space Complexity: O(1) - in place sorting
 * 
 * Stability: Yes - maintains order of equal elements
 * 
 * When to use:
 * - Educational purposes
 * - Small arrays (< 100 elements)
 * - Nearly sorted arrays
 * - When simplicity is more important than efficiency
 */

public class BubbleSort {
    
    /**
     * Basic bubble sort implementation
     */
    public static void bubbleSort(int[] arr) {
        int n = arr.length;
        
        // Outer loop for each pass
        for (int i = 0; i < n - 1; i++) {
            // Inner loop for comparing adjacent elements
            for (int j = 0; j < n - i - 1; j++) {
                if (arr[j] > arr[j + 1]) {
                    // Swap if elements are in wrong order
                    swap(arr, j, j + 1);
                }
            }
        }
    }
    
    /**
     * Optimized bubble sort with early termination
     * If no swaps occur in a pass, array is already sorted
     */
    public static void bubbleSortOptimized(int[] arr) {
        int n = arr.length;
        
        for (int i = 0; i < n - 1; i++) {
            boolean swapped = false;
            
            for (int j = 0; j < n - i - 1; j++) {
                if (arr[j] > arr[j + 1]) {
                    swap(arr, j, j + 1);
                    swapped = true;
                }
            }
            
            // If no swaps, array is sorted
            if (!swapped) {
                break;
            }
        }
    }
    
    /**
     * Bubble sort with comparison and swap counters
     */
    public static class SortStats {
        public int comparisons;
        public int swaps;
        
        public SortStats(int comparisons, int swaps) {
            this.comparisons = comparisons;
            this.swaps = swaps;
        }
    }
    
    public static SortStats bubbleSortWithStats(int[] arr) {
        int n = arr.length;
        int comparisons = 0;
        int swaps = 0;
        
        for (int i = 0; i < n - 1; i++) {
            for (int j = 0; j < n - i - 1; j++) {
                comparisons++;
                if (arr[j] > arr[j + 1]) {
                    swap(arr, j, j + 1);
                    swaps++;
                }
            }
        }
        
        return new SortStats(comparisons, swaps);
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
    
    // Main method
    public static void main(String[] args) {
        System.out.println("=== BUBBLE SORT DEMO ===\n");
        
        // Example 1: Basic bubble sort
        System.out.println("--- Example 1: Basic Bubble Sort ---");
        int[] arr1 = {64, 34, 25, 12, 22, 11, 90};
        System.out.println("Original:  ");
        printArray(arr1);
        
        bubbleSort(arr1);
        System.out.println("Sorted:    ");
        printArray(arr1);
        
        // Example 2: Already sorted array
        System.out.println("\n--- Example 2: Already Sorted Array ---");
        int[] arr2 = {10, 20, 30, 40, 50};
        System.out.println("Original:  ");
        printArray(arr2);
        
        bubbleSort(arr2);
        System.out.println("Sorted:    ");
        printArray(arr2);
        
        // Example 3: Reverse sorted array (worst case)
        System.out.println("\n--- Example 3: Reverse Sorted Array (Worst Case) ---");
        int[] arr3 = {50, 40, 30, 20, 10};
        System.out.println("Original:  ");
        printArray(arr3);
        
        SortStats stats1 = bubbleSortWithStats(arr3);
        bubbleSort(arr3);  // Sort again since stats modified it
        System.out.println("Sorted:    ");
        printArray(arr3);
        System.out.println("Comparisons: " + stats1.comparisons + ", Swaps: " + stats1.swaps);
        
        // Example 4: Optimized vs basic comparison
        System.out.println("\n--- Example 4: Performance Comparison ---");
        
        int[] arr4_basic = {5, 2, 8, 1, 9};
        int[] arr4_opt = {5, 2, 8, 1, 9};
        
        System.out.println("Test array: [5, 2, 8, 1, 9]");
        
        SortStats stats_basic = bubbleSortWithStats(arr4_basic);
        System.out.println("Basic bubble sort - Comparisons: " + stats_basic.comparisons + 
                         ", Swaps: " + stats_basic.swaps);
        
        // For optimized, we'd need to add counters similarly
        System.out.println("Optimized version usually performs better on nearly-sorted arrays");
        
        // Example 5: Small to large array
        System.out.println("\n--- Example 5: Time Complexity Analysis ---");
        System.out.println("Array Size | Comparisons (Worst Case)");
        System.out.println("-----------|------------------------");
        
        for (int size = 5; size <= 20; size += 5) {
            int[] testArr = new int[size];
            // Fill with reverse sorted (worst case)
            for (int i = 0; i < size; i++) {
                testArr[i] = size - i;
            }
            
            SortStats stats = bubbleSortWithStats(testArr);
            int theoretical = (size * (size - 1)) / 2;
            System.out.printf("%10d | %8d (Theoretical: %d)\n", size, stats.comparisons, theoretical);
        }
        
        System.out.println("\n=== KEY POINTS ===");
        System.out.println("1. Simplest sorting algorithm to understand");
        System.out.println("2. Works by 'bubbling' largest elements to the end");
        System.out.println("3. Not efficient for large datasets (O(n²))");
        System.out.println("4. Stable sort - maintains order of equal elements");
        System.out.println("5. In-place sorting - requires O(1) extra space");
        System.out.println("6. Optimization: Stop early if array is already sorted");
    }
}

/*
 * OUTPUT EXAMPLE:
 * 
 * --- Example 1: Basic Bubble Sort ---
 * Original: 64 34 25 12 22 11 90
 * Sorted: 11 12 22 25 34 64 90
 * 
 * --- Example 5: Time Complexity Analysis ---
 * Array Size | Comparisons (Worst Case)
 * -----------|------------------------
 *          5 |        10 (Theoretical: 10)
 *         10 |        45 (Theoretical: 45)
 *         15 |       105 (Theoretical: 105)
 *         20 |       190 (Theoretical: 190)
 * 
 * TIME COMPLEXITY:
 * - Best Case: O(n) - array already sorted
 * - Average Case: O(n²)
 * - Worst Case: O(n²) - array reverse sorted
 * 
 * SPACE COMPLEXITY: O(1) - only uses constant extra space
 * 
 * COMPARISON OF SORTS (for 1000 elements):
 * Bubble Sort:    ~500,000 comparisons
 * Merge Sort:     ~10,000 comparisons
 * Quick Sort:     ~10,000 comparisons
 * 
 * ADVANTAGES:
 * - Very simple to understand and implement
 * - No extra space needed (in-place)
 * - Stable sort
 * - Adaptive: Fast on nearly sorted arrays (with optimization)
 * 
 * DISADVANTAGES:
 * - Very slow for large datasets
 * - O(n²) time complexity
 * - One of the worst sorting algorithms
 * - Many better alternatives exist
 * 
 * WHEN TO USE:
 * - Educational purposes (learning sorting algorithms)
 * - Very small arrays (< 50 elements)
 * - Nearly sorted arrays (with optimization)
 * - When stability is required and data is small
 * 
 * WHEN NOT TO USE:
 * - Large datasets (use quicksort, mergesort, heapsort)
 * - Performance-critical applications
 * - Production code
 */
