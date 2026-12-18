import java.io.File;
import java.util.HashMap;
import java.util.Scanner;

public class Task3 {

    public static void main(String[] args) throws Exception {
        System.out.println("Scanning orders.csv for duplicate submissions:");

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
                System.out.println("Alert: Order " + ordNum + " is a duplicate of " + dupMap.get(dupKey)
                        + " [Customer=" + buyer + ", Price=Rs." + price + ", Time=" + minute + "]");
            } else {
                dupMap.put(dupKey, ordNum);
            }
        }
        fileReader.close();

        System.out.println("Average Time: O(n), Extra Space: O(n)");
    }
}

/*
output
Scanning orders.csv for duplicate submissions:
Alert: Order 1004 is a duplicate of 1001 [Customer=C101, Price=Rs.450.00, Time=09:05]
Average Time: O(n), Extra Space: O(n)

we need to catch duplicate orders before payment so i used a hash map here
each key combines customer id amount and minute so repeated submissions match in constant average time
scanning all orders takes linear time and stores seen keys in linear space
*/
