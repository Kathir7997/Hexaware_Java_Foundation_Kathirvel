import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedList;
import java.util.Queue;

public class Task3 {

    static void linkHubs(HashMap<String, ArrayList<String>> netMap, String hubA, String hubB) {
        netMap.get(hubA).add(hubB);
        netMap.get(hubB).add(hubA);
    }

    static void minHopsRoute(HashMap<String, ArrayList<String>> netMap, String srcHub, String dstHub) {
        HashMap<String, String> prevHub = new HashMap<>();
        Queue<String> hopQueue = new LinkedList<>();
        hopQueue.add(srcHub);
        prevHub.put(srcHub, null);

        while (!hopQueue.isEmpty()) {
            String curHub = hopQueue.poll();
            if (curHub.equals(dstHub)) break;
            for (String neighbor : netMap.get(curHub)) {
                if (!prevHub.containsKey(neighbor)) {
                    prevHub.put(neighbor, curHub);
                    hopQueue.add(neighbor);
                }
            }
        }

        ArrayList<String> hopPath = new ArrayList<>();
        String ptr = dstHub;
        while (ptr != null) {
            hopPath.add(0, ptr);
            ptr = prevHub.get(ptr);
        }
        System.out.println("Fewest-hop route: " + hopPath + " (" + (hopPath.size() - 1) + " hops)");
    }

    static void walkDfs(String curHub, HashMap<String, ArrayList<String>> netMap,
                        HashSet<String> seenSet, ArrayList<String> reachList) {
        seenSet.add(curHub);
        reachList.add(curHub);
        for (String neighbor : netMap.get(curHub)) {
            if (!seenSet.contains(neighbor)) {
                walkDfs(neighbor, netMap, seenSet, reachList);
            }
        }
    }

    public static void main(String[] args) {
        String[] depotHubs = {"DEL", "JAI", "AMD", "BOM", "PNQ", "HYD", "BLR", "MAA", "COK", "CCU"};
        HashMap<String, ArrayList<String>> netMap = new HashMap<>();
        for (String hub : depotHubs) netMap.put(hub, new ArrayList<>());

        linkHubs(netMap, "DEL", "JAI");
        linkHubs(netMap, "DEL", "CCU");
        linkHubs(netMap, "JAI", "AMD");
        linkHubs(netMap, "AMD", "BOM");
        linkHubs(netMap, "BOM", "PNQ");
        linkHubs(netMap, "PNQ", "HYD");
        linkHubs(netMap, "HYD", "BLR");
        linkHubs(netMap, "BLR", "MAA");
        linkHubs(netMap, "BLR", "COK");
        linkHubs(netMap, "CCU", "HYD");
        linkHubs(netMap, "HYD", "MAA");

        System.out.println("Adjacency List:");
        for (String hub : depotHubs) {
            System.out.println("  " + hub + " -> " + netMap.get(hub));
        }

        minHopsRoute(netMap, "DEL", "COK");

        ArrayList<String> reachList = new ArrayList<>();
        walkDfs("DEL", netMap, new HashSet<>(), reachList);
        System.out.println("Reachable from DEL (DFS): " + reachList);
    }
}

/*
output
Adjacency List:
  DEL -> [JAI, CCU]
  JAI -> [DEL, AMD]
  AMD -> [JAI, BOM]
  BOM -> [AMD, PNQ]
  PNQ -> [BOM, HYD]
  HYD -> [PNQ, BLR, CCU, MAA]
  BLR -> [HYD, MAA, COK]
  MAA -> [BLR, HYD]
  COK -> [BLR]
  CCU -> [DEL, HYD]
Fewest-hop route: [DEL, CCU, HYD, BLR, COK] (4 hops)
Reachable from DEL (DFS): [DEL, JAI, AMD, BOM, PNQ, HYD, BLR, MAA, COK, CCU]

we need to represent ten hubs and direct routes so i used an adjacency list graph
breadth first search finds the route with the fewest hops between two hubs in linear time
depth first search visits all hubs reachable from the central depot by exploring each branch fully
*/