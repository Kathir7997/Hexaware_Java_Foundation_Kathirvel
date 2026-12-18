public class Task5 {

    public static void main(String[] args) {
        int[] cartValues = {150, 250, 300, 450, 500, 650, 750, 850};
        int giftAmount = 1000;

        int lowPtr = 0;
        int highPtr = cartValues.length - 1;

        System.out.println("Pairs adding up to " + giftAmount + ":");
        while (lowPtr < highPtr) {
            int pairSum = cartValues[lowPtr] + cartValues[highPtr];
            if (pairSum == giftAmount) {
                System.out.println(cartValues[lowPtr] + " + " + cartValues[highPtr] + " = " + giftAmount);
                lowPtr++;
                highPtr--;
            } else if (pairSum < giftAmount) {
                lowPtr++;
            } else {
                highPtr--;
            }
        }
    }
}

/*
output
Pairs adding up to 1000:
150 + 850 = 1000
250 + 750 = 1000

we need all pairs that equal the gift card amount from a sorted list so i used two pointers
one pointer starts at the smallest value and the other starts at the largest value
moving the pointers inward based on the sum finds all valid pairs in one single pass
*/