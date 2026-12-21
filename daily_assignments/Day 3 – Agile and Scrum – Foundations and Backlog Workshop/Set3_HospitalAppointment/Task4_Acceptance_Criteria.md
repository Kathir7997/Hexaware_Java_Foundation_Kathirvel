# Set 3 - Task 4: Acceptance Criteria (Booking and Cancellation)

## Story CP-2: Book an Available Doctor Slot
- **Scenario 1: Successful booking**
  - **Given** Dr. Arvind Rao has an open slot at "10:30 AM" on "2026-12-22"
  - **When** patient "Karthik S." selects "10:30 AM" and taps "Confirm Booking"
  - **Then** the slot is marked "Booked", booking ID "APT-7012" is created, and the confirmation screen displays the token and clinic room

- **Scenario 2: Negative scenario — Slot already taken**
  - **Given** patient "Karthik S." is viewing the "10:30 AM" slot for Dr. Arvind Rao, which another patient books 2 seconds earlier
  - **When** Karthik taps "Confirm Booking" for "10:30 AM"
  - **Then** the system rejects the duplicate booking, displays "This slot was just booked — please choose another time", and refreshes the open slots list

## Story CP-5: Cancel a Booked Appointment
- **Scenario 3: Cancel upcoming visit**
  - **Given** Karthik has a confirmed appointment "APT-7012" for "2026-12-22 10:30 AM"
  - **When** he opens "Upcoming Visits", taps "Cancel Appointment", and confirms
  - **Then** appointment "APT-7012" changes to "Cancelled" and the "10:30 AM" slot immediately becomes available for other patients
