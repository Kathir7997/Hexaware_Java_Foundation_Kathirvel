public class Task1 {

    static class Node {
        int id;
        Node left;
        Node right;

        Node(int id) {
            this.id = id;
        }
    }

    static Node insert(Node root, int id) {
        if (root == null) {
            return new Node(id);
        }
        if (id < root.id) {
            root.left = insert(root.left, id);
        } else if (id > root.id) {
            root.right = insert(root.right, id);
        }
        return root;
    }

    static boolean search(Node root, int id) {
        if (root == null) return false;
        if (root.id == id) return true;
        if (id < root.id) return search(root.left, id);
        return search(root.right, id);
    }

    static void inorder(Node root) {
        if (root == null) return;
        inorder(root.left);
        System.out.print(root.id + " ");
        inorder(root.right);
    }

    static void preorder(Node root) {
        if (root == null) return;
        System.out.print(root.id + " ");
        preorder(root.left);
        preorder(root.right);
    }

    static void postorder(Node root) {
        if (root == null) return;
        postorder(root.left);
        postorder(root.right);
        System.out.print(root.id + " ");
    }

    public static void main(String[] args) {
        Node empty = null;
        System.out.println("Search in empty tree: " + search(empty, 501));

        int[] claims = {504, 502, 507, 501, 503, 506, 508, 502};
        Node root = null;
        for (int c : claims) {
            root = insert(root, c);
        }

        System.out.print("Inorder: ");
        inorder(root);
        System.out.println();

        System.out.print("Preorder: ");
        preorder(root);
        System.out.println();

        System.out.print("Postorder: ");
        postorder(root);
        System.out.println();

        System.out.println("Search 503: " + search(root, 503));
        System.out.println("Inorder traversal gives claims in sorted order.");
    }
}

/*
output
Search in empty tree: false
Inorder: 501 502 503 504 506 507 508 
Preorder: 504 502 501 503 507 506 508 
Postorder: 501 503 502 506 508 507 504 
Search 503: true
Inorder traversal gives claims in sorted order.

we need to store and search claim ids so i used a binary search tree with insert and search
inorder traversal visits left subtree then root then right subtree so it prints claims in sorted order
i also tested an empty tree search and duplicate claim insertion to make sure both work safely
*/
