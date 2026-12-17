public class Task4 {

    static class Node {
        String data;
        Node next;

        Node(String data) {
            this.data = data;
        }
    }

    static class TokenQueue {
        Node front, rear;

        void enqueue(String s) {
            Node n = new Node(s);
            if (rear == null) front = rear = n;
            else {
                rear.next = n;
                rear = n;
            }
        }

        String dequeue() {
            String v = front.data;
            front = front.next;
            if (front == null) rear = null;
            return v;
        }
    }

    static class RecentStack {
        Node top;

        void push(String s) {
            Node n = new Node(s);
            n.next = top;
            top = n;
        }

        String pop() {
            String v = top.data;
            top = top.next;
            return v;
        }
    }

    public static void main(String[] args) {
        TokenQueue tq = new TokenQueue();
        tq.enqueue("Token-201");
        tq.enqueue("Token-202");
        System.out.println("Walk-in Token Queue FIFO: " + tq.dequeue());

        RecentStack rs = new RecentStack();
        rs.push("PAT-10012");
        rs.push("PAT-10045");
        rs.push("PAT-10089");
        System.out.println("Recent Patient Viewed LIFO: " + rs.pop());
    }
}
