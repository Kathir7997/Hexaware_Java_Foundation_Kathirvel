import java.util.Arrays;

public class Task5 {

    static int[] merge(int[] a, int[] b) {
        int[] res = new int[a.length + b.length];
        int i = 0, j = 0, k = 0;

        while (i < a.length && j < b.length) {
            if (a[i] <= b[j]) {
                res[k++] = a[i++];
            } else {
                res[k++] = b[j++];
            }
        }
        while (i < a.length) res[k++] = a[i++];
        while (j < b.length) res[k++] = b[j++];
        return res;
    }

    public static void main(String[] args) {
        int[] empty = {};
        int[] office1 = {101, 105, 108, 112, 120};
        int[] office2 = {102, 105, 110, 115, 125};

        System.out.println("With empty list: " + Arrays.toString(merge(empty, office1)));
        System.out.println("Merged claims  : " + Arrays.toString(merge(office1, office2)));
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
