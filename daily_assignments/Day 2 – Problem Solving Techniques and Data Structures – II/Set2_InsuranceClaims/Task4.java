public class Task4 {

    static int longestStreak(int[] claims) {
        int count = 0;
        int max = 0;
        for (int i = 0; i < claims.length; i++) {
            if (claims[i] > 100) {
                count++;
                if (count > max) {
                    max = count;
                }
            } else {
                count = 0;
            }
        }
        return max;
    }

    public static void main(String[] args) {
        int[] empty = {};
        int[] noSpike = {40, 90, 100, 75};
        int[] normal = {85, 110, 140, 135, 95, 120, 155, 180, 112, 90, 105};

        System.out.println("Empty input: " + longestStreak(empty));
        System.out.println("All <= 100: " + longestStreak(noSpike));
        System.out.println("Longest run > 100: " + longestStreak(normal) + " days");
    }
}

/*
output
Empty input: 0
All <= 100: 0
Longest run > 100: 4 days

we need the longest streak of days where claims crossed hundred so i used a sliding window counter
when daily claims stay above hundred the window grows and otherwise the streak resets back to zero
i tested empty input and low claim days along with normal spike days in linear time
*/
