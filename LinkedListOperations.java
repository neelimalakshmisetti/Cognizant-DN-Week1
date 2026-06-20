package DSA;

/**
 * LINKED LIST OPERATIONS
 * 
 * Linked list is a linear data structure where elements (nodes) are linked together
 * Each node contains data and reference to next node
 * 
 * Structure: [Data|Next] -> [Data|Next] -> [Data|Next] -> null
 * 
 * Operations covered:
 * - Insert (beginning, middle, end)
 * - Delete (by position, by value)
 * - Search
 * - Display/Traverse
 * 
 * Advantages:
 * - Dynamic size
 * - Efficient insertions/deletions
 * - No pre-allocation needed
 * 
 * Disadvantages:
 * - No random access (must traverse from head)
 * - Extra memory for pointers
 * - Cache inefficient
 */

public class LinkedListOperations {
    
    /**
     * Node class representing each element in linked list
     */
    private static class Node {
        int data;
        Node next;
        
        Node(int data) {
            this.data = data;
            this.next = null;
        }
    }
    
    private Node head;
    
    /**
     * Insert at beginning
     * Time Complexity: O(1)
     */
    public void insertAtBeginning(int data) {
        Node newNode = new Node(data);
        newNode.next = head;
        head = newNode;
    }
    
    /**
     * Insert at end
     * Time Complexity: O(n)
     */
    public void insertAtEnd(int data) {
        Node newNode = new Node(data);
        
        if (head == null) {
            head = newNode;
            return;
        }
        
        Node current = head;
        while (current.next != null) {
            current = current.next;
        }
        current.next = newNode;
    }
    
    /**
     * Insert at specific position (1-indexed)
     * Time Complexity: O(n)
     */
    public void insertAtPosition(int data, int position) {
        if (position <= 0) {
            System.out.println("Position must be >= 1");
            return;
        }
        
        if (position == 1) {
            insertAtBeginning(data);
            return;
        }
        
        Node newNode = new Node(data);
        Node current = head;
        int count = 1;
        
        while (current != null && count < position - 1) {
            current = current.next;
            count++;
        }
        
        if (current == null) {
            System.out.println("Position out of bounds");
            return;
        }
        
        newNode.next = current.next;
        current.next = newNode;
    }
    
    /**
     * Delete from beginning
     * Time Complexity: O(1)
     */
    public void deleteFromBeginning() {
        if (head != null) {
            head = head.next;
        }
    }
    
    /**
     * Delete from end
     * Time Complexity: O(n)
     */
    public void deleteFromEnd() {
        if (head == null) {
            return;
        }
        
        if (head.next == null) {
            head = null;
            return;
        }
        
        Node current = head;
        while (current.next.next != null) {
            current = current.next;
        }
        current.next = null;
    }
    
    /**
     * Delete at specific position (1-indexed)
     * Time Complexity: O(n)
     */
    public void deleteAtPosition(int position) {
        if (position <= 0 || head == null) {
            return;
        }
        
        if (position == 1) {
            deleteFromBeginning();
            return;
        }
        
        Node current = head;
        int count = 1;
        
        while (current.next != null && count < position - 1) {
            current = current.next;
            count++;
        }
        
        if (current.next != null) {
            current.next = current.next.next;
        }
    }
    
    /**
     * Delete by value
     * Time Complexity: O(n)
     */
    public void deleteByValue(int value) {
        if (head == null) {
            return;
        }
        
        if (head.data == value) {
            head = head.next;
            return;
        }
        
        Node current = head;
        while (current.next != null) {
            if (current.next.data == value) {
                current.next = current.next.next;
                return;
            }
            current = current.next;
        }
    }
    
    /**
     * Search for element
     * Time Complexity: O(n)
     * Returns index (1-indexed) or -1 if not found
     */
    public int search(int value) {
        Node current = head;
        int position = 1;
        
        while (current != null) {
            if (current.data == value) {
                return position;
            }
            current = current.next;
            position++;
        }
        
        return -1;
    }
    
    /**
     * Display all elements
     */
    public void display() {
        System.out.print("List: ");
        Node current = head;
        while (current != null) {
            System.out.print(current.data + " -> ");
            current = current.next;
        }
        System.out.println("null");
    }
    
    /**
     * Get length
     */
    public int length() {
        int count = 0;
        Node current = head;
        while (current != null) {
            count++;
            current = current.next;
        }
        return count;
    }
    
    /**
     * Reverse the linked list
     */
    public void reverse() {
        Node prev = null;
        Node current = head;
        Node next = null;
        
        while (current != null) {
            next = current.next;  // Store next
            current.next = prev;  // Reverse the link
            prev = current;       // Move prev
            current = next;       // Move current
        }
        
        head = prev;
    }
    
