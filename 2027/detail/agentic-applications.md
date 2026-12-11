# Agent payment design notes

[Outline](../02-agentic-applications.md) · [Detail index](README.md)

## Example and roles

- Example: "Check these records using this service. Spend at most 5 ADA and stop tonight."
- The user funds a small application account and approves a provider, budget, and expiry.
- The agent requests work. A separate signer checks each payment.
- H2 owns spending policy, task records, and service receipts. H3 supplies the
  shared Head client and verification library.

```mermaid
flowchart TB
    User["User: provider, budget, expiry"] --> Signer["Policy signer"]
    Agent["Agent: requests work"] --> Adapter["Adapter: task and payment records"]
    Adapter <-->|"Check and sign"| Signer
    Adapter <-->|"Payment terms and service result"| Service["Paid service"]
    Adapter <-->|"Submit and verify"| Client["H3 shared client"]
    Client <-->|"Transactions and evidence"| Head["Operator-run Hydra Head"]
```

## Existing work and x402

- Masumi's published reports document prior payment integration and operating
  experience. Reproduce the chosen workflow on the supported release before
  borrowing performance claims. The reports imply no trial commitment.
  See the [evidence notes](evidence-and-context.md#masumi).
- The pinned adapter exposes discovery and Head state. Public payment operations,
  authentication, and durable tasks still need work.
  [Adapter API](https://github.com/cardano-scaling/hydra-adapter/blob/f23946d651d2ccb16664aeb371e4260c4d00e9d9/docs/api.md).
- Reuse A2A for agent communication. x402 supplies payment terms and transport.
- The Cardano x402 scheme covers direct, Masumi escrow, and script payments on L1.
  For the external application, agree one method and asset by M2 alongside the
  service, pricing, integration responsibilities, operators, and recruitment route.
  If the [M2 conditions](../05-delivery-plan.md#m2-decisions) are unmet, continue
  only the agreed milestones for reusable software.
- A Hydra option needs explicit Head/network identity, confirmation evidence,
  and retry rules. Clients and services must opt into Head settlement.
- A Head snapshot does not satisfy an L1 confirmation requirement.
- If using Masumi escrow, x402 covers the initial lock. Service completion,
  release, refunds, and disputes have a separate lifecycle.
  [Cardano scheme](https://github.com/coinbase/x402/blob/0e6e8c55d86b4f14234fb6e49a4052074fb93e57/specs/schemes/exact/scheme_exact_cardano.md).
- Pin the interface version. Submit the specification, implementation, and
  compatibility tests upstream; maintainer acceptance is external.

## Signing and payment state

- Keep the spending key outside the model and its messages. Explain account ownership and backup.
- Check recipients, asset identifiers, per-request price, fees, total spend, and expiry.
- Treat service responses and agent instructions as untrusted. They cannot change permissions.
- A small funded balance limits exposure. The signer's policy is not an on-chain
  guarantee against a stolen key. Choose key storage and authorisation by M2.

| Concern | Proposed rule |
| --- | --- |
| Funding | Wait for supported deposit finalisation before spending |
| Budget | Persist approved, reserved, and confirmed amounts; count pending payments |
| Concurrency | Reserve inputs and budget atomically; recheck before signing |
| Status | Keep requested, signed, submitted, snapshot-confirmed, and L1-settled states distinct |
| Retry | Reconcile ambiguous outcomes using stable task and payment identifiers |
| Cancellation | Stop new authorisations; do not assume signed payments are cancelled |
| Receipt | Link the quote, payment evidence, amount, and service outcome |
| Withdrawal | Stop spending, reconcile outstanding payments, then return funds |

- A timeout alone cannot free a signed payment's budget. Wait for confirmation,
  ledger evidence that it cannot settle, or safe expiry under the applicable rules.
- The service must recognise repeated requests and return the existing result
  or status without charging twice.
- Agree refund and delivery rules. Payment confirmation does not prove a correct result.
- Keep outputs compatible with L1 settlement. Tiny per-request outputs may be
  impractical; measure the chosen workload. Record issuer risks if using a stablecoin.

## Integration and trial evidence

- Accept the reusable software, external integration, and mainnet trial separately.
  Integration evidence includes the external application's released client code
  using the payment and recovery interface. Team demonstrations do not satisfy it.
- Agree task cost and responsiveness requirements by M2. Compare the same task
  on Hydra, L1, and the existing payment method, including operation and recovery.
- Use the cohort of ten repeat users to assess early usefulness. Report whether the
  results justify Head operation and whether the operator will continue at the
  measured cost. Recommend continuation, changes, or stopping.

## Follow-on ideas

- If H1 proceeds, connect two Cardano Heads through an intermediary using its HTLC coordination.
  This still needs liquidity and application integration.
- Explore x402 [batch settlement](https://github.com/coinbase/x402/blob/0e6e8c55d86b4f14234fb6e49a4052074fb93e57/specs/schemes/batch-settlement/scheme_batch_settlement.md)
  for deferred redemption, with a separate Hydra design.
- AP2 authorisation and MPP sessions are design references, outside the funded path.
  [AP2](https://ap2-protocol.org/), [MPP specifications](https://github.com/tempoxyz/mpp-specs).
- Combining cross-chain funding with an agent payment must bind the quote,
  recipient, and service request. Possession of a swap secret alone is not payment evidence.
