import java.util.HashMap;

public class Task2 {

    static class Entry {
        String sku;
        int price;
        Entry next;

        Entry(String sku, int price) {
            this.sku = sku;
            this.price = price;
        }
    }

    static class MyHashTable {
        Entry[] table;

        MyHashTable(int size) {
            table = new Entry[size];
        }

        int getIndex(String sku) {
            return Math.abs(sku.hashCode()) % table.length;
        }

        void put(String sku, int price) {
            int idx = getIndex(sku);
            Entry e = new Entry(sku, price);
            e.next = table[idx];
            table[idx] = e;
        }

        int get(String sku) {
            int idx = getIndex(sku);
            Entry curr = table[idx];
            while (curr != null) {
                if (curr.sku.equals(sku)) {
                    return curr.price;
                }
                curr = curr.next;
            }
            return -1;
        }
    }

    public static void main(String[] args) {
        MyHashTable small = new MyHashTable(5);
        String[] sample = {"SKU-101", "SKU-102", "SKU-103", "SKU-104", "SKU-105", "SKU-106"};
        for (int i = 0; i < sample.length; i++) {
            int idx = small.getIndex(sample[i]);
            if (small.table[idx] != null) {
                System.out.println("Collision at bucket " + idx + ": " + small.table[idx].sku + " and " + sample[i]);
            }
            small.put(sample[i], 100 + i);
        }
        System.out.println("Lookup SKU-106: " + small.get("SKU-106"));

        int n = 100000;
        MyHashTable custom = new MyHashTable(10000);
        HashMap<String, Integer> map = new HashMap<>();
        String[] skus = new String[n];

        for (int i = 0; i < n; i++) {
            skus[i] = "SKU-" + (100000 + i);
            custom.put(skus[i], i);
            map.put(skus[i], i);
        }

        long t1 = System.currentTimeMillis();
        for (int i = 0; i < n; i++) {
            custom.get(skus[i]);
        }
        long customTime = System.currentTimeMillis() - t1;

        long t2 = System.currentTimeMillis();
        for (int i = 0; i < n; i++) {
            map.get(skus[i]);
        }
        long mapTime = System.currentTimeMillis() - t2;

        System.out.println("100,000 lookups Custom HashTable: " + customTime + " ms");
        System.out.println("100,000 lookups Built-in HashMap: " + mapTime + " ms");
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
