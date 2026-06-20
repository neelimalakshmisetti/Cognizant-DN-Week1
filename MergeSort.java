package DSA;

/**
 * MERGE SORT
 * 
 * Efficient divide-and-conquer sorting algorithm
 * 
 * How it works:
 * 1. Divide: Split array into halves until single elements
 * 2. Conquer: Merge them back in sorted order
 * 
 * Time Complexity:
 * - Best Case: O(n log n)
 * - Average Case: O(n log n)
 * - Worst Case: O(n log n)
 * 
 * Space Complexity: O(n) - requires extra space for merging
 * 
 * Stability: Yes - stable sort
 * 
 * When to use:
 * - Large datasets
 * - When guaranteed O(n log n) needed
 * - When stability is important
 * - Linked lists
 */

public class MergeSort {
    
    /**
     * Merge sort main method
     */
    public static void mergeSort(int[] arr) {
        if (arr.length <= 1) {
            return;  // Already sorted
        }
        
        mergeSortHelper(arr, 0, arr.length - 1);
    }
    
    /**
     * Recursive helper method for merge sort
     */
    private static void mergeSortHelper(int[] arr, int left, int right) {
        if (left < right) {
            // Find middle point
            int mid = left + (right - left) / 2;
            
            // Recursively sort left half
            mergeSortHelper(arr, left, mid);
            
            // Recursively sort right half
            mergeSortHelper(arr, mid + 1, right);
            
            // Merge sorted halves
            merge(arr, left, mid, right);
        }
    }
    
    /**
     * Merge two sorted subarrays
     */
    private static void merge(int[] arr, int left, int mid, int right) {
        // Create temporary arrays
        int[] leftArr = new int[mid - left + 1];
        int[] rightArr = new int[right - mid];
        
        // Copy data to temporary arrays
        for (int i = 0; i < leftArr.length; i++) {
            leftArr[i] = arr[left + i];
        }
        
        for (int i = 0; i < rightArr.length; i++) {
            rightArr[i] = arr[mid + 1 + i];
        }
        
        // Merge the temporary arrays back
        int i = 0;      // Left array index
        int j = 0;      // Right array index
        int k = left;   // Original array index
        
        while (i < leftArr.length && j < rightArr.length) {
            if (leftArr[i] <= rightArr[j]) {
                arr[k++] = leftArr[i++];
            } else {
                arr[k++] = rightArr[j++];
            }
        }
        
        // Copy remaining elements
        while (i < leftArr.length) {
            arr[k++] = leftArr[i++];
        }
        
        while (j < rightArr.length) {
            arr[k++] = rightArr[j++];
        }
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
        System.out.println("=== MERGE SORT DEMO ===\n");
        
        // Example 1: Basic merge sort
        System.out.println("--- Example 1: Basic Merge Sort ---");
        int[] arr1 = {64, 34, 25, 12, 22, 11, 90};
        System.out.println("Original:  ");
        printArray(arr1);
        mergeSort(arr1);
        System.out.println("Sorted:    ");
        printArray(arr1);
        
        // Example 2: Visualization of merge sort process
        System.out.println("\n--- Example 2: Divide and Conquer Process ---");
        int[] arr2 = {38, 27, 43, 3};
        System.out.println("Original array: ");
        printArray(arr2);
        System.out.println("\nDivide step:");
        System.out.println("[38, 27, 43, 3] -> [38, 27] and [43, 3]");
        System.out.println("[38, 27] -> [38] and [27]");
        System.out.println("[43, 3] -> [43] and [3]");
        System.out.println("\nConquer/Merge step:");
        System.out.println("Merge [38] and [27] -> [27, 38]");
        System.out.println("Merge [43] and [3] -> [3, 43]");
        System.out.println("Merge [27, 38] and [3, 43] -> [3, 27, 38, 43]");
        
        int[] arr2Copy = {38, 27, 43, 3};
        mergeSort(arr2Copy);
        System.out.println("Final result: ");
        printArray(arr2Copy);
        
        // Example 3: Larger array
        System.out.println("\n--- Example 3: Larger Array ---");
        int[] arr3 = {64, 34, 25, 12, 22, 11, 90, 88, 7, 33, 55, 44};
        System.out.println("Original:  ");
        printArray(arr3);
        mergeSort(arr3);
        System.out.println("Sorted:    ");
        printArray(arr3);
        
        // Example 4: Already sorted
        System.out.println("\n--- Example 4: Already Sorted Array ---");
        int[] arr4 = {10, 20, 30, 40, 50};
        System.out.println("Original:  ");
        printArray(arr4);
        mergeSort(arr4);
        System.out.println("Sorted:    ");
        printArray(arr4);
        
        // Example 5: Reverse sorted
        System.out.println("\n--- Example 5: Reverse Sorted Array ---");
        int[] arr5 = {50, 40, 30, 20, 10};
        System.out.println("Original:  ");
        printArray(arr5);
        mergeSort(arr5);
        System.out.println("Sorted:    ");
        printArray(arr5);
        
        // Example 6: With duplicates
        System.out.println("\n--- Example 6: Array with Duplicates ---");
        int[] arr6 = {5, 2, 8, 2, 9, 1, 5};
        System.out.println("Original:  ");
        printArray(arr6);
        mergeSort(arr6);
        System.out.println("Sorted:    ");
        printArray(arr6);
        
        // Example 7: Time complexity comparison
        System.out.println("\n--- Example 7: Time Complexity Analysis ---");
        System.out.println("For n elements:");
        System.out.println("Comparisons = n * log₂(n)");
        System.out.println();
        System.out.println("Array Size | Operations (Theoretical)");
        System.out.println("-----------|------------------------");
        
        for (int size = 8; size <= 1024; size *= 2) {
            double operations = size * Math.ceil(Math.log(size) / Math.log(2));
            System.out.printf("%10d | %15.0f\n", size, operations);
        }
        
        System.out.println("\n=== KEY POINTS ===");
        System.out.println("1. Divide and conquer approach");
        System.out.println("2. Guaranteed O(n log n) time complexity");
        System.out.println("3. Stable sort - maintains order of equal elements");
        System.out.println("4. Requires O(n) extra space for merging");
        System.out.println("5. Excellent for large datasets");
        System.out.println("6. Used in Java's Arrays.sort() for objects");
    }
}

