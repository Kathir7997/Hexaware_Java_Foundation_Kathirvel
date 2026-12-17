import java.util.Random;

public class Task2 {

    static class Appt {
        int urgency;
        int arrivalMin;

        Appt(int urgency, int arrivalMin) {
            this.urgency = urgency;
            this.arrivalMin = arrivalMin;
        }

        int compare(Appt o) {
            if (this.urgency != o.urgency) return Integer.compare(this.urgency, o.urgency);
            return Integer.compare(this.arrivalMin, o.arrivalMin);
        }
    }

    static int selSwaps = 0;
    static int quickSwaps = 0;

    static void selectionSort(Appt[] arr) {
        selSwaps = 0;
        for (int i = 0; i < arr.length - 1; i++) {
            int min = i;
            for (int j = i + 1; j < arr.length; j++) {
                if (arr[j].compare(arr[min]) < 0) min = j;
            }
            if (min != i) {
                Appt t = arr[i];
                arr[i] = arr[min];
                arr[min] = t;
                selSwaps++;
            }
        }
    }

    static void quickSort(Appt[] arr, int low, int high) {
        if (low >= high) return;
        int p = partition(arr, low, high);
        quickSort(arr, low, p - 1);
        quickSort(arr, p + 1, high);
    }

    static int partition(Appt[] arr, int low, int high) {
        Appt pivot = arr[high];
        int i = low - 1;
        for (int j = low; j < high; j++) {
            if (arr[j].compare(pivot) <= 0) {
                i++;
                Appt t = arr[i];
                arr[i] = arr[j];
                arr[j] = t;
                quickSwaps++;
            }
        }
        Appt t = arr[i + 1];
        arr[i + 1] = arr[high];
        arr[high] = t;
        quickSwaps++;
        return i + 1;
    }

    public static void main(String[] args) {
        int n = 5000;
        Random r = new Random(44);
        Appt[] a1 = new Appt[n];
        for (int i = 0; i < n; i++) {
            a1[i] = new Appt(1 + r.nextInt(4), 480 + r.nextInt(420));
        }
        Appt[] a2 = a1.clone();

        long t1 = System.currentTimeMillis();
        selectionSort(a1);
        long selMs = System.currentTimeMillis() - t1;

        long t2 = System.currentTimeMillis();
        quickSort(a2, 0, n - 1);
        long quickMs = System.currentTimeMillis() - t2;

        System.out.println("5,000 Appointments Sorted (Urgency, then Arrival):");
        System.out.println("Selection Sort -> swaps=" + selSwaps + ", time=" + selMs + " ms");
        System.out.println("Quick Sort     -> swaps=" + quickSwaps + ", time=" + quickMs + " ms");
    }
}
