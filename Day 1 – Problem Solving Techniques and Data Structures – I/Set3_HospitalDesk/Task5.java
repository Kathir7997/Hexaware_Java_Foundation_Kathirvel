import java.util.Arrays;

public class Task5 {

    static int maxAppointmentsDP(int[][] slots) {
        Arrays.sort(slots, (a, b) -> Integer.compare(a[1], b[1]));
        int n = slots.length;
        int[] dp = new int[n];
        for (int i = 0; i < n; i++) {
            int prev = -1;
            for (int j = i - 1; j >= 0; j--) {
                if (slots[j][1] <= slots[i][0]) {
                    prev = j;
                    break;
                }
            }
            int take = 1 + (prev != -1 ? dp[prev] : 0);
            int skip = (i > 0) ? dp[i - 1] : 0;
            dp[i] = Math.max(take, skip);
        }
        return dp[n - 1];
    }

    static int greedyEarliestStart(int[][] slots) {
        Arrays.sort(slots, (a, b) -> Integer.compare(a[0], b[0]));
        int count = 0, lastEnd = -1;
        for (int[] s : slots) {
            if (s[0] >= lastEnd) {
                count++;
                lastEnd = s[1];
            }
        }
        return count;
    }

    static int greedyEarliestEnd(int[][] slots) {
        Arrays.sort(slots, (a, b) -> Integer.compare(a[1], b[1]));
        int count = 0, lastEnd = -1;
        for (int[] s : slots) {
            if (s[0] >= lastEnd) {
                count++;
                lastEnd = s[1];
            }
        }
        return count;
    }

    public static void main(String[] args) {
        int[][] slots = {
            {540, 660},
            {555, 585},
            {590, 620},
            {615, 635},
            {625, 660},
            {660, 690}
        };

        System.out.println("DP Optimal Max Appointments : " + maxAppointmentsDP(slots.clone()));
        System.out.println("Greedy Earliest Finish      : " + greedyEarliestEnd(slots.clone()));
        System.out.println("Greedy Earliest Start       : " + greedyEarliestStart(slots.clone()));
    }
}
