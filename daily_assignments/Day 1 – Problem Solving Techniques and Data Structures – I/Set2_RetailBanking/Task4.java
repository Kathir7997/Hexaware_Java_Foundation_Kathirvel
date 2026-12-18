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
        reviewLine.pushBack("B802 - Duplicate alert");
        reviewLine.pushBack("B806 - Duplicate alert");
        System.out.println("First in backlog (FIFO) : " + reviewLine.popFront());
        System.out.println("Next in backlog (FIFO)  : " + reviewLine.popFront());

        ReverseStack adjStack = new ReverseStack();
        adjStack.push("ADJ-101: Refund +400");
        adjStack.push("ADJ-102: Charge -2150");
        adjStack.push("ADJ-103: Waiver +150");
        System.out.println("Last adjustment undone  : " + adjStack.pop());
    }
}

/*
output
First in backlog (FIFO) : B802 - Duplicate alert
Next in backlog (FIFO)  : B806 - Duplicate alert
Last adjustment undone  : ADJ-103: Waiver +150

we need to build queue and stack without collection classes so i used linked node pointers
backlog line works first in first out so older alerts are reviewed before newer ones
adjustment stack works last in first out so reversing pops the most recent adjustment first
*/