/*
 * MERGE SORT PROCESS EXAMPLE:
 * 
 * Original: [38, 27, 43, 3]
 * 
 * Level 1 - Divide:
 * [38, 27, 43, 3]
 *   |
 *   +--- [38, 27] | [43, 3]
 * 
 * Level 2 - Divide:
 * [38, 27] | [43, 3]
 *   |         |
 *   +---      +---
 * [38] | [27] [43] | [3]
 * 
 * Level 3 - Merge (going back up):
 * [27, 38] | [3, 43]
 *   |         |
 *   +---------+
 * [3, 27, 38, 43]
 * 
 * TIME COMPLEXITY:
 * - Best: O(n log n) - all cases
 * - Average: O(n log n)
 * - Worst: O(n log n)
 * 
 * Space Complexity: O(n) - needs temp arrays
 * 
 * COMPARISON WITH OTHER SORTS:
 * Algorithm       | Best      | Average   | Worst     | Space
 * Bubble Sort     | O(n)      | O(n²)     | O(n²)     | O(1)
 * Insertion Sort  | O(n)      | O(n²)     | O(n²)     | O(1)
 * Merge Sort      | O(n log n)| O(n log n)| O(n log n)| O(n)
 * Quick Sort      | O(n log n)| O(n log n)| O(n²)     | O(log n)
 * 
 * ADVANTAGES:
 * - Guaranteed O(n log n) performance
 * - Stable sort
 * - Works well with linked lists
 * - Parallelizable
 * - Predictable performance
 * 
 * DISADVANTAGES:
 * - Requires O(n) extra space
 * - Slower than quicksort on average (due to overhead)
 * - Not in-place
 * 
 * WHEN TO USE:
 * - Large datasets where guaranteed O(n log n) is needed
 * - When stability is required
 * - Linked lists
 * - External sorting (too large for memory)
 * - When worst-case performance matters
 */
