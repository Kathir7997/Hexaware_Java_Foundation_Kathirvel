public class Task1 {

    static int comparisons = 0;

    static int binarySearch(int[] arr, int target) {
        comparisons = 0;
        int low = 0, high = arr.length - 1;
        while (low <= high) {
            int mid = (low + high) / 2;
            comparisons++;
            if (arr[mid] == target) return mid;
            if (arr[mid] < target) low = mid + 1;
            else high = mid - 1;
        }
        return -1;
    }

    static int linearSearch(int[] arr, int target) {
        comparisons = 0;
        for (int i = 0; i < arr.length; i++) {
            comparisons++;
            if (arr[i] == target) return i;
        }
        return -1;
    }

    public static void main(String[] args) {
        int n = 100000;
        int[] txns = new int[n];
        for (int i = 0; i < n; i++) {
            txns[i] = 500001 + i;
        }

        binarySearch(txns, txns[(n - 1) / 2]);
        int binBest = comparisons;
        linearSearch(txns, txns[0]);
        int linBest = comparisons;

        binarySearch(txns, 999999);
        int binWorst = comparisons;
        linearSearch(txns, 999999);
        int linWorst = comparisons;

        long binSum = 0, linSum = 0;
        for (int i = 0; i < 1000; i++) {
            binarySearch(txns, txns[i * 100]);
            binSum += comparisons;
            linearSearch(txns, txns[i * 100]);
            linSum += comparisons;
        }

        System.out.println("100,000 Sorted Transaction IDs:");
        System.out.println("Best Case    -> Binary: " + binBest + " cmp | Linear: " + linBest + " cmp");
        System.out.println("Average Case -> Binary: " + (binSum / 1000.0) + " cmps | Linear: " + (linSum / 1000.0) + " cmps");
        System.out.println("Worst Case   -> Binary: " + binWorst + " cmps | Linear: " + linWorst + " cmps");
    }
}
