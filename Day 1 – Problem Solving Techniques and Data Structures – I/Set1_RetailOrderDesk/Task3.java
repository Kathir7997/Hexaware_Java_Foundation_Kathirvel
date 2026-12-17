import java.io.File;
import java.util.HashMap;
import java.util.Scanner;

public class Task3 {

    public static void main(String[] args) throws Exception {
        System.out.println("Checking duplicate orders in orders.csv (same customer, amount, minute):");

        HashMap<String, String> seen = new HashMap<>();
        Scanner sc = new Scanner(new File("orders.csv"));
        sc.nextLine();
        while (sc.hasNextLine()) {
            String[] p = sc.nextLine().split(",");
            String orderId = p[0];
            String custId = p[1];
            String amount = p[2];
            String minute = p[3];

            String key = custId + "_" + amount + "_" + minute;
            if (seen.containsKey(key)) {
                System.out.println("Duplicate found -> " + orderId + " matches " + seen.get(key)
                        + " (" + custId + ", Rs." + amount + " at " + minute + ")");
            } else {
                seen.put(key, orderId);
            }
        }
        sc.close();

        System.out.println("Time Complexity : O(n)");
        System.out.println("Space Complexity: O(n)");
    }
}
