public class Task1 {

    static int checks = 0;

    static int findBinary(int[] txnIds, int searchId) {
        checks = 0;
        int start = 0, end = txnIds.length - 1;
        while (start <= end) {
            int middle = (start + end) / 2;
            checks++;
            if (txnIds[middle] == searchId) return middle;
            if (txnIds[middle] < searchId) start = middle + 1;
            else end = middle - 1;
        }
        return -1;
    }

    static int findLinear(int[] txnIds, int searchId) {
        checks = 0;
        for (int pos = 0; pos < txnIds.length; pos++) {
            checks++;
            if (txnIds[pos] == searchId) return pos;
        }
        return -1;
    }

    public static void main(String[] args) {
        int total = 100000;
        int[] txnIds = new int[total];
        for (int k = 0; k < total; k++) {
            txnIds[k] = 500001 + k;
        }

        findBinary(txnIds, txnIds[(total - 1) / 2]);
        int binBest = checks;
        findLinear(txnIds, txnIds[0]);
        int linBest = checks;

        findBinary(txnIds, 999999);
        int binWorst = checks;
        findLinear(txnIds, 999999);
        int linWorst = checks;

        long binSum = 0, linSum = 0;
        for (int k = 0; k < 1000; k++) {
            findBinary(txnIds, txnIds[k * 100]);
            binSum += checks;
            findLinear(txnIds, txnIds[k * 100]);
            linSum += checks;
        }

        System.out.println("100,000 Sorted Transaction IDs:");
        System.out.println("Best Case    -> Binary: " + binBest + " cmp | Linear: " + linBest + " cmp");
        System.out.println("Average Case -> Binary: " + (binSum / 1000.0) + " cmps | Linear: " + (linSum / 1000.0) + " cmps");
        System.out.println("Worst Case   -> Binary: " + binWorst + " cmps | Linear: " + linWorst + " cmps");
    }
}

/*
output
100,000 Sorted Transaction IDs:
Best Case    -> Binary: 1 cmp | Linear: 1 cmp
Average Case -> Binary: 15.734 cmps | Linear: 49951.0 cmps
Worst Case   -> Binary: 17 cmps | Linear: 100000 cmps

we need to count comparisons on one lakh sorted transaction ids so i tested binary and linear search
binary search takes at most seventeen comparisons in worst case because each step halves the list
linear search checks almost half the list on average and all one lakh items in worst case
*/
