public class Task5 {

    public static void main(String[] args) {
        int[] orders = {150, 250, 300, 450, 500, 650, 750, 850};
        int giftCard = 1000;

        int left = 0;
        int right = orders.length - 1;

        System.out.println("Pairs adding up to " + giftCard + ":");
        while (left < right) {
            int sum = orders[left] + orders[right];
            if (sum == giftCard) {
                System.out.println(orders[left] + " + " + orders[right] + " = " + giftCard);
                left++;
                right--;
            } else if (sum < giftCard) {
                left++;
            } else {
                right--;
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
