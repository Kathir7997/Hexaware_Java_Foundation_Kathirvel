import java.util.HashMap;

public class Task2 {

    static class SkuNode {
        String skuCode;
        int itemPrice;
        SkuNode nextNode;

        SkuNode(String skuCode, int itemPrice) {
            this.skuCode = skuCode;
            this.itemPrice = itemPrice;
        }
    }

    static class SkuHashTable {
        SkuNode[] bucketArr;

        SkuHashTable(int cap) {
            bucketArr = new SkuNode[cap];
        }

        int slotFor(String skuCode) {
            return Math.abs(skuCode.hashCode()) % bucketArr.length;
        }

        void insertSku(String skuCode, int itemPrice) {
            int slot = slotFor(skuCode);
            SkuNode fresh = new SkuNode(skuCode, itemPrice);
            fresh.nextNode = bucketArr[slot];
            bucketArr[slot] = fresh;
        }

        int findSku(String skuCode) {
            int slot = slotFor(skuCode);
            SkuNode ptr = bucketArr[slot];
            while (ptr != null) {
                if (ptr.skuCode.equals(skuCode)) {
                    return ptr.itemPrice;
                }
                ptr = ptr.nextNode;
            }
            return -1;
        }
    }

    public static void main(String[] args) {
        SkuHashTable tinyTable = new SkuHashTable(5);
        String[] sampleCodes = {"SKU-101", "SKU-102", "SKU-103", "SKU-104", "SKU-105", "SKU-106"};
        for (int pos = 0; pos < sampleCodes.length; pos++) {
            int slot = tinyTable.slotFor(sampleCodes[pos]);
            if (tinyTable.bucketArr[slot] != null) {
                System.out.println("Collision at bucket " + slot + ": " + tinyTable.bucketArr[slot].skuCode + " and " + sampleCodes[pos]);
            }
            tinyTable.insertSku(sampleCodes[pos], 100 + pos);
        }
        System.out.println("Lookup SKU-106: " + tinyTable.findSku("SKU-106"));

        int total = 100000;
        SkuHashTable customTable = new SkuHashTable(10000);
        HashMap<String, Integer> builtInMap = new HashMap<>();
        String[] allSkus = new String[total];

        for (int k = 0; k < total; k++) {
            allSkus[k] = "SKU-" + (100000 + k);
            customTable.insertSku(allSkus[k], k);
            builtInMap.put(allSkus[k], k);
        }

        long s1 = System.currentTimeMillis();
        for (int k = 0; k < total; k++) {
            customTable.findSku(allSkus[k]);
        }
        long customMs = System.currentTimeMillis() - s1;

        long s2 = System.currentTimeMillis();
        for (int k = 0; k < total; k++) {
            builtInMap.get(allSkus[k]);
        }
        long mapMs = System.currentTimeMillis() - s2;

        System.out.println("100,000 lookups Custom HashTable: " + customMs + " ms");
        System.out.println("100,000 lookups Built-in HashMap: " + mapMs + " ms");
    }
}

/*
output
Collision at bucket 4: SKU-101 and SKU-106
Lookup SKU-106: 105
100,000 lookups Custom HashTable: 18 ms
100,000 lookups Built-in HashMap: 7 ms

we need instant sku lookup so i have used hashing with chaining in a small bucket array
when two skus map to the same bucket index chaining stores both nodes in a linked list
then we compare with built in hash map on one lakh skus and built in map is faster
*/