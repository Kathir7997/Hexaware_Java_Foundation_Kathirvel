# Set 1 - Task 1: Average Velocity, Sprint Backlog Selection, and Sprint Goal

## 1. Average Velocity Calculation
Previous three sprint velocities for our 5-developer fintech team:
- Sprint 1: `21` points
- Sprint 2: `24` points
- Sprint 3: `23` points

$$\text{Average Velocity} = \frac{21 + 24 + 23}{3} = \frac{68}{3} = 22.67 \text{ story points}$$

The team decides to commit conservatively to **`22` story points** (within the `22.67` average) for this 10-day sprint.

## 2. Supplied Product Backlog and Sprint Selection

| ID | User Story | Priority | Points | Selected for Sprint 4? |
| :--- | :--- | :---: | :---: | :--- |
| **DW-101** | As a wallet user, I want to add money using UPI, so that my wallet balance updates instantly. | Must Have | 5 | **Yes** |
| **DW-102** | As a wallet user, I want to send money to another mobile number, so that I can pay friends quickly. | Must Have | 5 | **Yes** |
| **DW-103** | As a wallet user, I want to view my last 20 transactions with timestamps, so that I can verify my spending. | Must Have | 3 | **Yes** |
| **DW-104** | As a wallet user, I want to lock/unlock my wallet with a 4-digit PIN before any transfer, so that my money stays safe. | Must Have | 5 | **Yes** |
| **DW-105** | As a wallet user, I want to receive a push alert after every successful transfer, so that I get instant confirmation. | Should Have | 2 | **Yes** |
| **DW-106** | As a wallet user, I want to export my monthly wallet statement as CSV, so that I can track expenses. | Could Have | 2 | **Yes** |
| **DW-107** | As a wallet user, I want a dark mode theme on the wallet settings screen, so that it is easier on my eyes at night. | Could Have | 3 | No (Backlog) |
| **DW-108** | As a wallet user, I want a refer-a-friend promo banner, so that I can earn referral credits. | Could Have | 3 | No (Backlog) |

**Total Selected:** `5 + 5 + 3 + 5 + 2 + 2 = 22` Story Points.

## 3. Measurable Sprint Goal
> "By the end of Sprint 4, registered users can securely add money via UPI, send PIN-verified wallet-to-wallet transfers, and view real-time transaction history with push alerts, achieving 100% pass rate across staging API and UI regression tests."
