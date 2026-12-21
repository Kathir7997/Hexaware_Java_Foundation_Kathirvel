# Set 3 - Task 6: JIRA Board, DoR, and DoD Checklists

## Definition of Ready (DoR) — 6 Items
1. User story is written clearly in `As a / I want / so that` format and linked to an Epic.
2. Acceptance criteria in Given / When / Then cover both happy path and failure cases (e.g. slot already taken).
3. Story passes all six INVEST checks and is small enough to finish within one 2-week sprint.
4. Story points are estimated by the whole Scrum team during backlog refinement.
5. Required UI mockups, API contracts, and hospital business rules (e.g. cancellation cutoff window) are attached.
6. Any third-party dependencies (such as SMS notification keys) are ready and unblocked.

## Definition of Done (DoD) — 6 Items
1. Code is clean, peer-reviewed, and merged to main without build or lint failures.
2. Unit tests and integration tests pass, including concurrency tests for simultaneous slot booking.
3. All Given / When / Then acceptance criteria are verified by QA on Android/iOS test builds.
4. Slot loading time stays under 2 seconds under normal test traffic with zero critical/high bugs.
5. Database schema migrations or seed scripts run cleanly on staging.
6. Product Owner has seen the working feature in Sprint Review and marked it accepted.

## JIRA Board (`CarePlus - CP`)
Exported board CSV: [`jira-export.csv`](./jira-export.csv).
