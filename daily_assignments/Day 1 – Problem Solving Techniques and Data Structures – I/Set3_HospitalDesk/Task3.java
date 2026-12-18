import java.util.ArrayList;
import java.util.HashSet;

public class Task3 {

    public static void main(String[] args) {
        String[] sampleSlots = {"P101_09:00", "P102_09:00", "P101_09:00", "P103_09:30", "P104_10:00", "P104_10:00"};
        HashSet<String> slotSet = new HashSet<>();
        System.out.println("Checking sample double-booked slots:");
        for (String slotKey : sampleSlots) {
            if (!slotSet.add(slotKey)) {
                System.out.println("Double booking found -> " + slotKey);
            }
        }

        int total = 20000;
        ArrayList<String> allBookings = new ArrayList<>();
        for (int k = 0; k < total; k++) {
            allBookings.add("P" + (k % 5000) + "_SLOT" + (k % 20));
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

        System.out.println("20,000 Bookings (conflicts=" + setHits + "/" + scanHits + "):");
        System.out.println("HashSet O(n)    : " + hashMs + " ms");
        System.out.println("List Scan O(n^2): " + scanMs + " ms");
    }
}

/*
output
Checking sample double-booked slots:
Double booking found -> P101_09:00
Double booking found -> P104_10:00
20,000 Bookings (conflicts=15000/15000):
HashSet O(n)    : 8 ms
List Scan O(n^2): 386 ms

we need to prevent double booked slots quickly so i used a hash set keyed by patient and slot
a nested list scan checks every earlier booking in nsquare time which stalls at high volume
hash set detects every conflict in constant average time per booking
*/
