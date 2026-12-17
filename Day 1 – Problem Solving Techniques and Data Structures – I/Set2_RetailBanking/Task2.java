public class Task2 {

    static class Txn {
        String id;
        int timeSec;
        String type;
        double amount;

        Txn(String id, int timeSec, String type, double amount) {
            this.id = id;
            this.timeSec = timeSec;
            this.type = type;
            this.amount = amount;
        }

        public String toString() {
            return id + " (sec=" + timeSec + ", " + type + " " + amount + ")";
        }
    }

    static void insertionSort(Txn[] arr) {
        for (int i = 1; i < arr.length; i++) {
            Txn key = arr[i];
            int j = i - 1;
            while (j >= 0 && arr[j].timeSec > key.timeSec) {
                arr[j + 1] = arr[j];
                j--;
            }
            arr[j + 1] = key;
        }
    }

    static void mergeSort(Txn[] arr, int left, int right) {
        if (left >= right) return;
        int mid = (left + right) / 2;
        mergeSort(arr, left, mid);
        mergeSort(arr, mid + 1, right);
        merge(arr, left, mid, right);
    }

    static void merge(Txn[] arr, int left, int mid, int right) {
        int n1 = mid - left + 1;
        int n2 = right - mid;
        Txn[] L = new Txn[n1];
        Txn[] R = new Txn[n2];
        for (int i = 0; i < n1; i++) L[i] = arr[left + i];
        for (int j = 0; j < n2; j++) R[j] = arr[mid + 1 + j];

        int i = 0, j = 0, k = left;
        while (i < n1 && j < n2) {
            if (L[i].timeSec <= R[j].timeSec) arr[k++] = L[i++];
            else arr[k++] = R[j++];
        }
        while (i < n1) arr[k++] = L[i++];
        while (j < n2) arr[k++] = R[j++];
    }

    public static void main(String[] args) {
        Txn[] a1 = {
            new Txn("T104", 36900, "DEBIT", 350),
            new Txn("T101", 32400, "CREDIT", 8000),
            new Txn("T102", 32400, "DEBIT", 6500),
            new Txn("T103", 32400, "DEBIT", 250),
            new Txn("T100", 30600, "DEBIT", 120)
        };
        Txn[] a2 = a1.clone();

        insertionSort(a1);
        mergeSort(a2, 0, a2.length - 1);

        System.out.println("Sorted Statement (T101 CREDIT stays before T102/T103 DEBIT at sec=32400):");
        double bal = 0;
        for (Txn t : a2) {
            bal += t.type.equals("CREDIT") ? t.amount : -t.amount;
            System.out.println("  " + t + " -> Balance: " + bal);
        }
    }
}
