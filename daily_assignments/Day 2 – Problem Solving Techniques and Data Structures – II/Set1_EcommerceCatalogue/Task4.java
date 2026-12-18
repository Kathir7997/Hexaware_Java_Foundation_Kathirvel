import java.util.Random;

public class Task4 {

    public static void main(String[] args) {
        int totalMins = 1440;
        int window = 180;
        int[] rpm = new int[totalMins];

        Random r = new Random(10);
        for (int i = 0; i < totalMins; i++) {
            rpm[i] = 100 + r.nextInt(150);
        }
        for (int i = 1080; i < 1260; i++) {
            rpm[i] += 500;
        }

        int sum = 0;
        for (int i = 0; i < window; i++) {
            sum += rpm[i];
        }

        int maxSum = sum;
        int startMin = 0;
        for (int i = window; i < totalMins; i++) {
            sum = sum + rpm[i] - rpm[i - window];
            if (sum > maxSum) {
                maxSum = sum;
                startMin = i - window + 1;
            }
        }

        System.out.println("Busiest 3-hour window starts at hour: " + (startMin / 60) + ":" + (startMin % 60));
        System.out.println("Max requests in 3 hours: " + maxSum);
    }
}

/*
output
Busiest 3-hour window starts at hour: 18:0
Max requests in 3 hours: 120883

we need the busiest three hour window across the whole day so i used sliding window
instead of adding one hundred eighty minutes again every time we add the new minute and remove the oldest
this keeps the total running time linear across all minutes of the day
*/
