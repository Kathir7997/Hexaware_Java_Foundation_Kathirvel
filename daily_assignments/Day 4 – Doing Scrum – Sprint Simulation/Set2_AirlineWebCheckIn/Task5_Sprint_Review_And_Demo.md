# Set 2 - Task 5: Sprint Review Agenda and Demonstration Script

## Sprint Review Agenda (60 Minutes — End of 2-Week Sprint)
- **Attendees:** Product Owner, Scrum Master, 6 Team Members, Airline Ground Ops Manager, Customer Experience Lead.
1. **00–05 min:** Welcome & Sprint Goal recap (PO & Scrum Master).
2. **05–15 min:** Sprint summary — `24` of `32` points Done (`AWC-101, 102, 103, 105, 106, 107`); transparent status on `AWC-104` (`IMP-AWC-04` payment sandbox outage + mock-verified status).
3. **15–40 min:** Live working software demonstration against acceptance criteria (Developers & QA).
4. **40–50 min:** Stakeholder feedback on boarding pass layout, error messages, and seat map UX.
5. **50–60 min:** Product Backlog adjustments for next sprint (move `AWC-104` live payment verification + refined `AWC-201..205` priorities).

## Demonstration Script (Mapped to Acceptance Criteria)

| Step | Story & AC Checked | Presenter | Demo Action & Expected Result |
| :---: | :--- | :--- | :--- |
| **1** | **AWC-101** (PNR Lookup) | Dev 1 | Enter invalid PNR `XYZ000` -> error shown; enter valid PNR `SKY482` + last name `Menon` -> booking itinerary & flight `SK-204` load. |
| **2** | **AWC-102** (Passport Entry) | Dev 2 | Submit expired passport date -> inline validation blocks; enter valid passport expiry > 6 months -> saves and moves to seat map. |
| **3** | **AWC-103 & AWC-107** (Seat Map & Baggage) | Dev 3 | Open seat map showing free (`14B`) vs paid (`3A`) seats and verify `15 kg cabin + check-in` allowance displayed for Economy Flex. |
| **4** | **AWC-104** (Seat Upgrade — Mock Note) | Dev 4 / QA | Select paid seat `3A` (Rs.650); show working mock payment success & timeout retry screens while noting live sandbox (`IMP-AWC-04`) verification carries to Sprint +1. |
| **5** | **AWC-105 & AWC-106** (Boarding Pass & Alerts) | QA | Complete check-in -> QR code PDF downloads cleanly and test inbox/SMS log shows confirmation message for `SKY482`. |
