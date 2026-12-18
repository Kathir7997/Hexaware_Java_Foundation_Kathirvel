import java.util.Arrays;

public class Task5 {

    static int bestDpCount(int[][] shiftSlots) {
        Arrays.sort(shiftSlots, (first, second) -> Integer.compare(first[1], second[1]));
        int len = shiftSlots.length;
        int[] best = new int[len];
        for (int cur = 0; cur < len; cur++) {
            int earlier = -1;
            for (int back = cur - 1; back >= 0; back--) {
                if (shiftSlots[back][1] <= shiftSlots[cur][0]) {
                    earlier = back;
                    break;
                }
            }
            int pickCur = 1 + (earlier != -1 ? best[earlier] : 0);
            int skipCur = (cur > 0) ? best[cur - 1] : 0;
            best[cur] = Math.max(pickCur, skipCur);
        }
        return best[len - 1];
    }

    static int greedyByStart(int[][] shiftSlots) {
        Arrays.sort(shiftSlots, (first, second) -> Integer.compare(first[0], second[0]));
        int picked = 0, endSoFar = -1;
        for (int[] slot : shiftSlots) {
            if (slot[0] >= endSoFar) {
                picked++;
                endSoFar = slot[1];
            }
        }
        return picked;
    }

    static int greedyByFinish(int[][] shiftSlots) {
        Arrays.sort(shiftSlots, (first, second) -> Integer.compare(first[1], second[1]));
        int picked = 0, endSoFar = -1;
        for (int[] slot : shiftSlots) {
            if (slot[0] >= endSoFar) {
                picked++;
                endSoFar = slot[1];
            }
        }
        return picked;
    }

    public static void main(String[] args) {
        int[][] shiftSlots = {
            {540, 660},
            {555, 585},
            {590, 620},
            {615, 635},
            {625, 660},
            {660, 690}
        };

        System.out.println("Maximum appointments (DP)         : " + bestDpCount(shiftSlots.clone()));
        System.out.println("Greedy by earliest finish time    : " + greedyByFinish(shiftSlots.clone()));
        System.out.println("Greedy by earliest start time     : " + greedyByStart(shiftSlots.clone()));
    }
}

/*
output
Maximum appointments (DP)         : 4
Greedy by earliest finish time    : 4
Greedy by earliest start time     : 2

we need maximum non overlapping appointments in a shift so i used dynamic programming here
dynamic programming checks taking or skipping each slot after finding the last non overlapping one
greedy by earliest start picks a long early slot and gets only two while dp finds all four
*/
