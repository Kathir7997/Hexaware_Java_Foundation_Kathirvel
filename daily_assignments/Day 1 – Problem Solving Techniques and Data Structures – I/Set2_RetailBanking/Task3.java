import java.util.ArrayList;
import java.util.HashMap;

public class Task3 {

    static class CardTxn {
        String txnId, acctNo, shopName;
        double amt;
        int secTime;

        CardTxn(String txnId, String acctNo, double amt, String shopName, int secTime) {
            this.txnId = txnId;
            this.acctNo = acctNo;
            this.amt = amt;
            this.shopName = shopName;
            this.secTime = secTime;
        }
    }

    public static void main(String[] args) {
        CardTxn[] txns = {
            new CardTxn("B801", "AC-11", 2150.0, "Flipkart", 34000),
            new CardTxn("B802", "AC-11", 2150.0, "Flipkart", 34038),
            new CardTxn("B803", "AC-11", 2150.0, "Flipkart", 34180),
            new CardTxn("B804", "AC-22", 640.0, "HPCL", 34300),
            new CardTxn("B805", "AC-33", 890.0, "DMart", 34510),
            new CardTxn("B806", "AC-33", 890.0, "DMart", 34555)
        };

        HashMap<String, ArrayList<Integer>> seenTimes = new HashMap<>();
        System.out.println("Duplicate card postings within 60 seconds:");

        for (CardTxn item : txns) {
            String bucketKey = item.acctNo + "_" + item.amt + "_" + item.shopName;
            if (!seenTimes.containsKey(bucketKey)) {
                seenTimes.put(bucketKey, new ArrayList<>());
            }
            for (int earlier : seenTimes.get(bucketKey)) {
                int diff = Math.abs(item.secTime - earlier);
                if (diff <= 60) {
                    System.out.println("  Flagged: " + item.txnId + " (" + item.acctNo + ", " + item.shopName + ", " + diff + "s apart)");
                }
            }
            seenTimes.get(bucketKey).add(item.secTime);
        }
    }
}

/*
output
Duplicate card postings within 60 seconds:
  Flagged: B802 (AC-11, Flipkart, 38s apart)
  Flagged: B806 (AC-33, DMart, 45s apart)

we need to detect duplicate postings within sixty seconds so i used a hash map here
each key groups transactions with the same account amount and merchant in constant average time
then we only compare timestamps inside that matching group to catch postings within sixty seconds
*/
