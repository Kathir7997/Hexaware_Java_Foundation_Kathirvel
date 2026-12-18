import java.util.Arrays;

public class Task5 {

    static int[] combineClaims(int[] eastList, int[] westList) {
        int[] combined = new int[eastList.length + westList.length];
        int p1 = 0, p2 = 0, out = 0;

        while (p1 < eastList.length && p2 < westList.length) {
            if (eastList[p1] <= westList[p2]) {
                combined[out++] = eastList[p1++];
            } else {
                combined[out++] = westList[p2++];
            }
        }
        while (p1 < eastList.length) combined[out++] = eastList[p1++];
        while (p2 < westList.length) combined[out++] = westList[p2++];
        return combined;
    }

    public static void main(String[] args) {
        int[] blankList = {};
        int[] eastList = {101, 105, 108, 112, 120};
        int[] westList = {102, 105, 110, 115, 125};

        System.out.println("With empty list: " + Arrays.toString(combineClaims(blankList, eastList)));
        System.out.println("Merged claims  : " + Arrays.toString(combineClaims(eastList, westList)));
    }
}

/*
output
With empty list: [101, 105, 108, 112, 120]
Merged claims  : [101, 102, 105, 105, 108, 110, 112, 115, 120, 125]

we need to combine two already sorted claim lists without sorting again so i used two pointers
we compare the current elements from both lists and copy the smaller one into the merged array
this finishes in linear time and handles empty input lists without extra sorting overhead
*/