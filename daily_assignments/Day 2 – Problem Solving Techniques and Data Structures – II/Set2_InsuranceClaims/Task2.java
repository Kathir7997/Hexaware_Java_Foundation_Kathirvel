import java.util.HashMap;

public class Task2 {

    static void checkDuplicates(String[][] claims) {
        if (claims.length == 0) {
            System.out.println("Empty claims list.");
            return;
        }
        HashMap<String, String> map = new HashMap<>();
        for (int i = 0; i < claims.length; i++) {
            String claimId = claims[i][0];
            String policy = claims[i][1].replace(" ", "").toUpperCase();
            String date = claims[i][2].replace(" ", "");
            String key = policy + "_" + date;

            if (map.containsKey(key)) {
                System.out.println("Duplicate found: " + claimId + " matches " + map.get(key));
            } else {
                map.put(key, claimId);
            }
        }
    }

    public static void main(String[] args) {
        checkDuplicates(new String[0][0]);

        String[][] claims = {
            {"CLM-101", "pol 8821", "2026-12-01"},
            {"CLM-102", "POL8821", "2026-12-01"},
            {"CLM-103", "POL 9900", "2026-12-03"},
            {"CLM-104", "pol  9900", "2026 - 12 - 03"},
            {"CLM-105", "POL7711", "2026-12-05"}
        };
        checkDuplicates(claims);
        System.out.println("Collisions are handled by storing multiple entries in the same bucket (chaining).");
    }
}

/*
output
Empty claims list.
Duplicate found: CLM-102 matches CLM-101
Duplicate found: CLM-104 matches CLM-103
Collisions are handled by storing multiple entries in the same bucket (chaining).

we need to catch duplicate claims even with different letter case or extra spaces so i normalized the key
storing normalized policy number and date in a hash map checks duplicates in constant average time
hash map handles collisions by chaining entries inside the same bucket and tested empty input too
*/
