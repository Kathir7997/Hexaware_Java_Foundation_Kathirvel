public class Task1 {

    static class ClaimNode {
        int claimNum;
        ClaimNode leftSub;
        ClaimNode rightSub;

        ClaimNode(int claimNum) {
            this.claimNum = claimNum;
        }
    }

    static ClaimNode addClaim(ClaimNode curNode, int claimNum) {
        if (curNode == null) {
            return new ClaimNode(claimNum);
        }
        if (claimNum < curNode.claimNum) {
            curNode.leftSub = addClaim(curNode.leftSub, claimNum);
        } else if (claimNum > curNode.claimNum) {
            curNode.rightSub = addClaim(curNode.rightSub, claimNum);
        }
        return curNode;
    }

    static boolean findClaim(ClaimNode curNode, int keyNum) {
        if (curNode == null) return false;
        if (curNode.claimNum == keyNum) return true;
        if (keyNum < curNode.claimNum) return findClaim(curNode.leftSub, keyNum);
        return findClaim(curNode.rightSub, keyNum);
    }

    static void showInorder(ClaimNode curNode) {
        if (curNode == null) return;
        showInorder(curNode.leftSub);
        System.out.print(curNode.claimNum + " ");
        showInorder(curNode.rightSub);
    }

    static void showPreorder(ClaimNode curNode) {
        if (curNode == null) return;
        System.out.print(curNode.claimNum + " ");
        showPreorder(curNode.leftSub);
        showPreorder(curNode.rightSub);
    }

    static void showPostorder(ClaimNode curNode) {
        if (curNode == null) return;
        showPostorder(curNode.leftSub);
        showPostorder(curNode.rightSub);
        System.out.print(curNode.claimNum + " ");
    }

    public static void main(String[] args) {
        ClaimNode blankTree = null;
        System.out.println("Search in empty tree: " + findClaim(blankTree, 501));

        int[] claimArr = {504, 502, 507, 501, 503, 506, 508, 502};
        ClaimNode claimRoot = null;
        for (int num : claimArr) {
            claimRoot = addClaim(claimRoot, num);
        }

        System.out.print("Inorder: ");
        showInorder(claimRoot);
        System.out.println();

        System.out.print("Preorder: ");
        showPreorder(claimRoot);
        System.out.println();

        System.out.print("Postorder: ");
        showPostorder(claimRoot);
        System.out.println();

        System.out.println("Search 503: " + findClaim(claimRoot, 503));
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