# H2 - Agent applications

[Proposal](README.md) ; [Head discovery and delegated access](03-delegated-head-access.md) ; [Design detail](detail/agentic-applications.md)

## Summary

Build a proof of concept (PoC) in which an AI agent decides when to buy a service
to complete a task, using Hydra within a user-approved budget. We will build and
operate the application and a small reference service, with optional collaboration
from an external provider. The PoC combines x402 payment requests over HTTP with a
separate signer that checks spending permissions and limits. Publish runnable
code and a testnet evaluation of reliability, recovery, responsiveness, and
the full cost of completing the chosen task.

## Software delivery

- A Hydra payment specification and reusable x402 client/server integration,
  usable by applications independently of the agent demo. Include compatibility
  tests, submit the work upstream, and report maintainer acceptance separately.

- A policy signer, durable task/payment records, documentation, and failure tests.

- Reuse the existing adapter and A2A interface where they reduce integration
  work. Draw on the [published payment integration reports](detail/evidence-and-context.md#masumi).

- Use H3's shared client for funding, submission, verification, and withdrawal.

## Proof of concept

- Example: "Inspect these records, buy additional validation for ambiguous
  entries, and stop when the approved budget is exhausted."

- Build an example agent application and a reference service that performs a
  recurring task, using one asset and x402 payment method on Cardano.

- By M2, select the task, service pricing, asset, payment method, and cost and
  responsiveness requirements. Choose a service we can implement and host ourselves.

- Start with direct payments to the reference service. Choose escrow only if
  the selected task needs its delivery, refund, and dispute lifecycle.

- Demonstrate funding, repeated task payments, service results, budget limits,
  stopping new spending, recovery, and withdrawal through H3's shared client.

- Publish the application and reference service code, configuration, and
  instructions so other developers can reproduce the workflow.

- Seek an external provider's input on the task, service interface, or evaluation.
  A collaborator may supply an alternative service endpoint. Delivery of the
  PoC does not depend on a provider agreement.

## Spending and recovery

- Keep spending keys in a user-controlled signer, outside the agent model.

- Check recipients, amounts, total budget, and expiry before signing.

- Include pending payments in the budget. Reconcile them before retrying.

- Let users stop new spending and withdraw the remaining funds.
  Stopping cannot undo an already signed payment.

- Record payment and service results separately. Payment does not prove delivery.

- Publish reproducible acceptance checks showing that concurrent requests stay
  within budget, retries do not charge the same task twice, restarts reconcile
  pending payments, stopping prevents new spending authorisations, and unspent
  funds can be withdrawn after outstanding payments are resolved.

## Evaluation

- Run the PoC on public testnets. The team owns application hosting, reference service
  operation, Head operation, and the evaluation.

- Measure completed tasks, failures, recovery, responsiveness, and total costs
  against L1 and a relevant alternative, such as prepaid service credits.

- Report service and model costs separately from payment fees and Head operation.
  Compare short and longer sessions, including setup and withdrawal. Estimate
  whether, and after how many requests, Hydra becomes cheaper than the alternatives;
  report if no such point is found for the selected workload.

- Run a UX experiment comparing confirmation from a fully signed Head snapshot
  with waiting for funds to settle on L1 through decommit or Head closure and
  settlement. Compare preferences, waiting time, fees, and understanding of
  payment status; make the chosen mode explicit in payment terms and responses.

- Invite developers or providers to try the PoC and give feedback. Report team
  testing and external evaluation separately.

- Assess whether the task's cost or responsiveness justifies Head funding,
  operation, and recovery against the M2 requirements. Publish results and
  recommend further development, changes, or stopping.
