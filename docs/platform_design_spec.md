# Picocanvas Platform Design Specification

**Date:** 2026-04-30
**Topic:** Scalable E-Commerce Platform for Picocanvas (World Cup Launch)

## 1. System Architecture

To ensure high reliability, fast loading times, and scalability for handling high traffic during the World Cup marketing campaign, we are adopting a decoupled architecture:

*   **Frontend (Storefront & Dashboard):** Vite + React (TypeScript) + Tailwind CSS.
    *   **Storefront:** Public-facing, SEO-optimized landing page, product browsing, and checkout.
    *   **Dashboard:** Secure admin portal for inventory management, order fulfillment, and tracking.
    *   **Deployment:** Hosted statically on a CDN (e.g., Vercel, Cloudflare Pages, or AWS CloudFront) for edge caching and infinite scalability.
*   **Backend API:** FastAPI (Python) + Pydantic.
    *   Provides high-performance, asynchronous REST endpoints for product fetching, order creation, and admin actions.
    *   Validates all incoming data strictly using Pydantic.
    *   **Deployment:** Containerized (Docker) and hosted on scalable compute (e.g., AWS App Runner, DigitalOcean App Platform, or Render).
*   **Database:** PostgreSQL.
    *   Relational structure ideal for complex inventory schemas (many-to-many relationships).
    *   Interfaced via SQLAlchemy (async engine).

## 2. Core Integrations (The "Wheels")
Instead of reinventing the wheel, we are leveraging the best industry-standard platforms for the Indian D2C market:
*   **Payments:** **Razorpay** integrated via their seamless one-click UI (bypassing traditional redirects).
*   **Logistics & Fulfillment:** Manual fulfillment via **Blue Dart**. For the initial launch phase, orders will be fulfilled manually. Tracking numbers (AWB) will be generated through the Blue Dart portal and manually updated in the Picocanvas dashboard.
*   **Notifications/Recovery:** **WhatsApp Business API** (via Interakt/Wati) for automated abandoned cart recovery and order tracking (crucial for conversion in India).

## 3. Core Data Model

To support SKUs belonging to multiple collections, offers, and reviews, we will use the following schema:

*   **Product (SKU):**
    *   `id`, `title`, `description`, `price` (Integer, paise), `stock_quantity` (Integer), `image_url`, `is_active`
*   **Collection:**
    *   `id`, `name`, `slug` (e.g., "world-cup-2026"), `description`, `cover_image_url`
*   **Product_Collection_Link (Join Table):**
    *   `product_id`, `collection_id`
*   **Offer/Discount:**
    *   `id`, `code` (e.g., "WORLDCUP20"), `discount_percentage`, `discount_amount`, `valid_from`, `valid_until`, `is_active`
*   **Review (In-house):**
    *   `id`, `product_id`, `customer_name`, `rating` (1-5), `comment`, `is_approved`
*   **Custom_Request (Premium):**
    *   `id`, `customer_email`, `customer_phone`, `image_url`, `prompt_used`, `status` (PENDING, APPROVED, PAID, PAINTING, SHIPPED), `price` (Integer, fixed 40000 paise), `admin_notes`, `razorpay_order_id`
*   **Order:**
    *   `id`, `customer_name`, `customer_email`, `customer_phone`, `shipping_address`
    *   `total_amount`, `discount_id`, `status` (PENDING, PAID, FULFILLED, SHIPPED, CANCELLED)
    *   `razorpay_order_id`, `tracking_awb`
*   **Order_Line_Item:**
    *   `order_id`, `product_id`, `quantity`, `price_at_purchase`

## 4. High-Converting Features (World Cup Growth Boosters)

To hit the massive revenue goals, we are implementing aggressive, proven conversion boosters:

1.  **Frictionless Buying:** 
    *   Infinite Vertical Scrolling for a social-media-like feed.
    *   Slide-out cart drawer with Razorpay "One-Tap" biometric checkout (Apple Pay/Google Pay via Razorpay).
2.  **The AI Prompt Lab (Magic Prompt):**
    *   Instead of costly API integrations, we provide a "Prompt Lab." Users describe their vision, and we generate a **"Magic Prompt"** (vetted for Halaal compliance and canvas suitability). 
    *   One-click button opens their choice of AI (ChatGPT/Gemini). User generates image, then uploads it back to Picocanvas.
    *   **Fixed Pricing:** All custom requests are a fixed **₹400**. Total transparency.
    *   **Approval Flow:** Admin checks feasibility. If approved, user receives Razorpay link on a tracking page via email/WhatsApp to complete payment before painting starts.
3.  **Scarcity & Urgency (The Drop Model):**
    *   **Countdown Timers:** Prominent timers for when the World Cup exclusive collection "drops" or expires.
    *   **Live Stock Indicators:** "Only 3 left!" badges that update in real-time.
4.  **Social Proof:** 
    *   In-house star ratings.
    *   **Real-time Purchase Popups:** e.g., *"Rahul from Koramangala just bought the World Cup Edition."*
5.  **Bundling & Upsells:**
    *   One-click upsells in the cart drawer (e.g., "Add a premium easel and gift wrap for ₹299").
6.  **AEO (Answer Engine Optimization):**
    *   Injecting structured JSON-LD product data so AI agents (Gemini, ChatGPT) can recommend Picocanvas directly to users searching for "aesthetic desk art India."

## 5. Scalability & High-Availability Strategies

1.  **Frontend Caching:** The Vite build will be served via a global CDN. Static assets heavily cached.
2.  **Async Database Queries:** FastAPI using asynchronous SQLAlchemy.
3.  **Connection Pooling:** PgBouncer to prevent database connection exhaustion.
4.  **Robust Webhooks:** Razorpay webhooks handled asynchronously to ensure no dropped orders.
5.  **Rate Limiting:** Implemented on FastAPI to prevent bot scraping.

## 6. Fulfillment Workflow (Dashboard)

1.  **Inventory & Offers:** Manage stock, collections, and create discount codes.
2.  **Manual Shipping Pipeline:** Move orders from `PAID` to `SHIPPED` by manually entering the Blue Dart AWB number. This triggers a status update and notifies the customer.
3.  **Review Moderation:** Approve/reject customer reviews.
4.  **Musharakah Tracking:** Track gross revenue and calculate profit shares for Mr. Vinod.

## 7. Security

*   **Admin Auth:** JWT-based authentication for the dashboard.
*   **Input Validation:** Strict Pydantic models.
*   **Secrets Management:** API keys stored exclusively in environment variables.