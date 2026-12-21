# Set 2 - Task 5: Planning Poker Estimation and Backlog Total

## Planning Poker Outlier Discussion (Story SS-4 / SS-13A: Document Upload)
- **Round 1 Votes:** Dev 1 = `3`, Dev 2 = `8`, QA = `5`, Dev 3 = `5`.
- **Discussion:**
  - *Dev 2 (voted 8):* Worried about virus scanning, MIME-type checks, and 5 MB file limit handling on slow mobile connections.
  - *Dev 1 (voted 3):* Explained that the company already has a reusable S3 upload helper and virus-scan hook from the customer onboarding app.
- **Round 2 Re-vote:** Team agreed on **`5`** story points because reuse reduces integration effort, while file-size/type validation and error states still need thorough QA.

## Estimated Product Backlog

| ID | Epic | Summary | Story Points |
| :--- | :--- | :--- | :---: |
| SS-1 | Claim Registration | Verify active policy and DOB | 2 |
| SS-2 | Claim Registration | Enter incident details and submit claim | 5 |
| SS-3 | Claim Registration | Save incomplete claim as draft | 3 |
| SS-13A | Document Upload | Upload single PDF/JPG file up to 5 MB | 5 |
| SS-13B | Document Upload | View file list and delete wrong upload | 2 |
| SS-13C | Document Upload | Claims officer downloads uploaded proof | 3 |
| SS-5 | Document Upload | Show upload progress bar and retry on drop | 3 |
| SS-7 | Claim Tracking | View live claim stage timeline | 3 |
| SS-8 | Claim Tracking | View officer comments and missing-doc requests | 3 |
| SS-9 | Claim Tracking | Officer filters claims by status and date | 3 |
| SS-10A | Settlement Notifications | Send email on claim approval or rejection | 3 |
| SS-10B | Settlement Notifications | Send SMS alert on claim decision | 5 |
| SS-11 | Settlement Notifications | Downloadable settlement breakdown PDF | 5 |
| SS-12 | Settlement Notifications | Bank payout transfer confirmation alert | 3 |

**Total Backlog Size:** `48` Story Points across 14 stories.
