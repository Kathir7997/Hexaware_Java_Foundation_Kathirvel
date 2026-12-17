import java.io.File;
import java.util.ArrayList;
import java.util.Random;
import java.util.Scanner;

public class Task1 {

    static int linearSearch(int[] ids, int target) {
        for (int i = 0; i < ids.length; i++) {
            if (ids[i] == target) {
                return i;
            }
        }
        return -1;
    }

    static int binarySearch(int[] ids, int target) {
        int left = 0;
        int right = ids.length - 1;
        while (left <= right) {
            int mid = (left + right) / 2;
            if (ids[mid] == target) {
                return mid;
            } else if (ids[mid] < target) {
                left = mid + 1;
            } else {
                right = mid - 1;
            }
        }
        return -1;
    }

    public static void main(String[] args) throws Exception {
        ArrayList<Integer> idList = new ArrayList<>();
        ArrayList<String> custList = new ArrayList<>();
        ArrayList<Double> amtList = new ArrayList<>();
        ArrayList<String> timeList = new ArrayList<>();

        Scanner sc = new Scanner(new File("orders.csv"));
        sc.nextLine();
        while (sc.hasNextLine()) {
            String[] p = sc.nextLine().split(",");
            idList.add(Integer.parseInt(p[0]));
            custList.add(p[1]);
            amtList.add(Double.parseDouble(p[2]));
            timeList.add(p[3]);
        }
        sc.close();

        int[] csvIds = new int[idList.size()];
        for (int i = 0; i < idList.size(); i++) {
            csvIds[i] = idList.get(i);
        }

        int pos = binarySearch(csvIds, 1007);
        System.out.println("Loaded orders from orders.csv: " + csvIds.length);
        System.out.println("Lookup ID 1007 -> " + custList.get(pos) + ", Rs." + amtList.get(pos) + " at " + timeList.get(pos));

        int n = 50000;
        int[] benchIds = new int[n];
        for (int i = 0; i < n; i++) {
            benchIds[i] = 1001 + i;
        }

        Random r = new Random(25);
        int[] queries = new int[1000];
        for (int i = 0; i < 1000; i++) {
            queries[i] = 1001 + r.nextInt(n);
        }

        long t1 = System.nanoTime();
        for (int q : queries) {
            linearSearch(benchIds, q);
        }
        long linTime = System.nanoTime() - t1;

        long t2 = System.nanoTime();
        for (int q : queries) {
            binarySearch(benchIds, q);
        }
        long binTime = System.nanoTime() - t2;

        System.out.printf("50,000 records (1,000 lookups) Linear Search: %.3f ms%n", linTime / 1000000.0);
        System.out.printf("50,000 records (1,000 lookups) Binary Search: %.3f ms%n", binTime / 1000000.0);
    }
}
