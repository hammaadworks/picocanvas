# ADR 0002: Payment Strategy Pattern

## Status
Accepted

## Context
The application needs to support multiple payment gateways (Razorpay, Cashfree, PhonePe) to ensure redundancy and flexibility in the Indian market.

## Decision
We use the **Strategy Pattern** for payment integration. A `BasePaymentProvider` defines the interface, and concrete implementations exist for each gateway. A `factory.py` manages instantiation.

## Consequences
- **Positive**: Adding or swapping gateways requires zero changes to core business logic.
- **Negative**: Slight overhead in abstraction.
