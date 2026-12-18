public class Task4 {

    public static void main(String[] args) {
        int[] parcels = {120, 145, 210, 340, 410, 390, 280, 190, 260, 480, 520, 495, 430, 310, 220, 160};
        int k = 4;

        int sum = 0;
        for (int i = 0; i < k; i++) {
            sum += parcels[i];
        }

        int maxSum = sum;
        int start = 0;
        for (int i = k; i < parcels.length; i++) {
            sum = sum + parcels[i] - parcels[i - k];
            if (sum > maxSum) {
                maxSum = sum;
                start = i - k + 1;
            }
        }

        double avg = (double) maxSum / k;
        System.out.println("Best 4-hour window: hour " + start + " to " + (start + k - 1));
        System.out.println("Highest average: " + avg);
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
