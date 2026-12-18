import java.util.Arrays;
import java.util.Random;

public class Task2 {

    static void bubbleDesc(double[] values) {
        int len = values.length;
        for (int step = 0; step < len - 1; step++) {
            for (int cur = 0; cur < len - 1 - step; cur++) {
                if (values[cur] < values[cur + 1]) {
                    double holder = values[cur];
                    values[cur] = values[cur + 1];
                    values[cur + 1] = holder;
                }
            }
        }
    }

    static void mergeDesc(double[] values, int low, int high) {
        if (low >= high) return;
        int mid = (low + high) / 2;
        mergeDesc(values, low, mid);
        mergeDesc(values, mid + 1, high);
        combineDesc(values, low, mid, high);
    }

    static void combineDesc(double[] values, int low, int mid, int high) {
        int leftLen = mid - low + 1;
        int rightLen = high - mid;
        double[] leftPart = new double[leftLen];
        double[] rightPart = new double[rightLen];
        for (int a = 0; a < leftLen; a++) leftPart[a] = values[low + a];
        for (int b = 0; b < rightLen; b++) rightPart[b] = values[mid + 1 + b];

        int a = 0, b = 0, out = low;
        while (a < leftLen && b < rightLen) {
            if (leftPart[a] >= rightPart[b]) values[out++] = leftPart[a++];
            else values[out++] = rightPart[b++];
        }
        while (a < leftLen) values[out++] = leftPart[a++];
        while (b < rightLen) values[out++] = rightPart[b++];
    }

    public static void main(String[] args) {
        double[] preview = {320.0, 150.0, 890.0, 410.0, 650.0, 110.0};
        System.out.println("Initial: " + Arrays.toString(preview));
        for (int round = 0; round < 3; round++) {
            for (int cur = 0; cur < preview.length - 1 - round; cur++) {
                if (preview[cur] < preview[cur + 1]) {
                    double holder = preview[cur];
                    preview[cur] = preview[cur + 1];
                    preview[cur + 1] = holder;
                }
            }
            System.out.println("Pass " + (round + 1) + ": " + Arrays.toString(preview));
        }

        int size = 10000;
        double[] listOne = new double[size];
        Random gen = new Random(15);
        for (int k = 0; k < size; k++) {
            listOne[k] = 50 + gen.nextInt(5000);
        }
        double[] listTwo = listOne.clone();
        double[] listThree = listOne.clone();

        long s1 = System.currentTimeMillis();
        bubbleDesc(listOne);
        long bubbleMs = System.currentTimeMillis() - s1;

        long s2 = System.currentTimeMillis();
        mergeDesc(listTwo, 0, size - 1);
        long mergeMs = System.currentTimeMillis() - s2;

        long s3 = System.currentTimeMillis();
        Arrays.sort(listThree);
        long builtinMs = System.currentTimeMillis() - s3;

        System.out.println("\n10,000 Records Benchmark (Descending):");
        System.out.println("Bubble Sort O(n^2)   : " + bubbleMs + " ms");
        System.out.println("Merge Sort O(n log n): " + mergeMs + " ms");
        System.out.println("Built-in Arrays.sort : " + builtinMs + " ms");
    }
}

/*
output
Initial: [320.0, 150.0, 890.0, 410.0, 650.0, 110.0]
Pass 1: [320.0, 890.0, 410.0, 650.0, 150.0, 110.0]
Pass 2: [890.0, 410.0, 650.0, 320.0, 150.0, 110.0]
Pass 3: [890.0, 650.0, 410.0, 320.0, 150.0, 110.0]

10,000 Records Benchmark (Descending):
Bubble Sort O(n^2)   : 158 ms
Merge Sort O(n log n): 8 ms
Built-in Arrays.sort : 42 ms

we need to use nsquare and nlogn sorting so i used bubble sort and merge sort here
bubble sort pushes smaller amounts to the end pass by pass and takes much longer on ten thousand rows
merge sort splits and merges the list so it runs way faster like built in arrays sort
*/
