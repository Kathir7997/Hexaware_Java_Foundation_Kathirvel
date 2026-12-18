import java.util.LinkedList;
import java.util.Queue;
import java.util.Stack;

public class Task4 {

    static class UndoBox {
        String[] items = new String[10];
        int topIndex = -1;

        void push(String entry) {
            items[++topIndex] = entry;
        }

        String pop() {
            return items[topIndex--];
        }
    }

    static class DispatchLine {
        String[] items = new String[10];
        int head = 0;
        int tail = 0;

        void enqueue(String entry) {
            items[tail++] = entry;
        }

        String dequeue() {
            return items[head++];
        }
    }

    public static void main(String[] args) {
        UndoBox undoBox = new UndoBox();
        undoBox.push("Edit 1: Shipping address updated");
        undoBox.push("Edit 2: Discount coupon applied");
        System.out.println("Custom Stack Undo: " + undoBox.pop());

        Stack<String> javaStack = new Stack<>();
        javaStack.push("Edit 1: Shipping address updated");
        javaStack.push("Edit 2: Discount coupon applied");
        System.out.println("Built-in Stack Undo: " + javaStack.pop());

        DispatchLine dispatchLine = new DispatchLine();
        dispatchLine.enqueue("Order 1001");
        dispatchLine.enqueue("Order 1002");
        System.out.println("Custom Queue Dispatch: " + dispatchLine.dequeue());

        Queue<String> javaQueue = new LinkedList<>();
        javaQueue.add("Order 1001");
        javaQueue.add("Order 1002");
        System.out.println("Built-in Queue Dispatch: " + javaQueue.poll());
    }
}

/*
output
Custom Stack Undo: Edit 2: Discount coupon applied
Built-in Stack Undo: Edit 2: Discount coupon applied
Custom Queue Dispatch: Order 1001
Built-in Queue Dispatch: Order 1001

we need undo last edit and fair order dispatch so i built custom stack and custom queue
stack works last in first out for undo while queue works first in first out for dispatch
built in java stack and linked list queue do the same job while handling resizing automatically
*/
