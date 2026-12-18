import java.util.Random;

public class Task5 {

    static int scanCmp = 0;
    static int divideCmp = 0;

    static double[] linearScan(double[] dayAmts) {
        scanCmp = 0;
        double lowVal = dayAmts[0], highVal = dayAmts[0];
        for (int idx = 1; idx < dayAmts.length; idx++) {
            scanCmp++;
            if (dayAmts[idx] < lowVal) lowVal = dayAmts[idx];
            scanCmp++;
            if (dayAmts[idx] > highVal) highVal = dayAmts[idx];
        }
        return new double[]{lowVal, highVal};
    }

    static double[] splitFind(double[] dayAmts, int start, int end) {
        if (start == end) return new double[]{dayAmts[start], dayAmts[start]};
        if (end == start + 1) {
            divideCmp++;
            if (dayAmts[start] < dayAmts[end]) return new double[]{dayAmts[start], dayAmts[end]};
            return new double[]{dayAmts[end], dayAmts[start]};
        }
        int mid = (start + end) / 2;
        double[] leftPair = splitFind(dayAmts, start, mid);
        double[] rightPair = splitFind(dayAmts, mid + 1, end);
        divideCmp += 2;
        return new double[]{Math.min(leftPair[0], rightPair[0]), Math.max(leftPair[1], rightPair[1])};
    }

    public static void main(String[] args) {
        int total = 100000;
        double[] dayAmts = new double[total];
        Random gen = new Random(72);
        for (int k = 0; k < total; k++) {
            dayAmts[k] = 25 + gen.nextInt(49975);
        }

        double[] bruteAns = linearScan(dayAmts);
        divideCmp = 0;
        double[] dcAns = splitFind(dayAmts, 0, total - 1);

        System.out.println("Linear scan      - Min: " + bruteAns[0] + ", Max: " + bruteAns[1] + ", Checks: " + scanCmp);
        System.out.println("Divide & conquer - Min: " + dcAns[0] + ", Max: " + dcAns[1] + ", Checks: " + divideCmp);
        System.out.println("Saved comparisons: " + (scanCmp - divideCmp));
    }
}

/*
output
Linear scan      - Min: 25.0, Max: 49999.0, Checks: 199998
Divide & conquer - Min: 25.0, Max: 49999.0, Checks: 165534
Saved comparisons: 34464

we need highest and lowest transaction amounts with fewer comparisons so i used divide and conquer
splitting the array into pairs and combining left and right min max reduces total comparisons
on one lakh daily amounts divide and conquer saved over thirty four thousand comparisons over brute force
*/
