# H2 — Agent applications

[Proposal](README.md) · [Wallets and delegated access](03-wallet-integration.md) · [Design detail](detail/agentic-applications.md)

## Deliver

- One application that buys a recurring service within a user-approved budget.
- One provider, asset, and x402 payment method on Cardano.
- A Hydra payment specification, client/server integration, and compatibility tests.
  Submit these upstream; acceptance depends on the maintainers.
- Reuse the existing adapter, A2A interface, and Masumi's operating experience.
- Use H3's shared client for funding, submission, verification, and withdrawal.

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

- One external partner operates the application and its Heads.
- Measure completed tasks, repeat use, and total costs against L1 and the
  partner's existing payment method.
- Use the trial targets and readiness checks in the [delivery plan](05-delivery-plan.md).
