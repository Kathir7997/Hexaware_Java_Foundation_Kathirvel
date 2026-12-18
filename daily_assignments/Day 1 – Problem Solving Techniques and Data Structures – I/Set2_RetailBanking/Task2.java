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
            return txnCode + " (sec=" + postedSec + ", " + mode + " " + value + ")";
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
            new Entry("T104", 36900, "DEBIT", 350),
            new Entry("T101", 32400, "CREDIT", 8000),
            new Entry("T102", 32400, "DEBIT", 6500),
            new Entry("T103", 32400, "DEBIT", 250),
            new Entry("T100", 30600, "DEBIT", 120)
        };
        Entry[] listTwo = listOne.clone();

        insertionByTime(listOne);
        mergeByTime(listTwo, 0, listTwo.length - 1);

        System.out.println("Sorted Statement (T101 CREDIT stays before T102/T103 DEBIT at sec=32400):");
        double runningBal = 0;
        for (Entry row : listTwo) {
            runningBal += row.mode.equals("CREDIT") ? row.value : -row.value;
            System.out.println("  " + row + " -> Balance: " + runningBal);
        }
    }
}

/*
output
Sorted Statement (T101 CREDIT stays before T102/T103 DEBIT at sec=32400):
  T100 (sec=30600, DEBIT 120.0) -> Balance: -120.0
  T101 (sec=32400, CREDIT 8000.0) -> Balance: 7880.0
  T102 (sec=32400, DEBIT 6500.0) -> Balance: 1380.0
  T103 (sec=32400, DEBIT 250.0) -> Balance: 1130.0
  T104 (sec=36900, DEBIT 350.0) -> Balance: 780.0

we need to sort customer statements without reordering entries that share the same timestamp
both insertion sort and merge sort are stable so credit stays before debit at the same time
this keeps the running balance accurate during audits and avoids false negative balance alerts
*/
