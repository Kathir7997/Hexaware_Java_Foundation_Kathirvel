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
        double[] preview = {275.0, 640.0, 190.0, 820.0, 430.0, 510.0};
        System.out.println("Before sorting: " + Arrays.toString(preview));
        for (int round = 0; round < 3; round++) {
            for (int cur = 0; cur < preview.length - 1 - round; cur++) {
                if (preview[cur] < preview[cur + 1]) {
                    double holder = preview[cur];
                    preview[cur] = preview[cur + 1];
                    preview[cur + 1] = holder;
                }
            }
            System.out.println("After pass " + (round + 1) + ": " + Arrays.toString(preview));
        }

        int size = 10000;
        double[] listOne = new double[size];
        Random gen = new Random(21);
        for (int k = 0; k < size; k++) {
            listOne[k] = 100 + gen.nextInt(4500);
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

        System.out.println("Sorting time on 10,000 orders (descending):");
        System.out.println("  Bubble sort time   = " + bubbleMs + " ms");
        System.out.println("  Merge sort time    = " + mergeMs + " ms");
        System.out.println("  Java Arrays.sort   = " + builtinMs + " ms");
    }
}

/*
output
Before sorting: [275.0, 640.0, 190.0, 820.0, 430.0, 510.0]
After pass 1: [640.0, 275.0, 820.0, 430.0, 510.0, 190.0]
After pass 2: [640.0, 820.0, 430.0, 510.0, 275.0, 190.0]
After pass 3: [820.0, 640.0, 510.0, 430.0, 275.0, 190.0]
Sorting time on 10,000 orders (descending):
  Bubble sort time   = 137 ms
  Merge sort time    = 4 ms
  Java Arrays.sort   = 12 ms

we need to use nsquare and nlogn sorting so i used bubble sort and merge sort here
bubble sort pushes smaller amounts to the end pass by pass and takes much longer on ten thousand rows
merge sort splits and merges the list so it runs way faster like built in arrays sort
*/
