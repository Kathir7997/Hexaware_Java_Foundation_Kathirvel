import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedList;
import java.util.Queue;

public class Task3 {

    static void shortestPathBFS(HashMap<String, ArrayList<String>> graph, String start, String end) {
        if (!graph.containsKey(start) || !graph.containsKey(end)) {
            System.out.println("Empty graph or missing stage.");
            return;
        }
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

        if (!parent.containsKey(end)) {
            System.out.println("No path found.");
            return;
        }

        ArrayList<String> path = new ArrayList<>();
        String step = end;
        while (step != null) {
            path.add(0, step);
            step = parent.get(step);
        }
        System.out.println("Shortest path: " + path);
    }

    static boolean hasLoop(HashMap<String, ArrayList<String>> graph) {
        HashSet<String> visited = new HashSet<>();
        HashSet<String> onPath = new HashSet<>();
        for (String node : graph.keySet()) {
            if (!visited.contains(node)) {
                if (dfs(node, graph, visited, onPath)) {
                    return true;
                }
            }
        }
        return false;
    }

    static boolean dfs(String curr, HashMap<String, ArrayList<String>> graph,
                       HashSet<String> visited, HashSet<String> onPath) {
        visited.add(curr);
        onPath.add(curr);
        for (String next : graph.get(curr)) {
            if (onPath.contains(next)) return true;
            if (!visited.contains(next) && dfs(next, graph, visited, onPath)) return true;
        }
        onPath.remove(curr);
        return false;
    }

    public static void main(String[] args) {
        HashMap<String, ArrayList<String>> empty = new HashMap<>();
        shortestPathBFS(empty, "registration", "settlement");

        String[] stages = {"registration", "assessment", "surveyor", "approval", "settlement"};
        HashMap<String, ArrayList<String>> graph = new HashMap<>();
        for (String s : stages) graph.put(s, new ArrayList<>());

        graph.get("registration").add("assessment");
        graph.get("registration").add("surveyor");
        graph.get("assessment").add("surveyor");
        graph.get("surveyor").add("approval");
        graph.get("surveyor").add("settlement");
        graph.get("approval").add("settlement");

        shortestPathBFS(graph, "registration", "settlement");
        System.out.println("Loop in workflow: " + hasLoop(graph));

        graph.get("approval").add("assessment");
        System.out.println("Loop after adding cycle: " + hasLoop(graph));
    }
}

/*
output
Empty graph or missing stage.
Shortest path: [registration, surveyor, settlement]
Loop in workflow: false
Loop after adding cycle: true

we need the fewest stages from registration to settlement so i modeled the workflow as a directed graph
breadth first search finds the shortest path in unweighted graphs and depth first search checks for loops
i also tested an empty graph and added a backward edge to verify loop detection works
*/
