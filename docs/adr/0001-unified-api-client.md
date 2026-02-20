# ADR 0001: Unified API Client

## Status
Accepted

## Context
API interaction was fragmented across React components, leading to raw `fetch` calls, duplicated logic, and brittle types. A bug occurred where stale Shiprocket fields were used in the UI despite being removed from the backend.

## Decision
We centralize all network requests and domain types in `frontend/src/api.ts`. UI components are prohibited from calling `fetch` directly.

## Consequences
- **Positive**: High locality for network logic. Type safety across the boundary. Easier to mock for tests.
- **Negative**: `api.ts` can become a large file if not modularized.
