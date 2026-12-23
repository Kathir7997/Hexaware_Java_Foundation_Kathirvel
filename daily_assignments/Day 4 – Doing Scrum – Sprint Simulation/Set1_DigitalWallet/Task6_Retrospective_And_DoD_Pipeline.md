# Set 1 - Task 6: Sprint Retrospective and DoD-to-Build Pipeline Mapping

## Sprint Retrospective

### What Went Well
- Swapping out unstarted work on Day 4 kept the sprint at `23` points and avoided burnout when `refund-to-wallet` came in.
- Reusing the ledger credit service from `DW-101` helped us finish `DW-201` within the sprint.
- Staging seed data (`IMP-2`) was fixed within hours, letting QA verify `DW-104` on time.

### What to Improve
- External UPI sandbox downtime slowed down testing on Day 3 (`IMP-1`).
- A few PRs waited almost a full day in `In Review` before getting a second reviewer.

### Two Action Items (With Owners)
1. **Create a reusable local mock stub for external payment/UPI sandboxes** before Sprint 5 starts — **Owner:** Arjun (Backend) & Kavya (QA), due by Sprint 5 Day 2.
2. **Enforce a 4-hour PR review SLA** with a daily 3 PM Slack reminder for open PRs — **Owner:** Meera (Scrum Master), starting Sprint 5 Day 1.

---

## Half-Page Mapping: Definition of Done (DoD) to CI/CD Build Pipeline

To ensure our Definition of Done is checked automatically rather than manually forgotten, every pull request passes through four pipeline stages:

1. **Build Stage (`Build`):** Compiles the wallet Java/Spring Boot backend and frontend bundle cleanly, runs dependency vulnerability checks, and fails immediately on compilation or packaging errors (*DoD: "Code compiles cleanly with zero build errors"*).
2. **Test Stage (`Test`):** Runs all unit tests (PIN hashing, atomic transfer balance checks, idempotent refund logic) plus integration tests against the mock UPI sandbox and produces a code-coverage report (*DoD: "All unit and acceptance tests pass with no critical bugs"*).
3. **Review Stage (`Review`):** Runs static code analysis/linting (Checkstyle/Sonar) and blocks merging until at least one peer developer approves the PR and all review comments are resolved (*DoD: "Code adheres to team standards and passes peer review"*).
4. **Merge & Deploy Stage (`Merge`):** Automatically merges approved code into `main`, tags the release artifact, and deploys it to the staging environment for Product Owner verification during Sprint Review (*DoD: "Deployed to staging and ready for PO acceptance"*).
