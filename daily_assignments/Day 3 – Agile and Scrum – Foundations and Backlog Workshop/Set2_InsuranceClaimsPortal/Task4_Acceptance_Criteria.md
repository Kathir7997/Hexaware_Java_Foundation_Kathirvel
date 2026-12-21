# Set 2 - Task 4: Acceptance Criteria for Claim Registration

## Story SS-1: Verify Policy Number and Date of Birth
- **Scenario 1: Valid active policy**
  - **Given** policyholder "Riya Nair" holds active policy "POL-44510" with DOB "1992-04-18"
  - **When** she enters "POL-44510" and "1992-04-18" and clicks "Verify Policy"
  - **Then** the portal displays the Claim Registration form pre-filled with her policy type

## Story SS-2: Submit Claim Details
- **Scenario 2: Successful claim registration**
  - **Given** Riya's policy "POL-44510" is verified on the Claim Registration form
  - **When** she selects incident type "Motor Accident", incident date within the policy coverage period, enters estimated loss "Rs.18,500", and clicks "Submit Claim"
  - **Then** the system creates claim ID "CLM-2026-001", sets status to "Registered", and shows a confirmation page

- **Scenario 3: Validation failure (Negative Scenario — future date or negative loss)**
  - **Given** Riya is on the Claim Registration form for active policy "POL-44510"
  - **When** she enters an incident date in the future ("2027-01-15") or an estimated loss of "0" and clicks "Submit Claim"
  - **Then** the submission is blocked, inline validation errors appear next to the invalid fields, and no claim ID is generated

## Story SS-3: Save Claim Draft
- **Scenario 4: Save partial claim**
  - **Given** Riya has entered incident type and date on the Claim Registration form
  - **When** she clicks "Save as Draft"
  - **Then** the draft is stored under her policy and shown as "Draft" when she logs back in
