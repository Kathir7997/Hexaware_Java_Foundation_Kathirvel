import java.util.Arrays;

public class Task1 {

    static class Node {
        String hub;
        Node left;
        Node right;

        Node(String hub) {
            this.hub = hub;
        }
    }

    static Node insert(Node root, String hub) {
        if (root == null) return new Node(hub);
        if (hub.compareTo(root.hub) < 0) root.left = insert(root.left, hub);
        else if (hub.compareTo(root.hub) > 0) root.right = insert(root.right, hub);
        return root;
    }

    static boolean search(Node root, String hub) {
        if (root == null) return false;
        if (hub.equals(root.hub)) return true;
        if (hub.compareTo(root.hub) < 0) return search(root.left, hub);
        return search(root.right, hub);
    }

    static int height(Node root) {
        if (root == null) return -1;
        return 1 + Math.max(height(root.left), height(root.right));
    }

    public static void main(String[] args) {
        String[] hubs = {"HYD", "BOM", "PNQ", "AMD", "DEL", "MAA", "BLR", "CCU", "JAI"};
        Node mixedRoot = null;
        for (String h : hubs) {
            mixedRoot = insert(mixedRoot, h);
        }

        Arrays.sort(hubs);
        Node sortedRoot = null;
        for (String h : hubs) {
            sortedRoot = insert(sortedRoot, h);
        }

        System.out.println("Search DEL: " + search(mixedRoot, "DEL"));
        System.out.println("Search GOA: " + search(mixedRoot, "GOA"));
        System.out.println("Height (mixed order) : " + height(mixedRoot));
        System.out.println("Height (sorted order): " + height(sortedRoot));
        System.out.println("Sorted input creates a skewed tree, making search O(n).");
    }
}

/*
output
Search DEL: true
Search GOA: false
Height (mixed order) : 3
Height (sorted order): 8
Sorted input creates a skewed tree, making search O(n).

we need to store hub codes in a binary search tree and check how insertion order changes height
a mixed insertion order keeps the tree short while sorted hub codes build a skewed one sided chain
because a skewed tree has linear height searching sorted input drops to linear time
*/
