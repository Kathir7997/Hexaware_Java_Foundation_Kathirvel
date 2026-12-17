import java.util.LinkedList;
import java.util.Queue;
import java.util.Stack;

public class Task4 {

    static class CustomStack {
        String[] arr = new String[10];
        int top = -1;

        void push(String s) {
            arr[++top] = s;
        }

        String pop() {
            return arr[top--];
        }
    }

    static class CustomQueue {
        String[] arr = new String[10];
        int front = 0;
        int rear = 0;

        void enqueue(String s) {
            arr[rear++] = s;
        }

        String dequeue() {
            return arr[front++];
        }
    }

    public static void main(String[] args) {
        CustomStack cs = new CustomStack();
        cs.push("Edit 1: Shipping address updated");
        cs.push("Edit 2: Discount coupon applied");
        System.out.println("Custom Stack Undo: " + cs.pop());

        Stack<String> bs = new Stack<>();
        bs.push("Edit 1: Shipping address updated");
        bs.push("Edit 2: Discount coupon applied");
        System.out.println("Built-in Stack Undo: " + bs.pop());

        CustomQueue cq = new CustomQueue();
        cq.enqueue("Order 1001");
        cq.enqueue("Order 1002");
        System.out.println("Custom Queue Dispatch: " + cq.dequeue());

        Queue<String> bq = new LinkedList<>();
        bq.add("Order 1001");
        bq.add("Order 1002");
        System.out.println("Built-in Queue Dispatch: " + bq.poll());
    }
}
