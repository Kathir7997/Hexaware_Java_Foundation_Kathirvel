import java.util.ArrayList;
import java.util.Arrays;

public class Task5 {

    static ArrayList<Integer> greedy(int[] coinsDesc, int amount) {
        ArrayList<Integer> res = new ArrayList<>();
        for (int c : coinsDesc) {
            while (amount >= c) {
                amount -= c;
                res.add(c);
            }
        }
        return res;
    }

    static ArrayList<Integer> dp(int[] coins, int amount) {
        int[] dp = new int[amount + 1];
        int[] pick = new int[amount + 1];
        Arrays.fill(dp, amount + 1);
        dp[0] = 0;

        for (int a = 1; a <= amount; a++) {
            for (int c : coins) {
                if (c <= a && dp[a - c] + 1 < dp[a]) {
                    dp[a] = dp[a - c] + 1;
                    pick[a] = c;
                }
            }
        }

        ArrayList<Integer> res = new ArrayList<>();
        while (amount > 0) {
            res.add(pick[amount]);
            amount -= pick[amount];
        }
        return res;
    }

    public static void main(String[] args) {
        int[] inr = {500, 200, 100, 50, 20, 10, 5, 2, 1};
        System.out.println("Greedy for 468: " + greedy(inr, 468));

        int[] trickyDesc = {10, 6, 1};
        int[] trickyAsc = {1, 6, 10};
        System.out.println("Greedy fails on {1, 6, 10} for 12: " + greedy(trickyDesc, 12));
        System.out.println("DP optimal on {1, 6, 10} for 12  : " + dp(trickyAsc, 12));
    }
}
