public class Task5 {

    static boolean checkRoutePalindrome(String routeText) {
        String[] hubTokens = routeText.trim().split("[^a-zA-Z0-9]+");
        int startPtr = 0;
        int endPtr = hubTokens.length - 1;
        while (startPtr < endPtr) {
            if (!hubTokens[startPtr].equalsIgnoreCase(hubTokens[endPtr])) {
                return false;
            }
            startPtr++;
            endPtr--;
        }
        return true;
    }

    public static void main(String[] args) {
        String routeOne = "DEL -> BOM -> HYD -> bom - del";
        String routeTwo = "DEL -> BOM -> BLR -> MAA";

        System.out.println(routeOne + " -> " + checkRoutePalindrome(routeOne));
        System.out.println(routeTwo + " -> " + checkRoutePalindrome(routeTwo));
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