# Set 2 - Task 3: Impediment Log and Scrum Master Resolution Plan

## Impediment Log

| Field | Details |
| :--- | :--- |
| **Impediment ID** | `IMP-AWC-04` |
| **Description** | External payment-gateway sandbox environment (`pay-sandbox.skyair-partner.test`) is returning `Connection Refused / HTTP 503` mid-sprint, blocking live checkout testing for `AWC-104` (seat upgrade payment). |
| **Impact** | `8` story points (`AWC-104`) cannot be end-to-end verified against the real payment sandbox; risks missing part of the seat-upgrade portion of the Sprint Goal if unresolved within 48 hours. |
| **Owner** | **Karthik (Scrum Master)** — owns removal and escalation; **Nikhil (Backend Lead)** assists with technical diagnostic logs. |
| **Escalation Path** | 1. Raise P1 ticket with Payment Vendor Support + Slack `#vendor-payments-ops` (Hour 0–2).<br>2. Escalate to Airline Platform Engineering Manager & Vendor Account Lead if no ETA within 4 hours.<br>3. Escalate to Product Owner at 24 hours to decide whether to split/defer live payment confirmation to Sprint +1 while keeping mock-verified code ready. |
| **Expected Resolution** | Sandbox restored within **24–36 hours**; meanwhile, mock payment adapter keeps UI/unit testing unblocked. |

## How the Scrum Master Removes the Impediment
1. **Verify scope immediately:** Meets with Nikhil for 10 minutes right after stand-up to capture exact endpoint URLs, TLS/API key errors, and timestamps so vendor support has actionable proof.
2. **Drive vendor & internal escalation:** Logs the vendor ticket and follows up with the Airline Platform Lead rather than letting developers spend hours chasing support emails.
3. **Protect sprint flow with a workaround:** Coaches the team to place a clean `PaymentGatewayClient` interface + deterministic mock responder in staging so frontend seat-selection and error-handling flows for `AWC-104` continue without idling.
4. **Re-sequence non-blocked work:** Encourages QA and devs to finish `AWC-105` (QR boarding pass) and `AWC-106` (email/SMS) first so 24 of 32 points reach `Done` regardless of external downtime.
