# Set 2 - Task 6: JIRA Board, DoD, and One-Page Roles/Events/Artifacts Note

## JIRA Board (`ShieldSure - SS`)
States configured on the Scrum board: **To Do** -> **In Progress** -> **In Review** -> **Done**.
Board data is exported in [`jira-export.csv`](./jira-export.csv).

## Definition of Done (DoD)
1. Code compiles cleanly and passes peer code review with zero blockers.
2. All unit tests and Given / When / Then acceptance tests (including negative validation cases) pass.
3. Uploaded files validate MIME type and 5 MB limit without storing unverified scripts.
4. Deployed to QA staging environment with no critical or high bugs open.
5. Product Owner verifies and accepts the story in Sprint Review.

---

## One-Page Note: Scrum Roles, Events, and Artifacts Used

### Roles
- **Product Owner:** Prioritizes Claim Registration (`SS-1`, `SS-2`) first so customers can lodge claims early, clarifies compliance validation rules, and accepts completed stories.
- **Scrum Master:** Facilitates all ceremonies, keeps Sprint Planning focused on sprint capacity, and resolves dependencies with the core policy database team.
- **Developers:** Cross-functional engineers and testers who build each vertical slice end to end (form, API, storage, and automated checks).

### Events (2-Week Sprint)
- **Sprint Planning:** Team pulls highest-priority Claim Registration and basic Upload stories (~16–18 points) into the Sprint Backlog.
- **Daily Scrum:** 15-minute daily sync where developers inspect progress toward the Sprint Goal and flag blockers (such as staging policy API downtime).
- **Sprint Review:** Demo working portal screens (policy verification, claim submission, validation errors) to claims managers and gather feedback.
- **Sprint Retrospective:** Team reviews what went well and picks one concrete improvement (e.g., agreeing on validation error formats before coding).

### Artifacts
- **Product Backlog:** Ordered list of epics and 14 vertically split stories (`48` points total).
- **Sprint Backlog:** Selected Sprint 1 stories plus task breakdowns committed to meet the Sprint Goal.
- **Increment:** Tested, potentially shippable slice of the Claims Portal meeting the Definition of Done.
