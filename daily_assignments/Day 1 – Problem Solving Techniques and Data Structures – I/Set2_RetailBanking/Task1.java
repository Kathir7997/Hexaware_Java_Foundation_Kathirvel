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
            txnIds[k] = 700001 + k;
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

        System.out.println("Comparison count over 100,000 transaction IDs:");
        System.out.println("  Best case    - Binary: " + binBest + ", Linear: " + linBest);
        System.out.println("  Average case - Binary: " + (binSum / 1000.0) + ", Linear: " + (linSum / 1000.0));
        System.out.println("  Worst case   - Binary: " + binWorst + ", Linear: " + linWorst);
    }
}

/*
output
Comparison count over 100,000 transaction IDs:
  Best case    - Binary: 1, Linear: 1
  Average case - Binary: 15.734, Linear: 49951.0
  Worst case   - Binary: 17, Linear: 100000

we need to count comparisons on one lakh sorted transaction ids so i tested binary and linear search
binary search takes at most seventeen comparisons in worst case because each step halves the list
linear search checks almost half the list on average and all one lakh items in worst case
*/
