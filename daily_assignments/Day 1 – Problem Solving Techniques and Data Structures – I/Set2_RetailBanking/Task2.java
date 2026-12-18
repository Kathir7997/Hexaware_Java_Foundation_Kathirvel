public class Task2 {

    static class Entry {
        String txnCode;
        int postedSec;
        String mode;
        double value;

        Entry(String txnCode, int postedSec, String mode, double value) {
            this.txnCode = txnCode;
            this.postedSec = postedSec;
            this.mode = mode;
            this.value = value;
        }

        public String toString() {
            return txnCode + " [sec=" + postedSec + ", " + mode + " " + value + "]";
        }
    }

    static void insertionByTime(Entry[] stmt) {
        for (int idx = 1; idx < stmt.length; idx++) {
            Entry pick = stmt[idx];
            int prev = idx - 1;
            while (prev >= 0 && stmt[prev].postedSec > pick.postedSec) {
                stmt[prev + 1] = stmt[prev];
                prev--;
            }
            stmt[prev + 1] = pick;
        }
    }

    static void mergeByTime(Entry[] stmt, int low, int high) {
        if (low >= high) return;
        int mid = (low + high) / 2;
        mergeByTime(stmt, low, mid);
        mergeByTime(stmt, mid + 1, high);
        combine(stmt, low, mid, high);
    }

    static void combine(Entry[] stmt, int low, int mid, int high) {
        int n1 = mid - low + 1;
        int n2 = high - mid;
        Entry[] leftArr = new Entry[n1];
        Entry[] rightArr = new Entry[n2];
        for (int a = 0; a < n1; a++) leftArr[a] = stmt[low + a];
        for (int b = 0; b < n2; b++) rightArr[b] = stmt[mid + 1 + b];

        int a = 0, b = 0, out = low;
        while (a < n1 && b < n2) {
            if (leftArr[a].postedSec <= rightArr[b].postedSec) stmt[out++] = leftArr[a++];
            else stmt[out++] = rightArr[b++];
        }
        while (a < n1) stmt[out++] = leftArr[a++];
        while (b < n2) stmt[out++] = rightArr[b++];
    }

    public static void main(String[] args) {
        Entry[] listOne = {
            new Entry("TX204", 39600, "DEBIT", 450),
            new Entry("TX201", 34200, "CREDIT", 9500),
            new Entry("TX202", 34200, "DEBIT", 7200),
            new Entry("TX203", 34200, "DEBIT", 300),
            new Entry("TX200", 31500, "DEBIT", 180)
        };
        Entry[] listTwo = listOne.clone();

        insertionByTime(listOne);
        mergeByTime(listTwo, 0, listTwo.length - 1);

        System.out.println("Ordered statement keeping same-timestamp order:");
        double runningBal = 0;
        for (Entry row : listTwo) {
            runningBal += row.mode.equals("CREDIT") ? row.value : -row.value;
            System.out.println("  " + row + " => Running Bal: " + runningBal);
        }
    }
}

/*
output
Ordered statement keeping same-timestamp order:
  TX200 [sec=31500, DEBIT 180.0] => Running Bal: -180.0
  TX201 [sec=34200, CREDIT 9500.0] => Running Bal: 9320.0
  TX202 [sec=34200, DEBIT 7200.0] => Running Bal: 2120.0
  TX203 [sec=34200, DEBIT 300.0] => Running Bal: 1820.0
  TX204 [sec=39600, DEBIT 450.0] => Running Bal: 1370.0

we need to sort customer statements without reordering entries that share the same timestamp
both insertion sort and merge sort are stable so credit stays before debit at the same time
this keeps the running balance accurate during audits and avoids false negative balance alerts
*/
