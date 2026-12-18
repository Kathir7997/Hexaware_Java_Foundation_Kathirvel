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
            new CardTxn("T501", "A101", 1499.0, "Amazon", 33000),
            new CardTxn("T502", "A101", 1499.0, "Amazon", 33042),
            new CardTxn("T503", "A101", 1499.0, "Amazon", 33150),
            new CardTxn("T504", "A202", 850.0, "Shell", 33300),
            new CardTxn("T505", "A303", 420.0, "BigMart", 33610),
            new CardTxn("T506", "A303", 420.0, "BigMart", 33660)
        };

        HashMap<String, ArrayList<Integer>> seenTimes = new HashMap<>();
        System.out.println("Checking duplicate postings within 60 seconds:");

        for (CardTxn item : txns) {
            String bucketKey = item.acctNo + "_" + item.amt + "_" + item.shopName;
            if (!seenTimes.containsKey(bucketKey)) {
                seenTimes.put(bucketKey, new ArrayList<>());
            }
            for (int earlier : seenTimes.get(bucketKey)) {
                int diff = Math.abs(item.secTime - earlier);
                if (diff <= 60) {
                    System.out.println("Duplicate alert -> " + item.txnId + " (" + item.acctNo + ", " + item.shopName + ", gap=" + diff + "s)");
                }
            }
            seenTimes.get(bucketKey).add(item.secTime);
        }
    }
}

/*
output
Checking duplicate postings within 60 seconds:
Duplicate alert -> T502 (A101, Amazon, gap=42s)
Duplicate alert -> T506 (A303, BigMart, gap=50s)

we need to detect duplicate postings within sixty seconds so i used a hash map here
each key groups transactions with the same account amount and merchant in constant average time
then we only compare timestamps inside that matching group to catch postings within sixty seconds
*/
