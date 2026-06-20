package DSA;

/**
 * BINARY SEARCH
 * 
 * Efficient search algorithm for SORTED arrays
 * Uses divide and conquer approach
 * 
 * Time Complexity:
 * - Best Case: O(1) - element at middle
 * - Average Case: O(log n)
 * - Worst Case: O(log n)
 * 
 * Space Complexity: O(1) for iterative, O(log n) for recursive
 * 
 * REQUIREMENT: Array must be sorted!
 * 
 * Idea: Compare middle element with target
 * - If equal, found!
 * - If target < middle, search left half
 * - If target > middle, search right half
 * 
 * Example: Looking up a word in dictionary (pages are ordered)
 */

public class BinarySearch {
    
    /**
     * Iterative Binary Search
     * Returns index of target element, -1 if not found
     */
    public static int binarySearchIterative(int[] arr, int target) {
        int left = 0;
        int right = arr.length - 1;
        
        while (left <= right) {
            int mid = left + (right - left) / 2;  // Avoid overflow
            
            if (arr[mid] == target) {
                return mid;  // Found!
            }
            else if (arr[mid] < target) {
                left = mid + 1;  // Search right half
            }
            else {
                right = mid - 1;  // Search left half
            }
        }
        
        return -1;  // Not found
    }
    
    /**
     * Recursive Binary Search
     */
    public static int binarySearchRecursive(int[] arr, int target, int left, int right) {
        if (left > right) {
            return -1;  // Not found
        }
        
        int mid = left + (right - left) / 2;
        
        if (arr[mid] == target) {
            return mid;
        }
        else if (arr[mid] < target) {
            return binarySearchRecursive(arr, target, mid + 1, right);
        }
        else {
            return binarySearchRecursive(arr, target, left, mid - 1);
        }
    }
    
    /**
     * Find first occurrence of target (leftmost)
     */
    public static int findFirstOccurrence(int[] arr, int target) {
        int left = 0;
        int right = arr.length - 1;
        int result = -1;
        
        while (left <= right) {
            int mid = left + (right - left) / 2;
            
            if (arr[mid] == target) {
                result = mid;
                right = mid - 1;  // Continue searching in left half
            }
            else if (arr[mid] < target) {
                left = mid + 1;
            }
            else {
                right = mid - 1;
            }
        }
        
        return result;
    }
    
    /**
     * Find last occurrence of target (rightmost)
     */
    public static int findLastOccurrence(int[] arr, int target) {
        int left = 0;
        int right = arr.length - 1;
        int result = -1;
        
        while (left <= right) {
            int mid = left + (right - left) / 2;
            
            if (arr[mid] == target) {
                result = mid;
                left = mid + 1;  // Continue searching in right half
            }
            else if (arr[mid] < target) {
                left = mid + 1;
            }
            else {
                right = mid - 1;
            }
        }
        
        return result;
    }
    
    /**
     * Search with step count (to demonstrate complexity)
     */
    public static class SearchResult {
        public int index;
        public int steps;
        
        public SearchResult(int index, int steps) {
            this.index = index;
            this.steps = steps;
        }
    }
    
    public static SearchResult binarySearchWithSteps(int[] arr, int target) {
        int left = 0;
        int right = arr.length - 1;
        int steps = 0;
        
        while (left <= right) {
            steps++;
            int mid = left + (right - left) / 2;
            
            if (arr[mid] == target) {
                return new SearchResult(mid, steps);
            }
            else if (arr[mid] < target) {
                left = mid + 1;
            }
            else {
                right = mid - 1;
            }
        }
        
        return new SearchResult(-1, steps);
    }
    
