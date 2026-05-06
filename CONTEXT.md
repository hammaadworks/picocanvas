# Domain Language

- **Customer**: A person interacting with the studio. Currently identified by `customer_email`. They can be a **Lead** (pre-payment) or a **Paying Customer** (post-payment).
- **Product**: A standard item from the catalog (e.g., FIFA 26, IPL collections).
- **CustomRequest**: A unique art intent submitted by a Lead via the AI Prompt Lab. Fixed price (default ₹400).
- **Payment**: A financial transaction intent created via a **Payment Provider** (Razorpay, Cashfree, or PhonePe).
- **Order**: A post-sale fulfillment entity. Created automatically once a Payment is successful.
- **Tracking**: The fulfillment state (PENDING, PAID, SHIPPED). SHIPPED status includes a **Blue Dart AWB**.

# System Flows

### 1. Lead to Paying Customer (Custom)
1. User submits `CustomRequest` (Lead).
2. Admin reviews feasibility and approves.
3. System triggers WhatsApp notification with payment link.
4. User pays.
5. Webhook catches success -> `CustomRequest` status = `PAID`, `Order` created.
6. Admin ships -> `Order` status = `SHIPPED`, AWB added.

### 2. Standard Checkout
1. User adds `Product` to cart.
2. User pays.
3. Webhook catches success -> `Order` created.
4. Admin ships -> `Order` status = `SHIPPED`, AWB added.
