public class Task4 {

    static int maxHighDays(int[] dailyCounts) {
        int curRun = 0;
        int bestRun = 0;
        for (int day = 0; day < dailyCounts.length; day++) {
            if (dailyCounts[day] > 100) {
                curRun++;
                if (curRun > bestRun) {
                    bestRun = curRun;
                }
            } else {
                curRun = 0;
            }
        }
        return bestRun;
    }

    public static void main(String[] args) {
        int[] blankDays = {};
        int[] lowDays = {40, 90, 100, 75};
        int[] spikeDays = {85, 110, 140, 135, 95, 120, 155, 180, 112, 90, 105};

        System.out.println("Empty input: " + maxHighDays(blankDays));
        System.out.println("All <= 100: " + maxHighDays(lowDays));
        System.out.println("Longest run > 100: " + maxHighDays(spikeDays) + " days");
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