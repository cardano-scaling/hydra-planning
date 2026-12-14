# H2 - Agent applications

[Proposal](README.md) · [Wallets and delegated access](03-wallet-integration.md) · [Design detail](detail/agentic-applications.md)

## Summary

This work extends existing Hydra payment integrations so an AI agent can buy a
recurring service within a user-approved budget. It combines x402 payment
requests over HTTP with a separate signer that checks spending permissions and
limits. Subject to an application agreement and the readiness checks, a capped
mainnet trial will assess reliability, repeat use, and the full cost of completing
real tasks, compared with L1 and the application's existing payment method.

## Software delivery

- A Hydra payment specification, client/server integration, and compatibility tests.
  Submit these upstream; acceptance depends on the maintainers.
- A policy signer, durable task/payment records, documentation, and failure tests.
- Reuse the existing adapter, A2A interface, and
  [published payment integration reports](detail/evidence-and-context.md#masumi).
- Use H3's shared client for funding, submission, verification, and withdrawal.

## External integration

- Target one externally maintained application that buys a recurring service
  within a user-approved budget, using one provider, asset, and x402 method on Cardano.
- By M2, agree the service, pricing, integration responsibilities, recruitment
  route, operators, and trial funding under the [delivery conditions](05-delivery-plan.md#m2-decisions).
- Without that agreement, stop application-specific work. Continue only the
  agreed milestones for reusable software and report the integration target as unmet.
- Accept the software, external application integration, and trial separately.
  Evidence for integration includes the application's released client code using
  the payment and recovery workflow.

## Spending and recovery

- Keep spending keys in a user-controlled signer, outside the agent model.
- Check recipients, amounts, total budget, and expiry before signing.
- Include pending payments in the budget. Reconcile them before retrying.
- Let users stop new spending and withdraw the remaining funds.
  Stopping cannot undo an already signed payment.
- Record payment and service results separately. Payment does not prove delivery.
- Test retries, concurrent requests, crashes, and budget changes.
- Budget protection depends on the signer. A stolen key can bypass its policy.

## Trial

- If the M2 conditions are met, one external partner operates the application
  and its Heads. Mainnet also requires the trial readiness checks.
- Measure completed tasks, repeat use, and total costs against L1 and the
  partner's existing payment method.
- Keep the target of ten repeat users as an early validation cohort. Assess whether
  the task's cost or responsiveness justifies Head funding, operation, and recovery
  against requirements agreed at M2.
- Record whether the operator will continue at the measured cost. Recommend
  continuation, changes, or stopping alongside the trial results.
- Use the evidence windows and readiness checks in the [delivery plan](05-delivery-plan.md).
