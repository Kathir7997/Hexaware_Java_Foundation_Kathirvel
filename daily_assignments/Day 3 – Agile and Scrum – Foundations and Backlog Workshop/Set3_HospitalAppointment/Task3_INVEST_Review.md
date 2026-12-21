# Set 3 - Task 3: INVEST Review and Story Rewrites

## INVEST Review

| Story | I | N | V | E | S | T | Review Note |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| CP-1 | Y | Y | Y | Y | Y | Y | Pass |
| CP-2 | Y | Y | Y | Y | Y | Y | Pass |
| CP-3 | Y | Y | Y | Y | Y | Y | Pass |
| CP-4 | N | Y | Y | Y | Y | Y | **Fail (Independent):** Assumes CP-5 cancellation release and CP-1 slot lookup are bundled together. |
| CP-5 | Y | Y | Y | Y | Y | Y | Pass |
| CP-6 | N | N | Y | N | N | N | **Fail (Independent, Testable, Small):** "Very fast and easy to use" across two screens is vague and untestable. |
| CP-7 | Y | Y | Y | Y | N | Y | **Fail (Small):** Two separate reminder schedules (24h and 2h) can be simplified or focused. |
| CP-8 | Y | Y | Y | Y | Y | Y | Pass |
| CP-9 | Y | Y | Y | Y | Y | Y | Pass |
| CP-10 | Y | Y | Y | Y | Y | Y | Pass |
| CP-11 | Y | Y | Y | Y | Y | Y | Pass |
| CP-12 | Y | Y | Y | Y | Y | Y | Pass |

## Rewritten Stories (Non-Independent / Non-Testable Fixed)

### Rewrite 1: CP-4 (Made independent of separate reschedule workflow dependencies)
- **Before:** As a patient, I want to reschedule an upcoming appointment to another open slot, so that I do not lose my consultation if my plans change.
- **After:** As a patient, I want to move my existing confirmed appointment ID to a chosen free slot for the same doctor in one atomic step, so that my old slot is freed only after the new slot is locked.

### Rewrite 2: CP-6 (Replaced vague phrasing with testable performance/usability criteria)
- **Before:** As a patient, I want the booking and cancellation screens to be very fast and easy to use, so that I have a nice app experience.
- **After:** As a patient, I want the available slots list for a selected doctor and date to load within 2 seconds with clear Tap-to-Book buttons, so that I can complete a booking in under 3 taps.