    // Main method
    public static void main(String[] args) {
        System.out.println("=== LINKED LIST OPERATIONS DEMO ===\n");
        
        LinkedListOperations list = new LinkedListOperations();
        
        // Example 1: Basic operations
        System.out.println("--- Example 1: Insert Operations ---");
        list.insertAtEnd(10);
        list.insertAtEnd(20);
        list.insertAtEnd(30);
        list.display();  // Output: 10 -> 20 -> 30 -> null
        
        System.out.println("Insert 5 at beginning:");
        list.insertAtBeginning(5);
        list.display();  // Output: 5 -> 10 -> 20 -> 30 -> null
        
        System.out.println("Insert 15 at position 3:");
        list.insertAtPosition(15, 3);
        list.display();  // Output: 5 -> 10 -> 15 -> 20 -> 30 -> null
        
        // Example 2: Search operations
        System.out.println("\n--- Example 2: Search Operations ---");
        System.out.println("List length: " + list.length());
        int position = list.search(20);
        System.out.println("Search for 20: Position " + (position != -1 ? position : "Not found"));
        
        int position2 = list.search(100);
        System.out.println("Search for 100: " + (position2 != -1 ? "Position " + position2 : "Not found"));
        
        // Example 3: Delete operations
        System.out.println("\n--- Example 3: Delete Operations ---");
        System.out.println("Delete from beginning:");
        list.deleteFromBeginning();
        list.display();  // Output: 10 -> 15 -> 20 -> 30 -> null
        
        System.out.println("Delete from end:");
        list.deleteFromEnd();
        list.display();  // Output: 10 -> 15 -> 20 -> null
        
        System.out.println("Delete at position 2:");
        list.deleteAtPosition(2);
        list.display();  // Output: 10 -> 20 -> null
        
        // Example 4: Delete by value
        System.out.println("\n--- Example 4: Delete by Value ---");
        list.insertAtEnd(30);
        list.insertAtEnd(40);
        list.display();  // Output: 10 -> 20 -> 30 -> 40 -> null
        
        System.out.println("Delete value 30:");
        list.deleteByValue(30);
        list.display();  // Output: 10 -> 20 -> 40 -> null
        
        // Example 5: Reverse
        System.out.println("\n--- Example 5: Reverse Linked List ---");
        LinkedListOperations list2 = new LinkedListOperations();
        list2.insertAtEnd(1);
        list2.insertAtEnd(2);
        list2.insertAtEnd(3);
        list2.insertAtEnd(4);
        list2.insertAtEnd(5);
        
        System.out.println("Original: ");
        list2.display();  // Output: 1 -> 2 -> 3 -> 4 -> 5 -> null
        
        list2.reverse();
        System.out.println("Reversed: ");
        list2.display();  // Output: 5 -> 4 -> 3 -> 2 -> 1 -> null
        
        // Example 6: Complex sequence
        System.out.println("\n--- Example 6: Complex Sequence ---");
        LinkedListOperations list3 = new LinkedListOperations();
        
        list3.insertAtEnd(100);
        list3.insertAtEnd(200);
        list3.insertAtEnd(300);
        System.out.println("After inserts: ");
        list3.display();
        
        list3.insertAtPosition(150, 2);
        System.out.println("After inserting 150 at position 2: ");
        list3.display();
        
        list3.deleteByValue(200);
        System.out.println("After deleting 200: ");
        list3.display();
        
        System.out.println("\n=== KEY POINTS ===");
        System.out.println("1. Insert at beginning: O(1)");
        System.out.println("2. Insert at end: O(n) without tail pointer");
        System.out.println("3. Delete at beginning: O(1)");
        System.out.println("4. Delete at end: O(n)");
        System.out.println("5. Search: O(n)");
        System.out.println("6. No random access - must traverse from head");
        System.out.println("7. Dynamic size - grows as needed");
    }
}

/*
 * TIME COMPLEXITY SUMMARY:
 * 
 * Operation           | Time Complexity
 * --------------------|----------------
 * Insert at beginning | O(1)
 * Insert at end       | O(n) - must find end
 * Insert at position  | O(n)
 * Delete from start   | O(1)
 * Delete from end     | O(n)
 * Delete at position  | O(n)
 * Delete by value     | O(n)
 * Search              | O(n)
 * Traverse/Display    | O(n)
 * Reverse             | O(n)
 * 
 * LINKED LIST vs ARRAY:
 * 
 * Feature         | Linked List | Array
 * ----------------|-----------  |----------
 * Access time     | O(n)        | O(1)
 * Insert/Delete   | O(1)*       | O(n)
 * Space           | Dynamic     | Fixed
 * Memory overhead | Extra       | Minimal
 * Cache friendly  | No          | Yes
 * 
 * * if position is known
 * 
 * ADVANTAGES OF LINKED LIST:
 * - Dynamic size
 * - Efficient insertions/deletions (once position found)
 * - No pre-allocation needed
 * - Used in stacks, queues, graphs
 * 
 * DISADVANTAGES OF LINKED LIST:
 * - No random access
 * - Must traverse from head
 * - Extra memory for pointers
 * - Cache inefficient
 * - Slower than arrays for sequential access
 * 
 * WHEN TO USE:
 * - Frequent insertions/deletions
 * - Unknown size in advance
 * - Queue/Stack implementation
 * - When memory is fragmented
 * - Graph/Tree representations
 */
