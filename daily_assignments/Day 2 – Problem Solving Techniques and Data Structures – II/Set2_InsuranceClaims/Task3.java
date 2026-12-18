import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedList;
import java.util.Queue;

public class Task3 {

    static void findShortPath(HashMap<String, ArrayList<String>> stageMap, String beginStage, String goalStage) {
        if (!stageMap.containsKey(beginStage) || !stageMap.containsKey(goalStage)) {
            System.out.println("Empty graph or missing stage.");
            return;
        }
        HashMap<String, String> prevStage = new HashMap<>();
        Queue<String> bfsQueue = new LinkedList<>();
        bfsQueue.add(beginStage);
        prevStage.put(beginStage, null);

        while (!bfsQueue.isEmpty()) {
            String active = bfsQueue.poll();
            if (active.equals(goalStage)) break;
            for (String nextStage : stageMap.get(active)) {
                if (!prevStage.containsKey(nextStage)) {
                    prevStage.put(nextStage, active);
                    bfsQueue.add(nextStage);
                }
            }
        }

        if (!prevStage.containsKey(goalStage)) {
            System.out.println("No path found.");
            return;
        }

        ArrayList<String> route = new ArrayList<>();
        String ptr = goalStage;
        while (ptr != null) {
            route.add(0, ptr);
            ptr = prevStage.get(ptr);
        }
        System.out.println("Shortest path: " + route);
    }

    static boolean detectCycle(HashMap<String, ArrayList<String>> stageMap) {
        HashSet<String> doneSet = new HashSet<>();
        HashSet<String> stackSet = new HashSet<>();
        for (String stage : stageMap.keySet()) {
            if (!doneSet.contains(stage)) {
                if (dfsCheck(stage, stageMap, doneSet, stackSet)) {
                    return true;
                }
            }
        }
        return false;
    }

    static boolean dfsCheck(String curStage, HashMap<String, ArrayList<String>> stageMap,
                            HashSet<String> doneSet, HashSet<String> stackSet) {
        doneSet.add(curStage);
        stackSet.add(curStage);
        for (String nextStage : stageMap.get(curStage)) {
            if (stackSet.contains(nextStage)) return true;
            if (!doneSet.contains(nextStage) && dfsCheck(nextStage, stageMap, doneSet, stackSet)) return true;
        }
        stackSet.remove(curStage);
        return false;
    }

    public static void main(String[] args) {
        HashMap<String, ArrayList<String>> blankMap = new HashMap<>();
        findShortPath(blankMap, "registration", "settlement");

        String[] stageNames = {"registration", "assessment", "surveyor", "approval", "settlement"};
        HashMap<String, ArrayList<String>> stageMap = new HashMap<>();
        for (String name : stageNames) stageMap.put(name, new ArrayList<>());

        stageMap.get("registration").add("assessment");
        stageMap.get("registration").add("surveyor");
        stageMap.get("assessment").add("surveyor");
        stageMap.get("surveyor").add("approval");
        stageMap.get("surveyor").add("settlement");
        stageMap.get("approval").add("settlement");

        findShortPath(stageMap, "registration", "settlement");
        System.out.println("Loop in workflow: " + detectCycle(stageMap));

        stageMap.get("approval").add("assessment");
        System.out.println("Loop after adding cycle: " + detectCycle(stageMap));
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