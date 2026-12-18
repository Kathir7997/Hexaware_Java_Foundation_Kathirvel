import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedList;
import java.util.Queue;

public class Task3 {

    static void addRoute(HashMap<String, ArrayList<String>> graph, String a, String b) {
        graph.get(a).add(b);
        graph.get(b).add(a);
    }

    static void fewestHopsBFS(HashMap<String, ArrayList<String>> graph, String start, String end) {
        HashMap<String, String> parent = new HashMap<>();
        Queue<String> q = new LinkedList<>();
        q.add(start);
        parent.put(start, null);

        while (!q.isEmpty()) {
            String curr = q.poll();
            if (curr.equals(end)) break;
            for (String next : graph.get(curr)) {
                if (!parent.containsKey(next)) {
                    parent.put(next, curr);
                    q.add(next);
                }
            }
        }

        ArrayList<String> route = new ArrayList<>();
        String step = end;
        while (step != null) {
            route.add(0, step);
            step = parent.get(step);
        }
        System.out.println("Fewest-hop route: " + route + " (" + (route.size() - 1) + " hops)");
    }

    static void dfs(String curr, HashMap<String, ArrayList<String>> graph,
                    HashSet<String> visited, ArrayList<String> list) {
        visited.add(curr);
        list.add(curr);
        for (String next : graph.get(curr)) {
            if (!visited.contains(next)) {
                dfs(next, graph, visited, list);
            }
        }
    }

    public static void main(String[] args) {
        String[] hubs = {"DEL", "JAI", "AMD", "BOM", "PNQ", "HYD", "BLR", "MAA", "COK", "CCU"};
        HashMap<String, ArrayList<String>> graph = new HashMap<>();
        for (String h : hubs) graph.put(h, new ArrayList<>());

        addRoute(graph, "DEL", "JAI");
        addRoute(graph, "DEL", "CCU");
        addRoute(graph, "JAI", "AMD");
        addRoute(graph, "AMD", "BOM");
        addRoute(graph, "BOM", "PNQ");
        addRoute(graph, "PNQ", "HYD");
        addRoute(graph, "HYD", "BLR");
        addRoute(graph, "BLR", "MAA");
        addRoute(graph, "BLR", "COK");
        addRoute(graph, "CCU", "HYD");
        addRoute(graph, "HYD", "MAA");

        System.out.println("Adjacency List:");
        for (String h : hubs) {
            System.out.println("  " + h + " -> " + graph.get(h));
        }

        fewestHopsBFS(graph, "DEL", "COK");

        ArrayList<String> reachable = new ArrayList<>();
        dfs("DEL", graph, new HashSet<>(), reachable);
        System.out.println("Reachable from DEL (DFS): " + reachable);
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
