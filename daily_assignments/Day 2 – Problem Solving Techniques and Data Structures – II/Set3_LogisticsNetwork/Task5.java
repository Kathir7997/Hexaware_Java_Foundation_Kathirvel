public class Task5 {

    static boolean isPalindrome(String route) {
        String[] hubs = route.trim().split("[^a-zA-Z0-9]+");
        int left = 0;
        int right = hubs.length - 1;
        while (left < right) {
            if (!hubs[left].equalsIgnoreCase(hubs[right])) {
                return false;
            }
            left++;
            right--;
        }
        return true;
    }

    public static void main(String[] args) {
        String r1 = "DEL -> BOM -> HYD -> bom - del";
        String r2 = "DEL -> BOM -> BLR -> MAA";

        System.out.println(r1 + " -> " + isPalindrome(r1));
        System.out.println(r2 + " -> " + isPalindrome(r2));
    }
}

/*
output
DEL -> BOM -> HYD -> bom - del -> true
DEL -> BOM -> BLR -> MAA -> false

we need to check if a route of hub codes reads the same forward and backward so i used two pointers
first we split the route text by separators to extract only the hub codes into an array
then two pointers compare from both ends ignoring letter case until they meet in the middle
*/
