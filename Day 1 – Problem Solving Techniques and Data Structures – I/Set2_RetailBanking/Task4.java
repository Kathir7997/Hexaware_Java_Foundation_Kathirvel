public class Task4 {

    static class Node {
        String data;
        Node next;

        Node(String data) {
            this.data = data;
        }
    }

    static class ReviewQueue {
        Node front, rear;

        void enqueue(String s) {
            Node n = new Node(s);
            if (rear == null) {
                front = rear = n;
            } else {
                rear.next = n;
                rear = n;
            }
        }

        String dequeue() {
            String val = front.data;
            front = front.next;
            if (front == null) rear = null;
            return val;
        }
    }

    static class AdjustmentStack {
        Node top;

        void push(String s) {
            Node n = new Node(s);
            n.next = top;
            top = n;
        }

        String pop() {
            String val = top.data;
            top = top.next;
            return val;
        }
    }

    public static void main(String[] args) {
        ReviewQueue queue = new ReviewQueue();
        queue.enqueue("T502 - Duplicate hold");
        queue.enqueue("T506 - Duplicate hold");
        System.out.println("Manual review FIFO first : " + queue.dequeue());
        System.out.println("Manual review FIFO second: " + queue.dequeue());

        AdjustmentStack stack = new AdjustmentStack();
        stack.push("ADJ1: Fee waiver +250");
        stack.push("ADJ2: Hold -1499");
        stack.push("ADJ3: Rebate +100");
        System.out.println("Reversed last adjustment : " + stack.pop());
    }
}
