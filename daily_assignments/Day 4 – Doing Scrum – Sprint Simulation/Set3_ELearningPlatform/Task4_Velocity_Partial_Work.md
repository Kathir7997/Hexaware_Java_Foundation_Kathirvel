# Set 3 - Task 4: Sprint Velocity Calculation with Partially Done Work

## End-of-Sprint Story Status Table

| Story ID | Summary | Estimated Points | Status at Sprint End | Points Counted Toward Velocity |
| :--- | :--- | :---: | :--- | :---: |
| **EL-101** | Stream HD/SD course video lessons | 8 | Done (100% DoD met) | **8** |
| **EL-102** | Save and restore watch timestamp | 5 | Done (100% DoD met) | **5** |
| **EL-103** | Submit module MCQ quiz and score | 5 | **80% Done** (UI + API coded, QA/bugfixes pending) | **0** |
| **EL-104** | Display overall course completion bar | 5 | Done (100% DoD met) | **5** |
| **EL-105** | Mark text/PDF lesson as Completed | 2 | Done (100% DoD met) | **2** |
| **EL-201A** | Basic PDF certificate download *(swapped in for EL-106)* | 5 | Done (100% DoD met) | **5** |

## Velocity Calculation
$$\text{Sprint Velocity} = 8 + 5 + 0 + 5 + 2 + 5 = \mathbf{25 \text{ story points}}$$

## Why Partially Done Work (`80%` of `EL-103`) Counts as `0`
- In Scrum, velocity only measures **completed, potentially shippable value** that meets the full **Definition of Done (DoD)** (`Done` vs `Not Done`).
- Counting `80%` (`4` points) would inflate velocity to `29` and mislead future sprint planning, because an untested feature cannot be shipped to learners.
- **What happens to `EL-103` next:** It returns to the Product Backlog; the team re-estimates only the **remaining work** (say `1` or `2` points for QA verification and fixes) during Sprint Planning for the next sprint, and the `5` full points are only credited if the team prefers tracking remaining vs original estimate consistently — never double-counted.
