# Set 3 - Task 2: Day 6 Scope Change Impact Analysis

## Incoming Request (Day 6 of 10-Day Sprint)
The Product Owner asks to add **`EL-201: Certificate Download`** (PDF certificate generation with learner name, course title, completion date, and verification QR code — estimated at **`8` story points**) for an upcoming launch.

## Impact Analysis (4 Working Days Remaining)
1. **Can an 8-point feature safely fit in 4 days?**
   - **Full `8`-point version (QR signing + custom template + email):** **No.** Adding 8 points on Day 6 risks half-finished code, skipped QA, and breaking the core Sprint Goal.
   - **Minimal `5`-point slice (`EL-201A`: basic PDF certificate download using existing `EL-104` completion flag):** **Possible only if an equal `5`-point unstarted story is swapped out.**
2. **What Can Be Swapped Out:**
   - **`EL-106` (Video playback speed persistence — `5` points):** Has **not been started yet** and is a "Could Have" convenience item outside the core Sprint Goal. Swapping `EL-106` back to the Product Backlog frees `5` points.
3. **What Must Wait for Next Sprint (Sprint +1):**
   - **`EL-107` / `EL-108`** remain in the backlog, and the **advanced QR verification / custom branding (`3` pts)** part of Certificate Download (`EL-201B`) must wait for Sprint +1 so the team does not overcommit.
   - **If `EL-201` cannot be split below 8 points:** Then the entire `certificate download` request waits at the top of Sprint +1, because `EL-101..104` (which deliver the Sprint Goal) must never be disrupted mid-flight.

## How the Sprint Goal Is Protected
- **Zero-sum rule:** Never add points without removing an equal or larger amount of unstarted, non-goal work (`EL-106`).
- **Protect in-progress work:** Stories already in progress (`EL-101`, `EL-102`, `EL-103`, `EL-104`) keep full developer and QA focus so the team delivers 100% Done software rather than partially tested features.
- **Keep scope transparent:** PO confirms the trade-off publicly on the Sprint Board so stakeholders see why `EL-106` moved to Sprint +1.
