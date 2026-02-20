# Picocanvas Phase 2 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Complete the functional e-commerce loop: integrate frontend with backend, implement secure payments via Razorpay, automate shipping via Shiprocket, and build a fulfillment dashboard.

**Architecture:** Async API calls from React to FastAPI, webhook listeners for payment and shipping updates.

---

### Task 6: Frontend-Backend API Integration

**Files:**
- Modify: `frontend/src/App.tsx`
- Create: `frontend/src/api.ts`

- [ ] **Step 1: Create API utility**
```typescript
// frontend/src/api.ts
export const fetchProducts = async () => {
  const response = await fetch('http://localhost:8000/api/products');
  if (!response.ok) throw new Error('Failed to fetch products');
  return response.json();
};
```

- [ ] **Step 2: Update App.tsx to fetch real data**
```tsx
// frontend/src/App.tsx
import React, { useEffect, useState } from 'react';
import ProductFeed, { Product } from './components/ProductFeed';
import { fetchProducts } from './api';

function App() {
  const [products, setProducts] = useState<Product[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetchProducts()
      .then(data => {
        setProducts(data);
        setLoading(false);
      })
      .catch(err => {
        console.error(err);
        setLoading(false);
      });
  }, []);

  return (
    // ... UI with loading state
  );
}
```

### Task 7: Razorpay Payment Integration

**Files:**
- Create: `backend/routers/payments.py`
- Modify: `backend/main.py`
- Modify: `frontend/src/components/ProductFeed.tsx`

- [ ] **Step 1: Implement Razorpay order creation in backend**
```python
# backend/routers/payments.py
import razorpay
from fastapi import APIRouter, Depends, HTTPException
from pydantic import BaseModel
import os

router = APIRouter(prefix="/api/payments", tags=["Payments"])
client = razorpay.Client(auth=(os.getenv("RAZORPAY_KEY_ID"), os.getenv("RAZORPAY_KEY_SECRET")))

class OrderCreate(BaseModel):
    amount: int # in paise

@router.post("/create-order")
async def create_razorpay_order(order: OrderCreate):
    try:
        razorpay_order = client.order.create({
            "amount": order.amount,
            "currency": "INR",
            "payment_capture": 1
        })
        return razorpay_order
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))
```

- [ ] **Step 2: Add checkout logic to frontend**
```tsx
// Add Razorpay script to index.html
// Implement handleCheckout in ProductFeed.tsx using the Razorpay SDK
```

### Task 8: Shiprocket & Fulfillment Dashboard

**Files:**
- Create: `backend/routers/orders.py`
- Create: `frontend/src/components/Dashboard.tsx`

- [ ] **Step 1: Implement order tracking and Shiprocket AWB generation**
- [ ] **Step 2: Build simple dashboard view for orders**
