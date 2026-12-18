import java.util.HashMap;

public class Task2 {

    static void scanClaimRows(String[][] claimRows) {
        if (claimRows.length == 0) {
            System.out.println("Empty claims list.");
            return;
        }
        HashMap<String, String> seenMap = new HashMap<>();
        for (int row = 0; row < claimRows.length; row++) {
            String claimCode = claimRows[row][0];
            String policyNo = claimRows[row][1].replace(" ", "").toUpperCase();
            String incDate = claimRows[row][2].replace(" ", "");
            String lookupKey = policyNo + "_" + incDate;

            if (seenMap.containsKey(lookupKey)) {
                System.out.println("Duplicate found: " + claimCode + " matches " + seenMap.get(lookupKey));
            } else {
                seenMap.put(lookupKey, claimCode);
            }
        }
    }

    public static void main(String[] args) {
        scanClaimRows(new String[0][0]);

        String[][] claimRows = {
            {"CLM-101", "pol 8821", "2026-12-01"},
            {"CLM-102", "POL8821", "2026-12-01"},
            {"CLM-103", "POL 9900", "2026-12-03"},
            {"CLM-104", "pol  9900", "2026 - 12 - 03"},
            {"CLM-105", "POL7711", "2026-12-05"}
        };
        scanClaimRows(claimRows);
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