    // Main method
    public static void main(String[] args) {
        System.out.println("=== BINARY SEARCH DEMO ===\n");
        
        // IMPORTANT: Array must be sorted for binary search!
        int[] sortedArr = {5, 10, 15, 20, 25, 30, 35, 40, 45, 50};
        System.out.println("Sorted Array: [5, 10, 15, 20, 25, 30, 35, 40, 45, 50]");
        System.out.println("Array size: " + sortedArr.length);
        
        // Example 1: Basic binary search
        System.out.println("\n--- Basic Binary Search ---");
        int index1 = binarySearchIterative(sortedArr, 25);
        System.out.println("Search 25: Found at index " + index1);  // Output: 4
        
        int index2 = binarySearchIterative(sortedArr, 10);
        System.out.println("Search 10: Found at index " + index2);  // Output: 1
        
        int index3 = binarySearchIterative(sortedArr, 50);
        System.out.println("Search 50: Found at index " + index3);  // Output: 9
        
        int index4 = binarySearchIterative(sortedArr, 99);
        System.out.println("Search 99: " + (index4 == -1 ? "Not found" : "Found at " + index4));
        
        // Example 2: Recursive search
        System.out.println("\n--- Recursive Binary Search ---");
        int index5 = binarySearchRecursive(sortedArr, 30, 0, sortedArr.length - 1);
        System.out.println("Search 30 (recursive): Found at index " + index5);  // Output: 5
        
        // Example 3: Array with duplicates
        System.out.println("\n--- Array with duplicates ---");
        int[] duplicates = {1, 2, 2, 2, 3, 4, 5, 5, 5, 5, 6};
        System.out.println("Array: [1, 2, 2, 2, 3, 4, 5, 5, 5, 5, 6]");
        
        int first = findFirstOccurrence(duplicates, 5);
        System.out.println("First occurrence of 5: index " + first);  // Output: 6
        
        int last = findLastOccurrence(duplicates, 5);
        System.out.println("Last occurrence of 5: index " + last);  // Output: 9
        
        int firstOf2 = findFirstOccurrence(duplicates, 2);
        System.out.println("First occurrence of 2: index " + firstOf2);  // Output: 1
        
        // Example 4: Time complexity comparison
        System.out.println("\n--- Time Complexity Comparison ---");
        System.out.println("Binary Search steps vs Array size (log₂ n):");
        
        for (int size = 10; size <= 10000; size *= 10) {
            int[] tempArr = new int[size];
            for (int i = 0; i < size; i++) {
                tempArr[i] = i;
            }
            
            SearchResult result = binarySearchWithSteps(tempArr, size - 1);
            double theoretical = Math.ceil(Math.log(size) / Math.log(2));
            System.out.printf("Array size: %5d | Steps: %2d | Theoretical max: %.1f\n", 
                            size, result.steps, theoretical);
        }
        
        // Example 5: Worst case scenario
        System.out.println("\n--- Step Analysis ---");
        System.out.println("Searching in array of 1024 elements:");
        int[] largeArr = new int[1024];
        for (int i = 0; i < 1024; i++) {
            largeArr[i] = i;
        }
        
        SearchResult result1 = binarySearchWithSteps(largeArr, 512);
        System.out.println("Search for middle element: " + result1.steps + " steps");
        
        SearchResult result2 = binarySearchWithSteps(largeArr, 1023);
        System.out.println("Search for last element: " + result2.steps + " steps");
        
        SearchResult result3 = binarySearchWithSteps(largeArr, 2000);
        System.out.println("Search for non-existent element: " + result3.steps + " steps");
        
        System.out.println("\n=== KEY POINTS ===");
        System.out.println("1. Array MUST be sorted");
        System.out.println("2. Much faster than linear search for large arrays");
        System.out.println("3. Each step eliminates half of remaining elements");
        System.out.println("4. Time complexity: O(log n) - very efficient!");
        System.out.println("5. For 1 million elements: only ~20 comparisons needed");
    }
}

/*
 * OUTPUT EXAMPLE:
 * Sorted Array: [5, 10, 15, 20, 25, 30, 35, 40, 45, 50]
 * 
 * --- Basic Binary Search ---
 * Search 25: Found at index 4
 * Search 10: Found at index 1
 * Search 50: Found at index 9
 * Search 99: Not found
 * 
 * --- Time Complexity Comparison ---
 * Array size:    10 | Steps:  4 | Theoretical max: 4.0
 * Array size:   100 | Steps:  7 | Theoretical max: 7.0
 * Array size:  1000 | Steps: 10 | Theoretical max: 10.0
 * Array size: 10000 | Steps: 14 | Theoretical max: 14.0
 * 
 * COMPARISON: Binary Search vs Linear Search
 * 
 * Array Size    | Binary Search | Linear Search
 * 100           | 7 steps       | 100 steps (worst)
 * 10,000        | 14 steps      | 10,000 steps (worst)
 * 1,000,000     | 20 steps      | 1,000,000 steps (worst)
 * 
 * ADVANTAGES:
 * - Much faster than linear search O(log n) vs O(n)
 * - Scales well with large datasets
 * - Simple iterative implementation
 * 
 * DISADVANTAGES:
 * - Requires sorted array
 * - Sorting takes O(n log n) time initially
 * - Not suitable for frequently changing arrays
 * 
 * WHEN TO USE:
 * - Large sorted datasets
 * - Multiple searches on same data
 * - When speed is critical
 * - Searching in sorted lists, files, or databases
 */
