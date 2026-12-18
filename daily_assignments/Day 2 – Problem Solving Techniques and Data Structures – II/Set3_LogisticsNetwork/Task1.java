import java.util.Arrays;

public class Task1 {

    static class HubNode {
        String code;
        HubNode leftChild;
        HubNode rightChild;

        HubNode(String code) {
            this.code = code;
        }
    }

    static HubNode addHub(HubNode curNode, String code) {
        if (curNode == null) return new HubNode(code);
        if (code.compareTo(curNode.code) < 0) curNode.leftChild = addHub(curNode.leftChild, code);
        else if (code.compareTo(curNode.code) > 0) curNode.rightChild = addHub(curNode.rightChild, code);
        return curNode;
    }

    static boolean findHub(HubNode curNode, String keyCode) {
        if (curNode == null) return false;
        if (keyCode.equals(curNode.code)) return true;
        if (keyCode.compareTo(curNode.code) < 0) return findHub(curNode.leftChild, keyCode);
        return findHub(curNode.rightChild, keyCode);
    }

    static int treeHeight(HubNode curNode) {
        if (curNode == null) return -1;
        return 1 + Math.max(treeHeight(curNode.leftChild), treeHeight(curNode.rightChild));
    }

    public static void main(String[] args) {
        String[] hubCodes = {"HYD", "BOM", "PNQ", "AMD", "DEL", "MAA", "BLR", "CCU", "JAI"};
        HubNode mixedTree = null;
        for (String code : hubCodes) {
            mixedTree = addHub(mixedTree, code);
        }

        Arrays.sort(hubCodes);
        HubNode sortedTree = null;
        for (String code : hubCodes) {
            sortedTree = addHub(sortedTree, code);
        }

        System.out.println("Search DEL: " + findHub(mixedTree, "DEL"));
        System.out.println("Search GOA: " + findHub(mixedTree, "GOA"));
        System.out.println("Height (mixed order) : " + treeHeight(mixedTree));
        System.out.println("Height (sorted order): " + treeHeight(sortedTree));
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