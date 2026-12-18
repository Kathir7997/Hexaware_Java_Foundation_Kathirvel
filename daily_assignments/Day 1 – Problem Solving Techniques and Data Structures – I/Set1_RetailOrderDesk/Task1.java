import java.io.File;
import java.util.ArrayList;
import java.util.Random;
import java.util.Scanner;

public class Task1 {

    static int findLinear(int[] orderNums, int key) {
        for (int pos = 0; pos < orderNums.length; pos++) {
            if (orderNums[pos] == key) {
                return pos;
            }
        }
        return -1;
    }

    static int findBinary(int[] orderNums, int key) {
        int start = 0;
        int end = orderNums.length - 1;
        while (start <= end) {
            int middle = (start + end) / 2;
            if (orderNums[middle] == key) {
                return middle;
            } else if (orderNums[middle] < key) {
                start = middle + 1;
            } else {
                end = middle - 1;
            }
        }
        return -1;
    }

    public static void main(String[] args) throws Exception {
        ArrayList<Integer> loadedIds = new ArrayList<>();
        ArrayList<String> buyerIds = new ArrayList<>();
        ArrayList<Double> orderPrices = new ArrayList<>();
        ArrayList<String> timeList = new ArrayList<>();

        Scanner fileReader = new Scanner(new File("orders.csv"));
        fileReader.nextLine();
        while (fileReader.hasNextLine()) {
            String[] cols = fileReader.nextLine().split(",");
            loadedIds.add(Integer.parseInt(cols[0]));
            buyerIds.add(cols[1]);
            orderPrices.add(Double.parseDouble(cols[2]));
            timeList.add(cols[3]);
        }
        fileReader.close();

        int[] csvNums = new int[loadedIds.size()];
        for (int k = 0; k < loadedIds.size(); k++) {
            csvNums[k] = loadedIds.get(k);
        }

        int foundPos = findBinary(csvNums, 1007);
        System.out.println("Orders read from file: " + csvNums.length);
        System.out.println("Order 1007 details -> Customer " + buyerIds.get(foundPos) + ", Amount Rs." + orderPrices.get(foundPos) + ", Time " + timeList.get(foundPos));

        int total = 50000;
        int[] bigIds = new int[total];
        for (int k = 0; k < total; k++) {
            bigIds[k] = 1001 + k;
        }

        Random gen = new Random(31);
        int[] searchKeys = new int[1000];
        for (int k = 0; k < 1000; k++) {
            searchKeys[k] = 1001 + gen.nextInt(total);
        }

        long s1 = System.nanoTime();
        for (int key : searchKeys) {
            findLinear(bigIds, key);
        }
        long linNs = System.nanoTime() - s1;

        long s2 = System.nanoTime();
        for (int key : searchKeys) {
            findBinary(bigIds, key);
        }
        long binNs = System.nanoTime() - s2;

        System.out.printf("Benchmark on 50,000 orders (1,000 searches) - Linear: %.3f ms%n", linNs / 1000000.0);
        System.out.printf("Benchmark on 50,000 orders (1,000 searches) - Binary: %.3f ms%n", binNs / 1000000.0);
    }
}

/*
output
Orders read from file: 10
Order 1007 details -> Customer C106, Amount Rs.2499.0, Time 09:18
Benchmark on 50,000 orders (1,000 searches) - Linear: 22.099 ms
Benchmark on 50,000 orders (1,000 searches) - Binary: 0.946 ms

we need fast order lookup by id so i compared linear search and binary search
linear search scans every order one by one while binary search cuts the sorted list in half
on fifty thousand orders binary search finishes much faster because it checks only few steps
*/
