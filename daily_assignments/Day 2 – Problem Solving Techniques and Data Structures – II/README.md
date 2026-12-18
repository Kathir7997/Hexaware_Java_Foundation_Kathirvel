# Day 2 – Problem Solving Techniques and Data Structures – II

Simple Java solutions for all 3 lab sets (`Task1.java` to `Task5.java` in each folder).

## Folder Structure

* [`Set1_EcommerceCatalogue/`](./Set1_EcommerceCatalogue/) — E-Commerce Catalogue and Traffic Analysis (`Task1.java` – `Task5.java`, `console-output.txt`)
* [`Set2_InsuranceClaims/`](./Set2_InsuranceClaims/) — Insurance Claims Processing (`Task1.java` – `Task5.java`, `console-output.txt`)
* [`Set3_LogisticsNetwork/`](./Set3_LogisticsNetwork/) — Logistics Network and Delivery Windows (`Task1.java` – `Task5.java`, `console-output.txt`)

## How to Run Any Task

```
cd Set1_EcommerceCatalogue
javac Task1.java
java Task1
```

## Set 1 – Decision Table

| Problem | Data Structure / Pattern | Reason |
| :--- | :--- | :--- |
| 1. Category browsing | Binary Search Tree (BST) | Keeps categories ordered for `O(log n)` average search and sorted inorder traversal. |
| 2. SKU look-up (100k SKUs) | Chaining Hash Table & `HashMap` | Direct bucket indexing gives `O(1)` average lookup (`7 ms` for 100k lookups in `HashMap` vs `18 ms` in custom chaining). |
| 3. Microservice deployment | Directed Graph + BFS Topological Sort | Respects dependency order and detects cycles when total ordered nodes < number of services. |
| 4. Busiest 3-hour window | Fixed-size Sliding Window | Updates 180-minute sum in `O(1)` per step (`O(n)` total) instead of recomputing every window. |
| 5. Gift-card pairs | Two Pointers on sorted array | Moves `left` and `right` inward in `O(n)` time and `O(1)` space without nested loops. |

## Set 2 – Complexity Table

| Task | Solution | Time Complexity | Space Complexity | Notes |
| :--- | :--- | :--- | :--- | :--- |
| 1. Claim ID BST | BST insert, search, traversals | `O(log n)` avg, `O(n)` worst | `O(n)` | Inorder traversal gives sorted claim IDs; tested empty tree and duplicate ID. |
| 2. Duplicate / near-duplicate check | Normalized key + `HashMap` | `O(n)` average | `O(n)` | Strips spaces and normalizes case; collisions handled by bucket chaining. |
| 3. Approval stages & loops | BFS shortest path + DFS cycle check | `O(V + E)` | `O(V + E)` | Tested empty graph, valid workflow, and cyclic workflow. |
| 4. Claims > 100 streak | Sliding Window | `O(n)` | `O(1)` | Resets streak whenever daily claims <= 100; tested empty and all <= 100. |
| 5. Merge two sorted lists | Two Pointers merge | `O(n + m)` | `O(n + m)` | Merges two regional lists directly without extra sorting; tested empty list. |

## Set 3 – Adjacency List & Algorithm Choices

10-hub network adjacency list (`Task3.java`):
```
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
```

* **Task 1 (BST height):** Mixed order gave height `3`, while sorted input produced a skewed tree of height `8` (`n - 1`), turning `O(log n)` search into `O(n)`.
* **Task 2 (Duplicate scans):** `HashMap` gives `O(1)` parcel status lookup and `HashSet` catches repeated `trackingId_hub` scans in `O(1)` per scan.
* **Task 3 (Routing):** BFS finds the shortest unweighted path in hops (`DEL -> CCU -> HYD -> BLR -> COK`, 4 hops) and DFS visits all hubs reachable from `DEL`.
* **Task 4 (4-hour average):** Fixed sliding window of size 4 scans hourly counts in `O(n)` (`hour 9 to 12`, avg `481.25`).
* **Task 5 (Route palindrome):** Splits route into hub tokens ignoring separators and compares with two pointers ignoring case (`O(n)`).
