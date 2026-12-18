public class Task4 {

    static class LinkNode {
        String text;
        LinkNode next;

        LinkNode(String text) {
            this.text = text;
        }
    }

    static class BacklogLine {
        LinkNode head, tail;

        void pushBack(String text) {
            LinkNode node = new LinkNode(text);
            if (tail == null) {
                head = tail = node;
            } else {
                tail.next = node;
                tail = node;
            }
        }

        String popFront() {
            String out = head.text;
            head = head.next;
            if (head == null) tail = null;
            return out;
        }
    }

    static class ReverseStack {
        LinkNode topNode;

        void push(String text) {
            LinkNode node = new LinkNode(text);
            node.next = topNode;
            topNode = node;
        }

        String pop() {
            String out = topNode.text;
            topNode = topNode.next;
            return out;
        }
    }

    public static void main(String[] args) {
        BacklogLine reviewLine = new BacklogLine();
        reviewLine.pushBack("T502 - Duplicate hold");
        reviewLine.pushBack("T506 - Duplicate hold");
        System.out.println("Manual review FIFO first : " + reviewLine.popFront());
        System.out.println("Manual review FIFO second: " + reviewLine.popFront());

        ReverseStack adjStack = new ReverseStack();
        adjStack.push("ADJ1: Fee waiver +250");
        adjStack.push("ADJ2: Hold -1499");
        adjStack.push("ADJ3: Rebate +100");
        System.out.println("Reversed last adjustment : " + adjStack.pop());
    }
}

/*
output
Manual review FIFO first : T502 - Duplicate hold
Manual review FIFO second: T506 - Duplicate hold
Reversed last adjustment : ADJ3: Rebate +100

we need to build queue and stack without collection classes so i used linked node pointers
backlog line works first in first out so older alerts are reviewed before newer ones
adjustment stack works last in first out so reversing pops the most recent adjustment first
*/
