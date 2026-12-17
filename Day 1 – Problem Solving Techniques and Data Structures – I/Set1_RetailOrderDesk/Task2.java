import java.util.Arrays;
import java.util.Random;

public class Task2 {

    static void bubbleSortDesc(double[] arr) {
        int n = arr.length;
        for (int i = 0; i < n - 1; i++) {
            for (int j = 0; j < n - 1 - i; j++) {
                if (arr[j] < arr[j + 1]) {
                    double temp = arr[j];
                    arr[j] = arr[j + 1];
                    arr[j + 1] = temp;
                }
            }
        }
    }

    static void mergeSortDesc(double[] arr, int left, int right) {
        if (left >= right) return;
        int mid = (left + right) / 2;
        mergeSortDesc(arr, left, mid);
        mergeSortDesc(arr, mid + 1, right);
        merge(arr, left, mid, right);
    }

    static void merge(double[] arr, int left, int mid, int right) {
        int n1 = mid - left + 1;
        int n2 = right - mid;
        double[] L = new double[n1];
        double[] R = new double[n2];
        for (int i = 0; i < n1; i++) L[i] = arr[left + i];
        for (int j = 0; j < n2; j++) R[j] = arr[mid + 1 + j];

        int i = 0, j = 0, k = left;
        while (i < n1 && j < n2) {
            if (L[i] >= R[j]) arr[k++] = L[i++];
            else arr[k++] = R[j++];
        }
        while (i < n1) arr[k++] = L[i++];
        while (j < n2) arr[k++] = R[j++];
    }

    public static void main(String[] args) {
        double[] sample = {320.0, 150.0, 890.0, 410.0, 650.0, 110.0};
        System.out.println("Initial: " + Arrays.toString(sample));
        for (int pass = 0; pass < 3; pass++) {
            for (int j = 0; j < sample.length - 1 - pass; j++) {
                if (sample[j] < sample[j + 1]) {
                    double t = sample[j];
                    sample[j] = sample[j + 1];
                    sample[j + 1] = t;
                }
            }
            System.out.println("Pass " + (pass + 1) + ": " + Arrays.toString(sample));
        }

        int n = 10000;
        double[] a1 = new double[n];
        Random r = new Random(15);
        for (int i = 0; i < n; i++) {
            a1[i] = 50 + r.nextInt(5000);
        }
        double[] a2 = a1.clone();
        double[] a3 = a1.clone();

        long t1 = System.currentTimeMillis();
        bubbleSortDesc(a1);
        long bubbleMs = System.currentTimeMillis() - t1;

        long t2 = System.currentTimeMillis();
        mergeSortDesc(a2, 0, n - 1);
        long mergeMs = System.currentTimeMillis() - t2;

        long t3 = System.currentTimeMillis();
        Arrays.sort(a3);
        long builtinMs = System.currentTimeMillis() - t3;

        System.out.println("\n10,000 Records Benchmark (Descending):");
        System.out.println("Bubble Sort O(n^2)   : " + bubbleMs + " ms");
        System.out.println("Merge Sort O(n log n): " + mergeMs + " ms");
        System.out.println("Built-in Arrays.sort : " + builtinMs + " ms");
    }
}
