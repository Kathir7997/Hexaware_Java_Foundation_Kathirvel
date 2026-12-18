import java.util.Random;

public class Task1 {

    static int findSeq(int[] patIds, int key) {
        for (int idx = 0; idx < patIds.length; idx++) {
            if (patIds[idx] == key) return idx;
        }
        return -1;
    }

    static int findBin(int[] patIds, int key) {
        int start = 0, end = patIds.length - 1;
        while (start <= end) {
            int mid = (start + end) / 2;
            if (patIds[mid] == key) return mid;
            if (patIds[mid] < key) start = mid + 1;
            else end = mid - 1;
        }
        return -1;
    }

    public static void main(String[] args) {
        int total = 20000;
        int[] patIds = new int[total];
        for (int k = 0; k < total; k++) {
            patIds[k] = 10001 + k;
        }

        Random gen = new Random(19);
        int[] probes = new int[1000];
        for (int k = 0; k < 1000; k++) {
            probes[k] = 10001 + gen.nextInt(total);
        }

        long s1 = System.nanoTime();
        for (int p : probes) findSeq(patIds, p);
        long linNs = System.nanoTime() - s1;

        long s2 = System.nanoTime();
        for (int p : probes) findBin(patIds, p);
        long binNs = System.nanoTime() - s2;

        System.out.println("Patient Records: " + total);
        System.out.printf("1,000 lookups Linear Search: %.3f ms%n", linNs / 1000000.0);
        System.out.printf("1,000 lookups Binary Search: %.3f ms%n", binNs / 1000000.0);
    }
}

/*
output
Patient Records: 20000
1,000 lookups Linear Search: 22.565 ms
1,000 lookups Binary Search: 0.916 ms

we need fast patient lookup across twenty thousand records so i compared linear and binary search
linear search scans up to twenty thousand records per query while binary search needs at most fifteen checks
running one thousand lookups shows binary search is many times faster on sorted patient ids
*/
