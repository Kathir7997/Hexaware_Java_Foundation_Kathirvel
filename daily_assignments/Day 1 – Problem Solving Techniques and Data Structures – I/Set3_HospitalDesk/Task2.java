import java.util.Random;

public class Task2 {

    static class Visit {
        int priority;
        int arrTime;

        Visit(int priority, int arrTime) {
            this.priority = priority;
            this.arrTime = arrTime;
        }

        int compareTo(Visit other) {
            if (this.priority != other.priority) return Integer.compare(this.priority, other.priority);
            return Integer.compare(this.arrTime, other.arrTime);
        }
    }

    static int selCount = 0;
    static int qckCount = 0;

    static void sortBySelection(Visit[] roster) {
        selCount = 0;
        for (int pos = 0; pos < roster.length - 1; pos++) {
            int best = pos;
            for (int cur = pos + 1; cur < roster.length; cur++) {
                if (roster[cur].compareTo(roster[best]) < 0) best = cur;
            }
            if (best != pos) {
                Visit holder = roster[pos];
                roster[pos] = roster[best];
                roster[best] = holder;
                selCount++;
            }
        }
    }

    static void sortByQuick(Visit[] roster, int start, int end) {
        if (start >= end) return;
        int split = splitRoster(roster, start, end);
        sortByQuick(roster, start, split - 1);
        sortByQuick(roster, split + 1, end);
    }

    static int splitRoster(Visit[] roster, int start, int end) {
        Visit pivot = roster[end];
        int left = start - 1;
        for (int cur = start; cur < end; cur++) {
            if (roster[cur].compareTo(pivot) <= 0) {
                left++;
                Visit holder = roster[left];
                roster[left] = roster[cur];
                roster[cur] = holder;
                qckCount++;
            }
        }
        Visit holder = roster[left + 1];
        roster[left + 1] = roster[end];
        roster[end] = holder;
        qckCount++;
        return left + 1;
    }

    public static void main(String[] args) {
        int total = 5000;
        Random gen = new Random(44);
        Visit[] listOne = new Visit[total];
        for (int k = 0; k < total; k++) {
            listOne[k] = new Visit(1 + gen.nextInt(4), 480 + gen.nextInt(420));
        }
        Visit[] listTwo = listOne.clone();

        long s1 = System.currentTimeMillis();
        sortBySelection(listOne);
        long selMs = System.currentTimeMillis() - s1;

        long s2 = System.currentTimeMillis();
        sortByQuick(listTwo, 0, total - 1);
        long quickMs = System.currentTimeMillis() - s2;

        System.out.println("5,000 Appointments Sorted (Urgency, then Arrival):");
        System.out.println("Selection Sort -> swaps=" + selCount + ", time=" + selMs + " ms");
        System.out.println("Quick Sort     -> swaps=" + qckCount + ", time=" + quickMs + " ms");
    }
}

/*
output
5,000 Appointments Sorted (Urgency, then Arrival):
Selection Sort -> swaps=4994, time=62 ms
Quick Sort     -> swaps=45202, time=5 ms

we need to sort appointments by urgency and arrival time so i compared selection sort and quick sort
selection sort uses fewer swaps because it swaps once per pass but scans in nsquare time
quick sort does more swaps during partitioning yet finishes much faster on five thousand rows
*/
