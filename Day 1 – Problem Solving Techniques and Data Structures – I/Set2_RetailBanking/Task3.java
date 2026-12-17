import java.util.ArrayList;
import java.util.HashMap;

public class Task3 {

    static class Posting {
        String id, account, merchant;
        double amount;
        int timeSec;

        Posting(String id, String account, double amount, String merchant, int timeSec) {
            this.id = id;
            this.account = account;
            this.amount = amount;
            this.merchant = merchant;
            this.timeSec = timeSec;
        }
    }

    public static void main(String[] args) {
        Posting[] list = {
            new Posting("T501", "A101", 1499.0, "Amazon", 33000),
            new Posting("T502", "A101", 1499.0, "Amazon", 33042),
            new Posting("T503", "A101", 1499.0, "Amazon", 33150),
            new Posting("T504", "A202", 850.0, "Shell", 33300),
            new Posting("T505", "A303", 420.0, "BigMart", 33610),
            new Posting("T506", "A303", 420.0, "BigMart", 33660)
        };

        HashMap<String, ArrayList<Integer>> map = new HashMap<>();
        System.out.println("Checking duplicate postings within 60 seconds:");

        for (Posting p : list) {
            String key = p.account + "_" + p.amount + "_" + p.merchant;
            if (!map.containsKey(key)) {
                map.put(key, new ArrayList<>());
            }
            for (int prevSec : map.get(key)) {
                int gap = Math.abs(p.timeSec - prevSec);
                if (gap <= 60) {
                    System.out.println("Duplicate alert -> " + p.id + " (" + p.account + ", " + p.merchant + ", gap=" + gap + "s)");
                }
            }
            map.get(key).add(p.timeSec);
        }
    }
}
