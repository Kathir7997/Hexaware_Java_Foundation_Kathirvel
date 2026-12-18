import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Queue;

public class Task3 {

    static void planDeploy(String[] svcList, String[][] depEdges) {
        HashMap<String, ArrayList<String>> svcGraph = new HashMap<>();
        HashMap<String, Integer> depCount = new HashMap<>();

        for (String svc : svcList) {
            svcGraph.put(svc, new ArrayList<>());
            depCount.put(svc, 0);
        }
        for (String[] pair : depEdges) {
            svcGraph.get(pair[0]).add(pair[1]);
            depCount.put(pair[1], depCount.get(pair[1]) + 1);
        }

        Queue<String> readyQueue = new LinkedList<>();
        for (String svc : svcList) {
            if (depCount.get(svc) == 0) {
                readyQueue.add(svc);
            }
        }

        ArrayList<String> deploySeq = new ArrayList<>();
        while (!readyQueue.isEmpty()) {
            String active = readyQueue.poll();
            deploySeq.add(active);
            for (String child : svcGraph.get(active)) {
                depCount.put(child, depCount.get(child) - 1);
                if (depCount.get(child) == 0) {
                    readyQueue.add(child);
                }
            }
        }

        if (deploySeq.size() == svcList.length) {
            System.out.println("Deployment order: " + deploySeq);
        } else {
            System.out.println("Circular dependency found!");
        }
    }

    public static void main(String[] args) {
        String[] svcList = {"auth", "cart", "pricing", "inventory", "payment", "notification"};
        String[][] goodDeps = {
            {"auth", "cart"}, {"cart", "pricing"}, {"pricing", "inventory"},
            {"inventory", "payment"}, {"payment", "notification"}
        };
        String[][] loopDeps = {
            {"auth", "cart"}, {"cart", "pricing"}, {"pricing", "inventory"},
            {"inventory", "cart"}
        };

        planDeploy(svcList, goodDeps);
        planDeploy(svcList, loopDeps);
    }
}

/*
output
Deployment order: [auth, cart, pricing, inventory, payment, notification]
Circular dependency found!

we need to deploy services only after their dependencies finish so i used a directed graph
using bfs with indegree counts gives a valid deployment order in linear time
if any service cannot reach zero indegree then there is a circular dependency blocking deployment
*/