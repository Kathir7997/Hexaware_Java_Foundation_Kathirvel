# Set 1 - Task 3: INVEST Review and Story Rewrites

## INVEST Checklist Review

| Story ID | I | N | V | E | S | T | Result & Notes |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| FB-1 | Y | Y | Y | Y | Y | Y | Pass |
| FB-2 | Y | Y | Y | Y | N | Y | **Fail (Small):** Combines keyword search, stock filtering, and nearest-store lookup in one story. |
| FB-3 | Y | Y | Y | Y | Y | Y | Pass |
| FB-4 | Y | Y | Y | Y | Y | Y | Pass |
| FB-5 | Y | Y | Y | Y | Y | Y | Pass |
| FB-6 | Y | Y | Y | Y | Y | Y | Pass |
| FB-7 | Y | Y | Y | N | N | N | **Fail (Estimable, Small, Testable):** Bundles multiple payment methods plus confirmation screen; vague success/failure scope. |
| FB-8 | Y | Y | Y | Y | Y | Y | Pass |
| FB-9 | Y | Y | Y | Y | Y | Y | Pass |
| FB-10 | Y | Y | Y | Y | Y | Y | Pass |
| FB-11 | Y | Y | Y | Y | Y | Y | Pass |
| FB-12 | Y | Y | Y | Y | Y | Y | Pass |

## Rewritten Stories

### Rewrite 1: FB-2 (Split into smaller independent stories)
- **Before:** As a shopper, I want to search items by product name and filter out-of-stock goods, so that I only pick groceries available at my nearest store.
- **After (FB-2A):** As a shopper, I want to search products by keyword in the selected store, so that I can jump straight to a specific item.
- **After (FB-2B):** As a shopper, I want to toggle an "In Stock Only" filter on search results, so that unavailable items stay hidden.

### Rewrite 2: FB-7 (Scoped clearly so it is small and testable)
- **Before:** As a shopper, I want to pay using UPI or debit card and receive an order confirmation screen, so that I know my payment went through.
- **After (FB-7A):** As a shopper, I want to complete checkout using UPI and see a confirmation screen with my order number, so that I have proof of my paid order.
- **After (FB-7B):** As a shopper, I want to see a clear payment-failed message and retry option if UPI times out, so that I am not double-charged or stuck.
