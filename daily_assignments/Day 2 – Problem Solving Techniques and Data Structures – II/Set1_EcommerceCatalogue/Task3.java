import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Queue;

public class Task3 {

    static void checkDeployment(String[] services, String[][] edges) {
        HashMap<String, ArrayList<String>> graph = new HashMap<>();
        HashMap<String, Integer> indegree = new HashMap<>();

        for (String s : services) {
            graph.put(s, new ArrayList<>());
            indegree.put(s, 0);
        }
        for (String[] e : edges) {
            graph.get(e[0]).add(e[1]);
            indegree.put(e[1], indegree.get(e[1]) + 1);
        }

        Queue<String> q = new LinkedList<>();
        for (String s : services) {
            if (indegree.get(s) == 0) {
                q.add(s);
            }
        }

        ArrayList<String> order = new ArrayList<>();
        while (!q.isEmpty()) {
            String curr = q.poll();
            order.add(curr);
            for (String next : graph.get(curr)) {
                indegree.put(next, indegree.get(next) - 1);
                if (indegree.get(next) == 0) {
                    q.add(next);
                }
            }
        }

        if (order.size() == services.length) {
            System.out.println("Deployment order: " + order);
        } else {
            System.out.println("Circular dependency found!");
        }
    }

    public static void main(String[] args) {
        String[] services = {"auth", "cart", "pricing", "inventory", "payment", "notification"};
        String[][] valid = {
            {"auth", "cart"}, {"cart", "pricing"}, {"pricing", "inventory"},
            {"inventory", "payment"}, {"payment", "notification"}
        };
        String[][] cycle = {
            {"auth", "cart"}, {"cart", "pricing"}, {"pricing", "inventory"},
            {"inventory", "cart"}
        };

        checkDeployment(services, valid);
        checkDeployment(services, cycle);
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
