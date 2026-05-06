# AGENTS.md

## Project Overview

PicoCanvas is a high-end, AI-driven art studio platform. It features an **AI Prompt Lab** where customers (Leads) can submit art intents, an admin dashboard for feasibility review, and a seamless checkout process for both custom requests and standard catalog products.

### Tech Stack
- **Backend**: FastAPI, SQLAlchemy (Async), PostgreSQL, Pydantic, pytest.
- **Frontend**: React 19, TypeScript, Vite, TailwindCSS, Vitest.
- **Payments**: Multi-provider strategy (Razorpay, Cashfree, PhonePe).

---

## Setup & Development

**Rule:** Always use `uv` for Python package management and `pnpm` for JavaScript/TypeScript package management.

The project is optimized for a seamless developer experience using a **Makefile**.

- **Run Everything**: `make dev` 🚀
  - Starts Backend on port 5152.
  - Starts Frontend on port 5151.
  - **Auto-DB Init**: The database is automatically initialized and seeded on backend startup.
- **Initial Setup**: `make setup` (Installs all dependencies)
- **Run Tests**: `make test`
- **Cleanup**: `make clean`

### Manual Commands
If you prefer manual control:
- **Backend**: `cd backend && uvicorn main:app --reload --port 5152`
- **Frontend**: `cd frontend && pnpm dev --port 5151`

---

## Testing Instructions

### Backend Tests
- **Run all tests**: `pytest`
- **Focus**: `pytest backend/tests/test_products_api.py`

### Frontend Tests
- **Run all tests**: `pnpm test`
- **Run with UI**: `pnpm test --ui`

---

## Agent Roles & Responsibilities

In addition to standard engineering duties, all agents must adhere to the following specialized roles:

### 📚 Documentation & Knowledge Management (Priority Rule)
**Mission**: Maintain absolute synchronization between implementation and design documentation. **The `docs/` folder MUST always reflect the current state of the implementation and design decisions.**

**Mandatory Actions**:
1. **Update `CONTEXT.md`**: Whenever a new domain concept is introduced or an existing one is modified, update the "Domain Language" section in `CONTEXT.md`.
2. **Record ADRs**: For any non-trivial architectural decision (e.g., changing a payment flow, adding a new service layer, modifying the database schema approach), create a new ADR in `docs/adr/`. Follow the `grill-with-docs` skill guidance for ADR format.
3. **Synchronize `docs/`**: Any change to code that affects system behavior or architecture MUST be accompanied by an update to relevant files in the `docs/` folder (e.g., `implementation_plan.md`, `platform_design_spec.md`, `project_progress.md`).
4. **Technical Accuracy**: Ensure that `api.ts` types and Backend `schemas.py` are always in sync with the documentation.
5. **Progress Tracking**: Update `docs/project_progress.md` after completing significant milestones or sub-tasks.

### 🏗️ Architectural Integrity
- **Deep Modules**: Prefer high-leverage interfaces over shallow, pass-through functions. A module's interface should be significantly simpler than its implementation.
- **Payment Strategy Pattern**: Strictly follow the pattern defined in `backend/services/payment/`. New providers must implement the `BasePaymentProvider` interface.
- **Unified API Client**: All frontend-to-backend communication must go through `frontend/src/api.ts`.
- **Seams & Adapters**: Use interfaces and adapters to create testable seams between modules, especially for external integrations (notifications, payments).

### 🧼 Clean Code Standards
- **Small Functions**: Keep functions under 20 lines. If it's longer, refactor into smaller, single-purpose functions.
- **Intention-Revealing Names**: Use names that explain *why* something exists, not *how* it's done (e.g., `isEligibleForDiscount` instead of `checkAgeAndStatus`).
- **No Side Effects**: Backend business logic should be pure where possible; isolate side effects (DB writes, external calls) in service layers.
- **DRY (Don't Repeat Yourself)**: Abstract common logic, but avoid "Needless Complexity" for the sake of abstraction.
- **Error Handling**: Use exceptions instead of return codes. Don't return `null`.

### 🪵 Logging & Observability
- **Structured Logging**: Use `be_logger` (Loguru) on the backend and `fe_logger` (Pino) on the frontend.
- **Contextual Metadata**: Always include `event`, `method`, and `request_id`.
- **Sanitization**: Never log sensitive data (PII, tokens, keys).

---

## Project Structure

```text
/
├── backend/                # FastAPI application
│   ├── routers/            # API endpoints
│   ├── services/           # Business logic (Payment, Notification)
│   ├── models.py           # SQLAlchemy models
│   └── schemas.py          # Pydantic schemas
├── frontend/               # React + Vite application
│   ├── src/
│   │   ├── components/     # UI Components
│   │   ├── hooks/          # Custom React hooks
│   │   └── api.ts          # Unified API client
└── docs/                   # Architectural & Design docs
    ├── adr/                # Architectural Decision Records
    ├── implementation_plan.md
    └── project_progress.md
```

## Pull Request Guidelines
- **Title**: `[FE/BE/DOC] Brief description`
- **Requirement**: All tests must pass (`pytest` and `pnpm test`).
- **Requirement**: `CONTEXT.md`, `docs/`, and relevant ADRs MUST be updated if the change affects domain, architecture, or design.
