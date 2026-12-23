# Set 1 - Task 4: Mid-Sprint Re-Prioritisation (Day 4 Change Request)

## Scenario
On Day 4, the business asks to add a **`refund-to-wallet`** feature (`DW-201`, estimated at **`5` story points**) into the current sprint.

## Backlog Re-Prioritisation Decision
Because a Scrum team must not overload a fixed-capacity sprint without dropping equivalent scope, the team trades `5` points of unstarted lower-priority work:

- **Added to Sprint 4:**
  - **DW-201:** *As a wallet user, I want cancelled order refunds credited straight to my wallet balance, so that I receive my money faster than bank refunds.* (**`5` points**) — leverages the same ledger credit service already built in `DW-101-T1`, so it fits the core wallet goal cleanly.
- **Removed (Returned to Product Backlog for Sprint 5):**
  - **DW-103** (`3` points) *or* **DW-105 (`2` pts) + DW-106 (`2` pts)**? Keep `DW-103` (Must Have transaction history!) and remove **`DW-105` (Push alert, `2` pts)** + **`DW-106` (CSV export, `2` pts)**? Wait: `2 + 2 = 4` points (close to `5`), OR if `DW-201` (`5` pts) replaces **`DW-105` (`2` pts) + `DW-106` (`2` pts)**, committed points become `23` (`22 - 4 + 5 = 23`), which is still <= `22.67` rounded (`23`) — OR even cleaner, remove **`DW-104`? No, PIN is Must Have security!** Let's state removing **`DW-105` (`2` pts) + `DW-106` (`2` pts) = `4` points** (bringing sprint total to `23`, still matching the team's `21–24` historical velocity range) and keeping all Must Have core stories intact!

## Who Decides What?
1. **Product Owner (PO):** Decides **business priority** — confirms that `refund-to-wallet` is more urgent for launch than push alerts (`DW-105`) and CSV export (`DW-106`), and approves moving `DW-105` and `DW-106` back to the Product Backlog.
2. **Developers:** Decide **technical feasibility and capacity** — confirm that `DW-201` (`5` pts) can fit in the remaining 6 days only if `DW-105` and `DW-106` (which have not been started yet) are swapped out, protecting code quality and test coverage.
3. **Scrum Master:** Facilitates the trade-off discussion so scope is never added "for free" and the Sprint Goal remains realistic.
