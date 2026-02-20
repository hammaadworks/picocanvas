# ADR 0003: Fixed Custom Pricing

## Status
Accepted

## Context
Initial thought was to have dynamic pricing for every custom request. However, to maintain simplicity and provide immediate value/certainty to the customer, a fixed price is preferred.

## Decision
All custom requests have a fixed price (default ₹400), stored in a `GlobalSetting` table in the database. This price is applied at the time of submission.

## Consequences
- **Positive**: Simpler UX. Customers know the cost immediately.
- **Negative**: Less flexibility for high-complexity requests (which are rare for the current niche).
