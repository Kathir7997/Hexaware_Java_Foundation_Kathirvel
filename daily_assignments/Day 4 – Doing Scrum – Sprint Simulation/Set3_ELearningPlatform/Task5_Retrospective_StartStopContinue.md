# Set 3 - Task 5: Start-Stop-Continue Retrospective and SMART Action Items

## Start – Stop – Continue Board

### Start
- Publishing OpenAPI / Swagger API contracts at least 1 day before UI integration starts.
- Running a mid-sprint Day 5 QA check so stories do not reach Day 10 at 80% done (`EL-103`).

### Stop
- Starting frontend-backend wiring without an agreed JSON schema (`IMP-EL-02`).
- Accepting late scope requests without immediately checking Sprint Goal impact first.

### Continue
- Using the zero-sum swap rule (`EL-106` out for `EL-201A` in) to protect sprint capacity.
- Pairing devs and QA right after stand-up to unblock issues within hours.

---

## Three SMART Action Items

1. **Freeze API contracts before implementation**
   - *Specific:* Backend and frontend devs write and merge the OpenAPI JSON contract for every API-dependent story before any UI integration task starts.
   - *Measurable:* 100% of API stories in the next sprint have a merged Swagger spec before Day 2 ends.
   - *Achievable:* Takes 20–30 minutes per story during Sprint Planning / Day 1.
   - *Relevant:* Directly eliminates missing-contract blockers like `IMP-EL-02`.
   - *Time-bound:* Effective starting **Sprint +1, Day 1**, verified by **Deepak (Backend Lead)**.

2. **Cut unfinished-at-80% spillover with a Day 7 QA freeze**
   - *Specific:* Feature code for all sprint stories must reach `In Review` / QA staging by Day 7 end so Days 8–10 are dedicated to testing and fixes.
   - *Measurable:* Reduce partially completed ("carry-over") stories from `1` (`EL-103`) to `0` in Sprint +1.
   - *Achievable:* Small 2–5 point stories can be sliced to complete coding within 7 days.
   - *Relevant:* Directly prevents unfinished 80% stories like `EL-103`.
   - *Time-bound:* Tracked at **Day 7 Daily Scrum in Sprint +1**, owned by **Ananya (Scrum Master)**.

3. **Standardize mock JSON server setup for parallel UI work**
   - *Specific:* Maintain one shared mock JSON server config in the repo fed directly from OpenAPI specs.
   - *Measurable:* Frontend devs can run local mock endpoints for any new story in under 5 minutes.
   - *Achievable:* Uses lightweight `json-server` or Prism CLI already available in Node dev tools.
   - *Relevant:* Keeps UI development independent even when backend APIs take longer.
   - *Time-bound:* Ready before **Sprint +1 Day 3**, owned by **Varun (Frontend Dev)**.
