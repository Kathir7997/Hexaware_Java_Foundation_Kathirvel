public class Task4 {

    public static void main(String[] args) {
        int[] hourCounts = {120, 145, 210, 340, 410, 390, 280, 190, 260, 480, 520, 495, 430, 310, 220, 160};
        int blockLen = 4;

        int curSum = 0;
        for (int hr = 0; hr < blockLen; hr++) {
            curSum += hourCounts[hr];
        }

        int bestSum = curSum;
        int bestHour = 0;
        for (int hr = blockLen; hr < hourCounts.length; hr++) {
            curSum = curSum + hourCounts[hr] - hourCounts[hr - blockLen];
            if (curSum > bestSum) {
                bestSum = curSum;
                bestHour = hr - blockLen + 1;
            }
        }

        double peakAvg = (double) bestSum / blockLen;
        System.out.println("Best 4-hour window: hour " + bestHour + " to " + (bestHour + blockLen - 1));
        System.out.println("Highest average: " + peakAvg);
    }
}

/*
output
Best 4-hour window: hour 9 to 12
Highest average: 481.25

we need the four hour block with the highest average parcels so i used a fixed sliding window
we slide the four hour sum forward one hour at a time by adding the next hour and subtracting the old one
dividing the highest four hour sum by four gives the maximum average in linear time
*/