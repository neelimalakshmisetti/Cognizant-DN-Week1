package DSA;

/**
 * LINEAR SEARCH
 * 
 * Searches for a value in an array by checking each element one by one
 * 
 * Time Complexity: 
 * - Best Case: O(1) - element found at first position
 * - Average Case: O(n)
 * - Worst Case: O(n) - element at end or not present
 * 
 * Space Complexity: O(1)
 * 
 * When to use:
 * - Small arrays
 * - Unsorted arrays
 * - When you need first/all occurrences
 * - When array is linked list
 * 
 * Example: Searching for a name in a list
 */

public class LinearSearch {
    
    /**
     * Simple linear search - returns index of first occurrence
     * Returns -1 if element not found
     */
    public static int linearSearch(int[] arr, int target) {
        for (int i = 0; i < arr.length; i++) {
            if (arr[i] == target) {
                return i;  // Found at index i
            }
        }
        return -1;  // Not found
    }
    
    /**
     * Find ALL occurrences of target
     */
    public static int[] findAllOccurrences(int[] arr, int target) {
        // First count occurrences
        int count = 0;
        for (int element : arr) {
            if (element == target) {
                count++;
            }
        }
        
        if (count == 0) {
            return new int[]{-1};
        }
        
        // Create result array with indices
        int[] result = new int[count];
        int index = 0;
        
        for (int i = 0; i < arr.length; i++) {
            if (arr[i] == target) {
                result[index++] = i;
            }
        }
        
        return result;
    }
    
    /**
     * Search in unsorted array with string
     */
    public static int linearSearchString(String[] arr, String target) {
        for (int i = 0; i < arr.length; i++) {
            if (arr[i].equals(target)) {
                return i;
            }
        }
        return -1;
    }
    
    /**
     * Linear search with comparison count (to understand complexity)
     */
    public static class SearchResult {
        public int index;
        public int comparisons;
        
        public SearchResult(int index, int comparisons) {
            this.index = index;
            this.comparisons = comparisons;
        }
    }
    
    public static SearchResult linearSearchWithComparisons(int[] arr, int target) {
        int comparisons = 0;
        
        for (int i = 0; i < arr.length; i++) {
            comparisons++;
            if (arr[i] == target) {
                return new SearchResult(i, comparisons);
            }
        }
        
        return new SearchResult(-1, comparisons);
    }
    
    // Main method
    public static void main(String[] args) {
        System.out.println("=== LINEAR SEARCH DEMO ===\n");
        
        // Example 1: Integer array
        int[] numbers = {10, 25, 30, 45, 50, 55, 60, 75, 80, 90};
        System.out.println("Array: [10, 25, 30, 45, 50, 55, 60, 75, 80, 90]");
        System.out.println("Array length: " + numbers.length);
        
        // Search for existing elements
        System.out.println("\n--- Searching for existing elements ---");
        int index1 = linearSearch(numbers, 45);
        System.out.println("Search 45: Found at index " + index1);  // Output: 3
        
        int index2 = linearSearch(numbers, 10);
        System.out.println("Search 10: Found at index " + index2);  // Output: 0
        
        int index3 = linearSearch(numbers, 90);
        System.out.println("Search 90: Found at index " + index3);  // Output: 9
        
        // Search for non-existing element
        System.out.println("\n--- Searching for non-existing element ---");
        int index4 = linearSearch(numbers, 100);
        System.out.println("Search 100: " + (index4 == -1 ? "Not found" : "Found at " + index4));
        
        // Example 2: Array with duplicates
        System.out.println("\n--- Array with duplicates ---");
        int[] duplicates = {5, 10, 15, 10, 20, 10, 25};
        System.out.println("Array: [5, 10, 15, 10, 20, 10, 25]");
        
        int firstIndex = linearSearch(duplicates, 10);
        System.out.println("First occurrence of 10 at index: " + firstIndex);  // Output: 1
        
        int[] allIndices = findAllOccurrences(duplicates, 10);
        System.out.print("All occurrences of 10 at indices: ");
        for (int idx : allIndices) {
            System.out.print(idx + " ");
        }
        System.out.println();  // Output: 1 3 5
        
        // Example 3: String array
        System.out.println("\n--- String array search ---");
        String[] names = {"Alice", "Bob", "Charlie", "David", "Eve"};
        System.out.println("Names: [Alice, Bob, Charlie, David, Eve]");
        
        int nameIndex = linearSearchString(names, "Charlie");
        System.out.println("Search 'Charlie': Found at index " + nameIndex);  // Output: 2
        
        int notFound = linearSearchString(names, "Frank");
        System.out.println("Search 'Frank': " + (notFound == -1 ? "Not found" : "Found at " + notFound));
        
        // Example 4: Understanding time complexity
        System.out.println("\n--- Time Complexity Analysis ---");
        System.out.println("Best case (element at position 0):");
        SearchResult result1 = linearSearchWithComparisons(numbers, 10);
        System.out.println("  Search 10: Comparisons = " + result1.comparisons);
        
        System.out.println("Average case (element in middle):");
        SearchResult result2 = linearSearchWithComparisons(numbers, 50);
        System.out.println("  Search 50: Comparisons = " + result2.comparisons);
        
        System.out.println("Worst case (element at end):");
        SearchResult result3 = linearSearchWithComparisons(numbers, 90);
        System.out.println("  Search 90: Comparisons = " + result3.comparisons);
        
        System.out.println("Worst case (element not found):");
        SearchResult result4 = linearSearchWithComparisons(numbers, 100);
        System.out.println("  Search 100: Comparisons = " + result4.comparisons);
        
        System.out.println("\n=== KEY POINTS ===");
        System.out.println("1. Linear search checks elements sequentially");
        System.out.println("2. Works on both sorted and unsorted arrays");
        System.out.println("3. Time complexity is O(n) - proportional to array size");
        System.out.println("4. Simple to implement and understand");
        System.out.println("5. Not efficient for large datasets");
    }
}

/*
 * OUTPUT EXAMPLE:
 * Array: [10, 25, 30, 45, 50, 55, 60, 75, 80, 90]
 * 
 * --- Searching for existing elements ---
 * Search 45: Found at index 3
 * Search 10: Found at index 0
 * Search 90: Found at index 9
 * 
 * --- Searching for non-existing element ---
 * Search 100: Not found
 * 
 * --- Array with duplicates ---
 * First occurrence of 10 at index: 1
 * All occurrences of 10 at indices: 1 3 5
 * 
 * --- Time Complexity Analysis ---
 * Best case: Comparisons = 1
 * Average case: Comparisons = 5
 * Worst case: Comparisons = 10
 * 
 * ADVANTAGES:
 * - Works on unsorted arrays
 * - Can find all occurrences
 * - Simple implementation
 * - Works with any data structure
 * 
 * DISADVANTAGES:
 * - O(n) time complexity - slow for large arrays
 * - For sorted arrays, binary search is better O(log n)
 * 
 * WHEN TO USE:
 * - Small arrays (< 1000 elements)
 * - Unsorted data
 * - Finding all occurrences
 * - When simplicity is more important than speed
 */
