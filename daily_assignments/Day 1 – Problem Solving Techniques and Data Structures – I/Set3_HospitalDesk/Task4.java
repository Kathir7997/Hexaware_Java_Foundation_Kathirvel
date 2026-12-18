public class Task4 {

    static class TokenNode {
        String label;
        TokenNode next;

        TokenNode(String label) {
            this.label = label;
        }
    }

    static class WalkInLine {
        TokenNode head, tail;

        void enqueue(String label) {
            TokenNode node = new TokenNode(label);
            if (tail == null) head = tail = node;
            else {
                tail.next = node;
                tail = node;
            }
        }

        String dequeue() {
            String val = head.label;
            head = head.next;
            if (head == null) tail = null;
            return val;
        }
    }

    static class HistoryBox {
        TokenNode topNode;

        void push(String label) {
            TokenNode node = new TokenNode(label);
            node.next = topNode;
            topNode = node;
        }

        String pop() {
            String val = topNode.label;
            topNode = topNode.next;
            return val;
        }
    }

    public static void main(String[] args) {
        WalkInLine walkIn = new WalkInLine();
        walkIn.enqueue("Token-201");
        walkIn.enqueue("Token-202");
        System.out.println("Walk-in Token Queue FIFO: " + walkIn.dequeue());

        HistoryBox history = new HistoryBox();
        history.push("PAT-10012");
        history.push("PAT-10045");
        history.push("PAT-10089");
        System.out.println("Recent Patient Viewed LIFO: " + history.pop());
    }
}

/*
output
Walk-in Token Queue FIFO: Token-201
Recent Patient Viewed LIFO: PAT-10089

we need walk in tokens and recent history from scratch so i built queue and stack using nodes
walk in queue gives first in first out order so patients are called in arrival order
recent history stack gives last in first out order so the last viewed patient comes back first
*/
