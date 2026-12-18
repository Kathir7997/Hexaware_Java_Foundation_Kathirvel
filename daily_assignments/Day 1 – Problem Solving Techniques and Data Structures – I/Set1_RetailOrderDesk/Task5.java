import java.util.ArrayList;
import java.util.Arrays;

public class Task5 {

    static ArrayList<Integer> greedyRefund(int[] notesDesc, int refundAmt) {
        ArrayList<Integer> chosen = new ArrayList<>();
        for (int note : notesDesc) {
            while (refundAmt >= note) {
                refundAmt -= note;
                chosen.add(note);
            }
        }
        return chosen;
    }

    static ArrayList<Integer> dpRefund(int[] notesAsc, int refundAmt) {
        int[] minCount = new int[refundAmt + 1];
        int[] usedNote = new int[refundAmt + 1];
        Arrays.fill(minCount, refundAmt + 1);
        minCount[0] = 0;

        for (int val = 1; val <= refundAmt; val++) {
            for (int note : notesAsc) {
                if (note <= val && minCount[val - note] + 1 < minCount[val]) {
                    minCount[val] = minCount[val - note] + 1;
                    usedNote[val] = note;
                }
            }
        }

        ArrayList<Integer> chosen = new ArrayList<>();
        while (refundAmt > 0) {
            chosen.add(usedNote[refundAmt]);
            refundAmt -= usedNote[refundAmt];
        }
        return chosen;
    }

    public static void main(String[] args) {
        int[] inrNotes = {500, 200, 100, 50, 20, 10, 5, 2, 1};
        System.out.println("Greedy for 468: " + greedyRefund(inrNotes, 468));

        int[] specialDesc = {10, 6, 1};
        int[] specialAsc = {1, 6, 10};
        System.out.println("Greedy fails on {1, 6, 10} for 12: " + greedyRefund(specialDesc, 12));
        System.out.println("DP optimal on {1, 6, 10} for 12  : " + dpRefund(specialAsc, 12));
    }
}

/*
output
Greedy for 468: [200, 200, 50, 10, 5, 2, 1]
Greedy fails on {1, 6, 10} for 12: [10, 1, 1]
DP optimal on {1, 6, 10} for 12  : [6, 6]

we need minimum notes or coins for a refund so i tried greedy and dynamic programming
greedy picks the biggest coin first and works for standard currency but fails on one six ten
dynamic programming checks all smaller amounts and finds the fewest two coins for twelve
*/
