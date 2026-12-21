# Set 1 - Task 4: Acceptance Criteria (Given / When / Then)

## 1. FB-2A: Keyword Search
- **Scenario:** Shopper searches for a matching item
  - **Given** the shopper has selected Store #104 and is on the home screen
  - **When** they enter "milk" into the search bar and tap Search
  - **Then** all products matching "milk" in Store #104 are displayed within 2 seconds

## 2. FB-4: Cart Quantity Update
- **Scenario:** Shopper increases quantity in cart
  - **Given** the shopper has 1 pack of "Whole Wheat Bread (Rs.45)" in the cart
  - **When** they tap the `+` button to raise the quantity to 2
  - **Then** the cart item count shows 2 and the line subtotal updates to Rs.90

## 3. FB-5: Delivery Slot Selection
- **Scenario:** Shopper picks an available slot
  - **Given** the shopper is on the checkout page with items in the cart
  - **When** they select the "5:00 PM - 6:00 PM" slot that still has capacity
  - **Then** the slot is highlighted as selected and included in the order summary

## 4. FB-6: Promo Code Application (Negative Scenario)
- **Scenario:** Shopper enters an expired or invalid promo code
  - **Given** the shopper has a cart total of Rs.650 on the checkout screen
  - **When** they enter "OLD50" (expired) and click Apply
  - **Then** the system displays "Promo code is invalid or expired" and keeps the total at Rs.650

## 5. FB-11: Cancel Order Before Packing
- **Scenario:** Shopper cancels while order is still in Placed state
  - **Given** the shopper has order #FB-2091 in "Placed" status
  - **When** they tap "Cancel Order" and confirm the prompt
  - **Then** the order status changes to "Cancelled" and a refund request is triggered
