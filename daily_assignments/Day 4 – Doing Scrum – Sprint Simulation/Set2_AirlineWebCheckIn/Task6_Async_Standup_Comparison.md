# Set 2 - Task 6: Written Asynchronous Stand-Up Across Two Time Zones

## Context
- **Bengaluru (IST, `UTC+5:30`):** Nikhil (Backend), Divya (QA), Priya (Frontend) — post before **11:00 AM IST**.
- **London (GMT, `UTC+0`):** Oliver (Backend), Hannah (Frontend), Sam (DevOps) — post before **9:30 AM GMT** (`3:00 PM IST`).
- **Scrum Master (`Karthik`, IST):** Reviews `#standup-check-in` at **3:15 PM IST** (overlap window) and starts quick 10-min huddles only for blockers.

## Sample Written Async Stand-Up (`#standup-check-in`)

- **Nikhil (`IST` - 10:15 AM IST):**
  - *Yesterday:* Completed `AWC-105` QR pass generator endpoint and unit tests.
  - *Today:* Wiring `PaymentGatewayClient` mock fallback so `AWC-104` UI flows can be tested locally.
  - *Impediment:* External payment sandbox still returning 503 (`IMP-AWC-04`).
- **Divya (`IST` - 10:30 AM IST):**
  - *Yesterday:* Verified `AWC-101` and `AWC-102` negative validation cases in staging.
  - *Today:* Testing `AWC-106` email/SMS boarding pass triggers and `AWC-107` baggage banner.
  - *Impediment:* None.
- **Oliver (`GMT` - 9:10 AM GMT / 2:40 PM IST):**
  - *Yesterday:* Fixed seat-lock race condition on `AWC-103` when two users click the same seat.
  - *Today:* Reviewing Nikhil's `PaymentGatewayClient` PR and updating Redis lock TTL test.
  - *Impediment:* Need confirmation from Priya on error code string for expired seat locks (`SEAT_LOCK_EXPIRED`).
- **Hannah (`GMT` - 9:20 AM GMT / 2:50 PM IST):**
  - *Yesterday:* Built mobile responsive layout for `AWC-105` boarding pass download screen.
  - *Today:* Connecting `AWC-104` retry screen to Nikhil's mock payment error response.
  - *Impediment:* None.

## Async Stand-Up vs Live Synchronous Stand-Up

| Factor | Written Async Stand-Up | Live Synchronous Stand-Up |
| :--- | :--- | :--- |
| **Time Zone Friendliness** | Nobody joins awkward early-morning or late-night calls across IST & GMT. | Requires a fixed overlap slot (often inconvenient for one side). |
| **Record & Clarity** | Creates a searchable written log of blockers and exact ticket IDs. | Easy to forget small details unless someone writes notes. |
| **Blocker Resolution Speed** | Back-and-forth replies can take a few hours if a teammate is offline. | Instant clarification within seconds during the 15-minute call. |
| **Team Bonding** | Less spontaneous conversation and body-language cues. | Stronger real-time connection and quick pair-programming sign-ups. |
