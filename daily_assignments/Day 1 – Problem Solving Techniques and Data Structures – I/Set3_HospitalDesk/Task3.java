import java.util.ArrayList;
import java.util.HashSet;

public class Task3 {

    public static void main(String[] args) {
        String[] sampleSlots = {"PT-01_09:30", "PT-02_09:30", "PT-01_09:30", "PT-03_10:00", "PT-04_10:30", "PT-04_10:30"};
        HashSet<String> slotSet = new HashSet<>();
        System.out.println("Sample double-booking check:");
        for (String slotKey : sampleSlots) {
            if (!slotSet.add(slotKey)) {
                System.out.println("  Conflict detected -> " + slotKey);
            }
        }

        int total = 20000;
        ArrayList<String> allBookings = new ArrayList<>();
        for (int k = 0; k < total; k++) {
            allBookings.add("PT-" + (k % 5000) + "_S" + (k % 20));
        }

        long s1 = System.currentTimeMillis();
        HashSet<String> fastSet = new HashSet<>();
        int setHits = 0;
        for (String row : allBookings) {
            if (!fastSet.add(row)) setHits++;
        }
        long hashMs = System.currentTimeMillis() - s1;

        long s2 = System.currentTimeMillis();
        int scanHits = 0;
        for (int a = 0; a < allBookings.size(); a++) {
            for (int b = 0; b < a; b++) {
                if (allBookings.get(a).equals(allBookings.get(b))) {
                    scanHits++;
                    break;
                }
            }
        }
        long scanMs = System.currentTimeMillis() - s2;

        System.out.println("20,000 bookings check (conflicts=" + setHits + "/" + scanHits + "):");
        System.out.println("  HashSet time   : " + hashMs + " ms");
        System.out.println("  List scan time : " + scanMs + " ms");
    }
}

/*
output
Sample double-booking check:
  Conflict detected -> PT-01_09:30
  Conflict detected -> PT-04_10:30
20,000 bookings check (conflicts=15000/15000):
  HashSet time   : 10 ms
  List scan time : 323 ms

we need to prevent double booked slots quickly so i used a hash set keyed by patient and slot
a nested list scan checks every earlier booking in nsquare time which stalls at high volume
hash set detects every conflict in constant average time per booking
*/
