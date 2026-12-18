import java.util.Random;

public class Task4 {

    public static void main(String[] args) {
        int dayMinutes = 1440;
        int blockMins = 180;
        int[] reqPerMin = new int[dayMinutes];

        Random gen = new Random(10);
        for (int min = 0; min < dayMinutes; min++) {
            reqPerMin[min] = 100 + gen.nextInt(150);
        }
        for (int min = 1080; min < 1260; min++) {
            reqPerMin[min] += 500;
        }

        int winSum = 0;
        for (int min = 0; min < blockMins; min++) {
            winSum += reqPerMin[min];
        }

        int peakSum = winSum;
        int peakStart = 0;
        for (int min = blockMins; min < dayMinutes; min++) {
            winSum = winSum + reqPerMin[min] - reqPerMin[min - blockMins];
            if (winSum > peakSum) {
                peakSum = winSum;
                peakStart = min - blockMins + 1;
            }
        }

        System.out.println("Busiest 3-hour window starts at hour: " + (peakStart / 60) + ":" + (peakStart % 60));
        System.out.println("Max requests in 3 hours: " + peakSum);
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