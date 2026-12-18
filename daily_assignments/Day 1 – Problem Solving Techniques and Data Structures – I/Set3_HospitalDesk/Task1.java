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
            patIds[k] = 20001 + k;
        }

        Random gen = new Random(33);
        int[] probes = new int[1000];
        for (int k = 0; k < 1000; k++) {
            probes[k] = 20001 + gen.nextInt(total);
        }

        long s1 = System.nanoTime();
        for (int p : probes) findSeq(patIds, p);
        long linNs = System.nanoTime() - s1;

        long s2 = System.nanoTime();
        for (int p : probes) findBin(patIds, p);
        long binNs = System.nanoTime() - s2;

        System.out.println("Total patient records: " + total);
        System.out.printf("1,000 lookups using Linear Search: %.3f ms%n", linNs / 1000000.0);
        System.out.printf("1,000 lookups using Binary Search: %.3f ms%n", binNs / 1000000.0);
    }
}

/*
output
Total patient records: 20000
1,000 lookups using Linear Search: 24.277 ms
1,000 lookups using Binary Search: 0.963 ms

we need fast patient lookup across twenty thousand records so i compared linear and binary search
linear search scans up to twenty thousand records per query while binary search needs at most fifteen checks
running one thousand lookups shows binary search is many times faster on sorted patient ids
*/
