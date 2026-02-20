# Picocanvas Phase 3 Implementation Plan: Clean Code & Advanced Features

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Refactor existing code for clarity and maintainability using Clean Code principles, and implement Infinite Scroll, Filtering, and a Review System.

**Architecture:** 
- **Frontend:** Extract hooks for data fetching, separate UI components from business logic.
- **Backend:** Implement Paging for Infinite Scroll, add Review models and endpoints.

---

### Task 9: Clean Code Refactor (Frontend)

**Files:**
- Create: `frontend/src/hooks/useProducts.ts`
- Create: `frontend/src/hooks/usePayments.ts`
- Modify: `frontend/src/App.tsx`
- Modify: `frontend/src/components/ProductFeed.tsx`

- [ ] **Step 1: Extract Product Logic to a custom hook**
```typescript
// frontend/src/hooks/useProducts.ts
import { useState, useEffect } from 'react';
import { fetchProducts } from '../api';
import { Product } from '../components/ProductFeed';

export const useProducts = () => {
  const [products, setProducts] = useState<Product[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    const loadProducts = async () => {
      try {
        const data = await fetchProducts();
        setProducts(data);
      } catch (err) {
        setError('Failed to load products');
      } finally {
        setIsLoading(false);
      }
    };
    loadProducts();
  }, []);

  return { products, isLoading, error };
};
```

- [ ] **Step 2: Simplify App.tsx using the Newspaper Metaphor**
- [ ] **Step 3: Extract Razorpay logic to `usePayments.ts`**

### Task 10: Infinite Scroll & Pagination (Backend & Frontend)

**Files:**
- Modify: `backend/routers/products.py`
- Modify: `frontend/src/hooks/useProducts.ts`

- [ ] **Step 1: Add pagination to Backend**
```python
# backend/routers/products.py
@router.get("", response_model=List[ProductResponse])
async def list_products(
    page: int = 1, 
    limit: int = 10,
    db: AsyncSession = Depends(get_db)
):
    skip = (page - 1) * limit
    result = await db.execute(select(Product).offset(skip).limit(limit))
    return result.scalars().all()
```

- [ ] **Step 2: Implement Intersection Observer in Frontend for Infinite Scroll**

### Task 11: Review System (Clean Implementation)

**Files:**
- Modify: `backend/models.py`
- Create: `backend/routers/reviews.py`
- Create: `frontend/src/components/ReviewList.tsx`

- [ ] **Step 1: Implement Review database model and API**
- [ ] **Step 2: Add Review submission and display to the UI**
