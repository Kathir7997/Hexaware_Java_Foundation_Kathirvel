import java.util.Random;

public class Task1 {

    static int linearSearch(int[] ids, int target) {
        for (int i = 0; i < ids.length; i++) {
            if (ids[i] == target) return i;
        }
        return -1;
    }

    static int binarySearch(int[] ids, int target) {
        int low = 0, high = ids.length - 1;
        while (low <= high) {
            int mid = (low + high) / 2;
            if (ids[mid] == target) return mid;
            if (ids[mid] < target) low = mid + 1;
            else high = mid - 1;
        }
        return -1;
    }

    public static void main(String[] args) {
        int n = 20000;
        int[] patientIds = new int[n];
        for (int i = 0; i < n; i++) {
            patientIds[i] = 10001 + i;
        }

        Random r = new Random(19);
        int[] queries = new int[1000];
        for (int i = 0; i < 1000; i++) {
            queries[i] = 10001 + r.nextInt(n);
        }

        long t1 = System.nanoTime();
        for (int q : queries) linearSearch(patientIds, q);
        long linNs = System.nanoTime() - t1;

        long t2 = System.nanoTime();
        for (int q : queries) binarySearch(patientIds, q);
        long binNs = System.nanoTime() - t2;

        System.out.println("Patient Records: " + n);
        System.out.printf("1,000 lookups Linear Search: %.3f ms%n", linNs / 1000000.0);
        System.out.printf("1,000 lookups Binary Search: %.3f ms%n", binNs / 1000000.0);
    }
}
