# Delivery plan

[Proposal](README.md) · [Operating detail](detail/operations-and-delivery.md)

- M2 determines which conditional activities proceed. Acceptance targets below
  remain the basis for reporting delivery; material changes require explicit approval.

## Capacity and budget

| Work | Engineer-months |
| --- | ---: |
| H1 - Multi-chain | 6 |
| H2 - Agent applications | 5.5 |
| H3 - Wallets and delegated access | 5.5 |
| H4 - Maintenance | 6.5 |
| H5 - Community | 1.5 |
| Contingency | 2 |
| **Total** | **27** |

- Maintenance takes about 24% of capacity. Shared work is counted once.
- H1's six engineer-months cover feasibility and, if it passes, the port and
  public-testnet pilot.
- Add independent review, infrastructure, evaluation, and community expenses.
- Rates and quotes are still needed.

## M2 decisions

By M2, define H2's PoC task, the agent's purchasing decision, service pricing,
asset, payment method, and evaluation requirements. Start with direct payments;
choose escrow only if the task needs its delivery, refund, and dispute lifecycle.
Publish evidence and a proceed/stop decision for each conditional activity below.
Record the remaining effort for software, integration, and evaluation separately
within each workstream's allocation.

| Activity | Conditions for proceeding | If unmet |
| --- | --- | --- |
| H1 port and pilot | Head contract prototype supporting the selected workload within measured transaction and state-size limits; documented recovery conditions; and an application flow with repeated transactions and swaps into ADA, supported by a cost comparison with direct swaps | Publish feasibility findings; hold the implementation allocation |
| H3 wallet release | Maintainer agreement on the interface, supported browser, review process, release route, and integration responsibilities | Hold wallet-specific work; continue the shared client |

- Further funding for conditional work requires published evidence and milestone
  acceptance. Hold unreleased allocations; return them unless an alternative use
  is explicitly approved. Publish material changes and their effect on targets.
- A negative feasibility result can complete the study milestone. It does not
  complete the port or pilot milestones. Report stopped and missed targets explicitly.

## Milestones

- **M1–2:** establish the usage baseline and interfaces. Complete H1 feasibility
  and the wallet decision above. Define H2's PoC and evaluation requirements.
  Book independent review for work that proceeds.
- **M3–5:** build reusable payment and client software, H2's agent application,
  and its reference service. Progress the chain and wallet integrations that
  passed their M2 conditions.
  For H1, implement the new-chain Head and native-asset/ADA swap route.
- **M6:** review progress. Demonstrate H2's agent selecting paid work within its
  budget and completing the task, payment, and recovery workflow using the shared
  client. If H1 proceeds, demonstrate its scripted
  testnet flow for funding, swapping, refunds, and settlement.
  Review remaining integrations and evaluations. Propose maintenance owners
  and ongoing costs.
- **M6–7:** finish integrations, independent review, and blocking fixes.
  Before H1's pilot, test recovery if either Head stops signing, including after
  secret disclosure, and check swap deadlines against recovery times on both chains.
- **M8–9:** complete H2's testnet evaluation, release the PoC and supporting
  software, and report results. Run H1's pilot if its conditions are met,
  starting early in M8. Reserve time for withdrawal and closure by M9.
  Compare H1's measured pilot costs and withdrawal times with its feasibility estimates.

## Acceptance targets

Software, PoC delivery, external integration, and evaluation results have separate
acceptance and payment milestones. Completion of one stage does not satisfy another.
External provider collaboration is optional for H2.

- **H1 feasibility:** publish prototype tests for snapshot signature verification,
  closure, contesting outdated snapshots, and settlement by M2. Report transaction
  costs, supported state sizes, and recovery conditions. Compare a repeated-transaction
  workload with direct swaps, including setup, settlement, liquidity, rebalancing,
  hosting, operator costs, and withdrawal times. Estimate whether, and at what
  transaction volume, the Head route becomes cheaper, and publish the decision.
- **H1 software, if feasibility passes:** reviewed node integration and settlement
  contracts for one additional L1 in the shared Hydra codebase, with Cardano
  regression coverage. Support the Head lifecycle and a native-asset/ADA swap route
  using one liquidity provider. Each asset settles on its own chain, without wrapped
  tokens. Provide scripts for funding, swapping, refunds, and settlement.
- **H1 pilot, if feasibility passes:** four consecutive weeks on public testnets.
  Publish evidence that claims and refunds can be enforced if either Head stops
  signing, including after secret disclosure. Document deadlines, the latest safe
  time to reveal the secret, and the participant and chain-availability assumptions
  needed for recovery. Report fees, liquidity requirements, operator costs, and
  withdrawal times against the feasibility estimates.
- **H2 software:** published payment specification and reusable x402 client/server
  integration, with examples usable independently of the agent demo. Include the
  policy signer, durable payment records, documentation, and compatibility/failure
  tests. Submit the x402 work upstream and track maintainer acceptance separately.
- **H2 PoC:** published agent application and reference service code, configuration,
  and reproducible setup instructions. Demonstrate the agent deciding when to buy
  the service within an approved budget, alongside funding, repeated task payments,
  service results, recovery, and withdrawal on public testnets using Heads operated
  by the team, without requiring an external provider.
- **H2 spending and recovery:** reproducible checks showing that concurrent
  requests respect the budget, retries do not charge the same task twice, restarts
  reconcile pending payments before replacement, stopping prevents new spending
  authorisations, and remaining funds can be withdrawn after outstanding payments
  are resolved.
- **H2 evaluation:** published workloads and results for completed, failed, and
  recovered tasks, responsiveness, and full task costs. Separate service and model
  costs from payment fees and Head operation. Compare setup, short and longer
  sessions, and withdrawal with L1 and prepaid credits against the M2 requirements.
  Estimate whether, and after how many requests, Hydra becomes cheaper than each
  alternative; state assumptions and report if no such point is found.
- **H3 software:** released shared client library, examples, and verification
  and recovery tests. Exercise at least three independent client keys and two operators.
- **H3 integration:** released integration in an existing Cardano browser wallet.
  A pull request or reference extension is evidence of partial work, not release.
- **H3 usability:** five early sessions by M4. Eight of ten users complete the
  wallet journey without developer help by M7.
- Publish costs and failures. Separate team, test, and subsidised use from paid adoption.
- Complete H4/H5's [support and community targets](04-maintenance-and-community.md).

H2's evaluation reports whether the selected task's cost or responsiveness
justifies Head funding, operation, and recovery against the M2 requirements.
Recommend further development, changes, or stopping and report ongoing operating
costs. Report team testing and external evaluation separately.

## Dependencies and limits

- The team owns H2's PoC application, reference service, and testnet operation.
  External provider collaboration is optional. Wallet and target-chain partners
  are not yet confirmed.
- H1 delays must not block the Cardano application and wallet work.
- H1 supplies new-chain signing and transaction construction; H3 supplies the
  shared Cardano client. H1's pilot uses public testnets, one additional chain,
  its native asset, and one liquidity provider. Further chains, assets, and swaps
  through multiple intermediaries remain later work.
- Report missed targets. Preserve review and recovery requirements if dates slip.
- By M9, test deployments need funded continuation or completed closure.
- A second application is stretch work.
  A hosting business and new wallet product are outside scope.
