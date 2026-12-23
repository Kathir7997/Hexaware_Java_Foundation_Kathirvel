# Set 3 - Task 6: How Automation Supports the Definition of Done

Automation makes the **Definition of Done (DoD)** fast, repeatable, and objective instead of relying on manual memory at the end of a sprint:

1. **Automated Unit & Integration Tests:** Every pull request automatically runs unit tests (quiz scoring, completion percentage math, certificate PDF rendering) and API checks. A failing test blocks merging, guaranteeing no broken logic enters `main`.
2. **Automated Linting & Formatting:** Linters (ESLint / Checkstyle) enforce consistent code style, catch unused variables or null risks early, and keep code readable for distributed team members without wasting human review time on formatting.
3. **CI/CD Pipeline Gates:** The pipeline compiles the app, runs security/dependency scans, enforces minimum test coverage, and deploys passing builds to staging automatically. As a result, any story in `Done` is genuinely tested, build-clean, and ready to demo or release.
