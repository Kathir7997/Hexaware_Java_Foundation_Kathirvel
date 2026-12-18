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
        undoBox.push("Change 1: Pin code updated");
        undoBox.push("Change 2: Item count set to 3");
        System.out.println("My Stack undo result     : " + undoBox.pop());

        Stack<String> javaStack = new Stack<>();
        javaStack.push("Change 1: Pin code updated");
        javaStack.push("Change 2: Item count set to 3");
        System.out.println("Java Stack undo result   : " + javaStack.pop());

        DispatchLine dispatchLine = new DispatchLine();
        dispatchLine.enqueue("ORD-1005");
        dispatchLine.enqueue("ORD-1006");
        System.out.println("My Queue next dispatch   : " + dispatchLine.dequeue());

        Queue<String> javaQueue = new LinkedList<>();
        javaQueue.add("ORD-1005");
        javaQueue.add("ORD-1006");
        System.out.println("Java Queue next dispatch : " + javaQueue.poll());
    }
}

/*
output
My Stack undo result     : Change 2: Item count set to 3
Java Stack undo result   : Change 2: Item count set to 3
My Queue next dispatch   : ORD-1005
Java Queue next dispatch : ORD-1005

we need undo last edit and fair order dispatch so i built custom stack and custom queue
stack works last in first out for undo while queue works first in first out for dispatch
built in java stack and linked list queue do the same job while handling resizing automatically
*/
