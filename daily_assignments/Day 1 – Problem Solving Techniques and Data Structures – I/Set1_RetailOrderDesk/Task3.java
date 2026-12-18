import java.io.File;
import java.util.HashMap;
import java.util.Scanner;

public class Task3 {

    public static void main(String[] args) throws Exception {
        System.out.println("Checking duplicate orders in orders.csv (same customer, amount, minute):");

        HashMap<String, String> dupMap = new HashMap<>();
        Scanner fileReader = new Scanner(new File("orders.csv"));
        fileReader.nextLine();
        while (fileReader.hasNextLine()) {
            String[] cols = fileReader.nextLine().split(",");
            String ordNum = cols[0];
            String buyer = cols[1];
            String price = cols[2];
            String minute = cols[3];

            String dupKey = buyer + "_" + price + "_" + minute;
            if (dupMap.containsKey(dupKey)) {
                System.out.println("Duplicate found -> " + ordNum + " matches " + dupMap.get(dupKey)
                        + " (" + buyer + ", Rs." + price + " at " + minute + ")");
            } else {
                dupMap.put(dupKey, ordNum);
            }
        }
        fileReader.close();

        System.out.println("Time Complexity : O(n)");
        System.out.println("Space Complexity: O(n)");
    }
}

/*
output
Checking duplicate orders in orders.csv (same customer, amount, minute):
Duplicate found -> 1004 matches 1001 (C101, Rs.450.00 at 09:05)
Time Complexity : O(n)
Space Complexity: O(n)

we need to catch duplicate orders before payment so i used a hash map here
each key combines customer id amount and minute so repeated submissions match in constant average time
scanning all orders takes linear time and stores seen keys in linear space
*/
