# Agent payment design notes

[Outline](../02-agentic-applications.md) ; [Detail index](README.md)

## Example and roles

- Example: "Inspect these records, buy additional validation for ambiguous
  entries, spend at most 5 ADA, and stop tonight."

- The user funds a small application account and approves a provider, budget, and expiry.

- The agent identifies which records need the paid service and requests those
  checks within the approved budget. A separate signer checks each payment.
  Select the final task by M2.

- H2 owns spending policy, task records, and service receipts. H3 supplies the
  shared Head client and verification library.

- The team builds the agent application and a small reference service, and
  operates their testnet deployment. An external provider may help define the
  task or integrate its own service through the same payment interface.

```mermaid
flowchart TB
    User["User: provider, budget, expiry"] --> Signer["Policy signer"]
    Agent["Agent: selects paid checks"] --> Adapter["Payment integration: task and payment records"]
    Adapter <-->|"Check and sign"| Signer
    Adapter <-->|"Payment terms and service result"| Service["Reference or collaborator service"]
    Adapter <-->|"Submit and verify"| Client["H3 shared client"]
    Client <-->|"Transactions and evidence"| Head["Team-operated Hydra Head"]
```

## Existing work and x402

- Masumi's published reports document prior payment integration and operating
  experience. Reproduce the chosen workflow on the supported release before
  borrowing performance claims.
  See the [evidence notes](evidence-and-context.md#masumi).

- The pinned adapter exposes discovery and Head state. Public payment operations,
  authentication, and durable tasks still need work.
  [Adapter API](https://github.com/cardano-scaling/hydra-adapter/blob/f23946d651d2ccb16664aeb371e4260c4d00e9d9/docs/api.md).

- Deliver the x402 client/server integration as a reusable component that
  applications can use independently of the agent demo. Reuse A2A where it
  reduces integration work; keep the payment interface usable without A2A.

- The Cardano x402 scheme covers direct, Masumi escrow, and script payments on L1.
  Select one method and asset for the PoC by M2, alongside the task, service
  pricing, and evaluation requirements. The reference service must be implementable
  and operable by the team, so work can proceed without an external agreement.

- Start with direct payments to the reference service. Choose escrow only if
  the selected task needs its delivery, refund, and dispute lifecycle.

- A Hydra option needs explicit Head/network identity, confirmation evidence,
  and retry rules. Make the selected confirmation mode explicit in the payment
  terms and response.

- If using Masumi escrow, x402 covers the initial lock. Service completion,
  release, refunds, and disputes have a separate lifecycle.
  [Cardano scheme](https://github.com/coinbase/x402/blob/0e6e8c55d86b4f14234fb6e49a4052074fb93e57/specs/schemes/exact/scheme_exact_cardano.md).

- Pin the interface version. Submit the specification, implementation, and
  compatibility tests upstream; maintainer acceptance is external.

## Signing and payment state

- Keep the spending key outside the model and its messages. Explain account ownership and backup.

- Check recipients, asset identifiers, per-request price, fees, total spend, and expiry.

- Treat service responses and agent instructions as untrusted. They cannot change permissions.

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

## PoC delivery and evaluation

- Deliver a reusable x402 client/server integration and a runnable agent application
  with a reference service that performs the chosen task. Publish examples showing
  how to use the payment integration independently of the agent demo, alongside
  configuration and instructions for reproducing the testnet workflow.

- Exercise funding, repeated task payments, service results, budget enforcement,
  stopping new spending, recovery from ambiguous payments, and withdrawal.
  Record payment outcomes and service delivery separately.

- Run a UX experiment to explore whether users and service providers prefer
  confirmation from a fully signed Head snapshot or waiting for funds to settle
  on L1, via decommit or Head closure and settlement. Compare waiting time, fees,
  and how clearly each option communicates payment status.

- Set task cost and responsiveness requirements by M2. Compare the same task on
  Hydra, L1, and a relevant alternative such as prepaid credits. Separate service
  and model costs from payment fees and Head operation. Include hosting, failed
  tasks, refunds, and recovery.

- Report setup costs, costs during repeated operation, and final withdrawal costs
  for short and longer sessions. Estimate whether, and after how many requests,
  the total cost with Hydra becomes lower than each alternative. State the workload
  and cost assumptions, and report if no such point is found.

- Publish evaluation results and reproducible workloads, including successful,
  failed, and recovered tasks. Record external developer or provider feedback
  where available, separately from team testing.

- A collaborator may supply a service endpoint, realistic workload, or integration
  feedback. Keep the reference service runnable so PoC delivery remains independent
  of that collaboration. Record any external integration as an additional outcome.

- Recommend further development, changes, or stopping based on the measured costs
  and responsiveness. Identify the work and operating costs needed for continued use.

The following checks are required for PoC acceptance. Publish the test setup,
failure points, and results so another developer can reproduce them.

| Scenario | Required outcome |
| --- | --- |
| Concurrent requests near the budget limit, including a budget change | New authorisations respect the current budget and account for reserved and confirmed spending |
| Retry after a lost response | Return the existing task result or status without charging the same task twice |
| Restart with a signed or submitted payment | Recover the payment record and reconcile its outcome before authorising a replacement |
| Stop spending | Prevent new spending authorisations and reconcile payments already signed |
| Withdraw remaining funds | Resolve outstanding payments and return the remaining funds to L1 |
