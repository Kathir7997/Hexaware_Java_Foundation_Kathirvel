public class Task1 {

    static class CatNode {
        String catName;
        CatNode leftChild;
        CatNode rightChild;

        CatNode(String catName) {
            this.catName = catName;
        }
    }

    static CatNode addCategory(CatNode curNode, String catName) {
        if (curNode == null) {
            return new CatNode(catName);
        }
        if (catName.compareTo(curNode.catName) < 0) {
            curNode.leftChild = addCategory(curNode.leftChild, catName);
        } else if (catName.compareTo(curNode.catName) > 0) {
            curNode.rightChild = addCategory(curNode.rightChild, catName);
        }
        return curNode;
    }

    static boolean hasCategory(CatNode curNode, String keyName) {
        if (curNode == null) {
            return false;
        }
        if (keyName.equals(curNode.catName)) {
            return true;
        }
        if (keyName.compareTo(curNode.catName) < 0) {
            return hasCategory(curNode.leftChild, keyName);
        }
        return hasCategory(curNode.rightChild, keyName);
    }

    static void printInorder(CatNode curNode) {
        if (curNode == null) return;
        printInorder(curNode.leftChild);
        System.out.print(curNode.catName + " ");
        printInorder(curNode.rightChild);
    }

    static void printPreorder(CatNode curNode) {
        if (curNode == null) return;
        System.out.print(curNode.catName + " ");
        printPreorder(curNode.leftChild);
        printPreorder(curNode.rightChild);
    }

    static void printPostorder(CatNode curNode) {
        if (curNode == null) return;
        printPostorder(curNode.leftChild);
        printPostorder(curNode.rightChild);
        System.out.print(curNode.catName + " ");
    }

    public static void main(String[] args) {
        String[] catList = {
            "Electronics", "Books", "Home", "Apparel", "Sports",
            "Beauty", "Toys", "Grocery", "Kitchen", "Shoes",
            "Furniture", "Audio", "Cameras", "Watches", "Pets"
        };

        CatNode treeHead = null;
        for (int pos = 0; pos < catList.length; pos++) {
            treeHead = addCategory(treeHead, catList[pos]);
        }

        System.out.print("Inorder: ");
        printInorder(treeHead);
        System.out.println();

        System.out.print("Preorder: ");
        printPreorder(treeHead);
        System.out.println();

        System.out.print("Postorder: ");
        printPostorder(treeHead);
        System.out.println();

        System.out.println("Search Kitchen: " + hasCategory(treeHead, "Kitchen"));
        System.out.println("Search Gaming: " + hasCategory(treeHead, "Gaming"));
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