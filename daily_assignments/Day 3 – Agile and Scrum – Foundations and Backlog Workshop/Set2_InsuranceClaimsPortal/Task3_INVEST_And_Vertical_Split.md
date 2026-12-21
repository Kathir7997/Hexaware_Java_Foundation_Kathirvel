# Set 2 - Task 3: INVEST Review and Vertical Splitting

## INVEST Check Summary
- **SS-1 to SS-12:** Pass Independence, Negotiability, Value, Estimability, Small size, and Testability (note: **SS-10** is slightly larger because it combines email + SMS, while **SS-13** fails Small, Estimable, and Testable).
- **SS-13** is written horizontally by technical layer ("entire document management backend, database tables, and UI in one go"), which delivers no usable slice until everything finishes and is too large for one sprint.

## Vertical Splitting (Not by Technical Layer)

Instead of splitting SS-13 into "Database Story + Backend API Story + Frontend UI Story" (horizontal layers that give zero user value alone), we split it **vertically** into end-to-end slices where each slice includes UI + API + DB + tests:

1. **SS-13A (Upload Single Document Slice):** As a policyholder, I want to upload one PDF/JPG file up to 5 MB and attach it to my claim, so that I can submit basic proof right away.
2. **SS-13B (Document List & Delete Slice):** As a policyholder, I want to view attached file names and delete a wrong file before final review, so that my claim folder stays accurate.
3. **SS-13C (Officer Document Preview/Download Slice):** As a claims officer, I want to open or download attached files from the claim view, so that I can verify submitted proof.

*(Note: For **SS-10**, we also split vertically into **SS-10A** email settlement notification and **SS-10B** SMS settlement notification if SMS gateway integration takes longer.)*
