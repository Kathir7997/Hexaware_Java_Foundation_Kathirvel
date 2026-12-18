import java.io.File;
import java.util.ArrayList;
import java.util.Random;
import java.util.Scanner;

public class Task1 {

    static int linearCount = 0;
    static int binaryCount = 0;

    static int findLinear(int[] orderNums, int key) {
        linearCount = 0;
        for (int pos = 0; pos < orderNums.length; pos++) {
            linearCount++;
            if (orderNums[pos] == key) {
                return pos;
            }
        }
        return -1;
    }

    static int findBinary(int[] orderNums, int key) {
        binaryCount = 0;
        int start = 0;
        int end = orderNums.length - 1;
        while (start <= end) {
            int middle = (start + end) / 2;
            binaryCount++;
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
            String line = fileReader.nextLine().trim();
            if (line.isEmpty()) continue;
            String[] cols = line.split(",");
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

        int targetId = 1007;
        int linPos = findLinear(csvNums, targetId);
        int linSteps = linearCount;
        int binPos = findBinary(csvNums, targetId);
        int binSteps = binaryCount;

        System.out.println("Total records in orders.csv: " + csvNums.length);
        System.out.println("Order " + targetId + " details -> Customer " + buyerIds.get(binPos)
                + ", Amount Rs." + orderPrices.get(binPos) + ", Time " + timeList.get(binPos));
        System.out.println("Linear search count for " + targetId + ": " + linSteps + " checks (index " + linPos + ")");
        System.out.println("Binary search count for " + targetId + ": " + binSteps + " checks (index " + binPos + ")");

        int totalSearches = 1000;
        Random gen = new Random(31);
        int[] searchKeys = new int[totalSearches];
        for (int k = 0; k < totalSearches; k++) {
            searchKeys[k] = csvNums[gen.nextInt(csvNums.length)];
        }

        long s1 = System.nanoTime();
        for (int key : searchKeys) {
            findLinear(csvNums, key);
        }
        long linNs = System.nanoTime() - s1;

        long s2 = System.nanoTime();
        for (int key : searchKeys) {
            findBinary(csvNums, key);
        }
        long binNs = System.nanoTime() - s2;

        System.out.printf("Benchmark on %d CSV records (%d searches) - Linear: %.3f ms%n",
                csvNums.length, totalSearches, linNs / 1000000.0);
        System.out.printf("Benchmark on %d CSV records (%d searches) - Binary: %.3f ms%n",
                csvNums.length, totalSearches, binNs / 1000000.0);
    }
}

/*
output
Total records in orders.csv: 10
Order 1007 details -> Customer C106, Amount Rs.2499.0, Time 09:18
Linear search count for 1007: 7 checks (index 6)
Binary search count for 1007: 4 checks (index 6)
Benchmark on 10 CSV records (1000 searches) - Linear: 0.529 ms
Benchmark on 10 CSV records (1000 searches) - Binary: 0.545 ms

we need fast order lookup from the csv file so i compared linear search and binary search
linear search scans records one by one while binary search cuts the sorted csv array in half
binary search takes fewer checks than linear search and stays much faster as records grow
*/
