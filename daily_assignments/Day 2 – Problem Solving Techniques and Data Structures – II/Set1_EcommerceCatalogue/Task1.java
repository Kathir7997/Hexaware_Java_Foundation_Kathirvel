public class Task1 {

    static class Node {
        String name;
        Node left;
        Node right;

        Node(String name) {
            this.name = name;
        }
    }

    static Node insert(Node root, String val) {
        if (root == null) {
            return new Node(val);
        }
        if (val.compareTo(root.name) < 0) {
            root.left = insert(root.left, val);
        } else if (val.compareTo(root.name) > 0) {
            root.right = insert(root.right, val);
        }
        return root;
    }

    static boolean search(Node root, String target) {
        if (root == null) {
            return false;
        }
        if (target.equals(root.name)) {
            return true;
        }
        if (target.compareTo(root.name) < 0) {
            return search(root.left, target);
        }
        return search(root.right, target);
    }

    static void inorder(Node root) {
        if (root == null) return;
        inorder(root.left);
        System.out.print(root.name + " ");
        inorder(root.right);
    }

    static void preorder(Node root) {
        if (root == null) return;
        System.out.print(root.name + " ");
        preorder(root.left);
        preorder(root.right);
    }

    static void postorder(Node root) {
        if (root == null) return;
        postorder(root.left);
        postorder(root.right);
        System.out.print(root.name + " ");
    }

    public static void main(String[] args) {
        String[] categories = {
            "Electronics", "Books", "Home", "Apparel", "Sports",
            "Beauty", "Toys", "Grocery", "Kitchen", "Shoes",
            "Furniture", "Audio", "Cameras", "Watches", "Pets"
        };

        Node root = null;
        for (int i = 0; i < categories.length; i++) {
            root = insert(root, categories[i]);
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

        System.out.println("Search Kitchen: " + search(root, "Kitchen"));
        System.out.println("Search Gaming: " + search(root, "Gaming"));
    }
}

/*
output
Inorder: Apparel Audio Beauty Books Cameras Electronics Furniture Grocery Home Kitchen Pets Shoes Sports Toys Watches 
Preorder: Electronics Books Apparel Beauty Audio Cameras Home Grocery Furniture Sports Kitchen Shoes Pets Toys Watches 
Postorder: Audio Beauty Apparel Cameras Books Furniture Grocery Pets Shoes Kitchen Watches Toys Sports Home Electronics 
Search Kitchen: true
Search Gaming: false

we need fast searching and sorted category listing so i have used binary search tree here
we insert fifteen product categories and traverse them in inorder preorder and postorder
searching takes logarithmic time on average because each step skips half the remaining tree
*/
