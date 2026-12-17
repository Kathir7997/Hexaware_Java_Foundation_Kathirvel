import java.util.ArrayList;
import java.util.HashSet;

public class Task3 {

    public static void main(String[] args) {
        String[] sample = {"P101_09:00", "P102_09:00", "P101_09:00", "P103_09:30", "P104_10:00", "P104_10:00"};
        HashSet<String> seen = new HashSet<>();
        System.out.println("Checking sample double-booked slots:");
        for (String s : sample) {
            if (!seen.add(s)) {
                System.out.println("Double booking found -> " + s);
            }
        }

        int n = 20000;
        ArrayList<String> bookings = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            bookings.add("P" + (i % 5000) + "_SLOT" + (i % 20));
        }

        long t1 = System.currentTimeMillis();
        HashSet<String> hs = new HashSet<>();
        int hashConflicts = 0;
        for (String b : bookings) {
            if (!hs.add(b)) hashConflicts++;
        }
        long hashMs = System.currentTimeMillis() - t1;

        long t2 = System.currentTimeMillis();
        int scanConflicts = 0;
        for (int i = 0; i < bookings.size(); i++) {
            for (int j = 0; j < i; j++) {
                if (bookings.get(i).equals(bookings.get(j))) {
                    scanConflicts++;
                    break;
                }
            }
        }
        long scanMs = System.currentTimeMillis() - t2;

        System.out.println("20,000 Bookings (conflicts=" + hashConflicts + "/" + scanConflicts + "):");
        System.out.println("HashSet O(n)    : " + hashMs + " ms");
        System.out.println("List Scan O(n^2): " + scanMs + " ms");
    }
}
