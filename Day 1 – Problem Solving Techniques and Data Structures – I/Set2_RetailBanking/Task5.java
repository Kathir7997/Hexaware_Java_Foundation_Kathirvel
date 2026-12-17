import java.util.Random;

public class Task5 {

    static int bruteCmp = 0;
    static int dcCmp = 0;

    static double[] bruteForce(double[] arr) {
        bruteCmp = 0;
        double min = arr[0], max = arr[0];
        for (int i = 1; i < arr.length; i++) {
            bruteCmp++;
            if (arr[i] < min) min = arr[i];
            bruteCmp++;
            if (arr[i] > max) max = arr[i];
        }
        return new double[]{min, max};
    }

    static double[] divideAndConquer(double[] arr, int low, int high) {
        if (low == high) return new double[]{arr[low], arr[low]};
        if (high == low + 1) {
            dcCmp++;
            if (arr[low] < arr[high]) return new double[]{arr[low], arr[high]};
            return new double[]{arr[high], arr[low]};
        }
        int mid = (low + high) / 2;
        double[] L = divideAndConquer(arr, low, mid);
        double[] R = divideAndConquer(arr, mid + 1, high);
        dcCmp += 2;
        return new double[]{Math.min(L[0], R[0]), Math.max(L[1], R[1])};
    }

    public static void main(String[] args) {
        int n = 100000;
        double[] amounts = new double[n];
        Random r = new Random(55);
        for (int i = 0; i < n; i++) {
            amounts[i] = 10 + r.nextInt(49990);
        }

        double[] b = bruteForce(amounts);
        dcCmp = 0;
        double[] d = divideAndConquer(amounts, 0, n - 1);

        System.out.println("Brute Force      -> min=" + b[0] + ", max=" + b[1] + ", comparisons=" + bruteCmp);
        System.out.println("Divide & Conquer -> min=" + d[0] + ", max=" + d[1] + ", comparisons=" + dcCmp);
        System.out.println("Comparisons saved: " + (bruteCmp - dcCmp));
    }
}
