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
- Add independent review, infrastructure, trial, and community expenses.
- Rates and quotes are still needed. Show recoverable trial funds separately.

## M2 decisions

Publish evidence and a proceed/stop decision for each activity by M2. Record the
remaining effort for software, integration, and trials separately within each
workstream's allocation.

| Activity | Conditions for proceeding | If unmet |
| --- | --- | --- |
| H1 port and pilot | Head contract prototype supporting the selected workload within measured transaction and state-size limits; documented recovery conditions; and an application flow with repeated transactions and swaps into ADA, supported by a cost comparison with direct swaps | Publish feasibility findings; hold the implementation allocation |
| H2 external application and trial | Agreed service, pricing, asset and payment method, integration responsibilities, recruitment route, operators, and trial funding | Stop application-specific work; continue only agreed milestones for reusable software |
| H3 wallet release | Maintainer agreement on the interface, supported browser, review process, release route, and integration responsibilities | Hold wallet-specific work; continue the shared client |

- Further funding for conditional work requires published evidence and milestone
  acceptance. Hold unreleased allocations; return them unless an alternative use
  is explicitly approved. Publish material changes and their effect on targets.
- A negative feasibility result can complete the study milestone. It does not
  complete the port or pilot milestones. Report stopped and missed targets explicitly.

## Milestones

- **M1–2:** establish the usage baseline and interfaces. Complete H1 feasibility
  and the application/wallet decisions above. Agree task cost and responsiveness
  requirements for the trial. Book independent review for work that proceeds.
- **M3–5:** build reusable payment and client software. Progress the chain,
  application, and wallet integrations that passed their M2 conditions.
  For H1, implement the new-chain Head and native-asset/ADA swap route.
- **M6:** review progress. Demonstrate budgeted payments, the client workflow,
  and H1's scripted testnet flow for funding, swapping, refunds, and settlement
  if it proceeds. Review remaining external releases and trials. Propose
  maintenance owners and ongoing costs.
- **M6–7:** finish integrations, independent review, and blocking fixes.
  Before H1's pilot, test recovery if either Head stops signing, including after
  secret disclosure, and check swap deadlines against recovery times on both chains.
- **M8–9:** run trials that passed their conditions, release software, and report results.
  Start trials early in M8. Reserve time for withdrawal and closure by M9.
  Compare H1's measured pilot costs and withdrawal times with its feasibility estimates.

## Acceptance targets

Software, external integration, and trial results have separate acceptance and
payment milestones. Completion of one stage does not satisfy another.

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
- **H2 software:** published payment specification, client/server integration,
  policy signer, durable payment records, documentation, and compatibility/failure tests.
  Submit the x402 work upstream; acceptance depends on its maintainers.
- **H2 integration:** one externally maintained application integrates the
  payment and recovery workflow, with its own released client code.
- **H2 trial:** that application operates on capped mainnet. Paid tasks every
  week for six weeks; at least ten users return in four separate weeks.
- **H3 software:** released shared client library, examples, and verification
  and recovery tests. Exercise at least three independent client keys and two operators.
- **H3 integration:** released integration in an existing Cardano browser wallet.
  A pull request or reference extension is evidence of partial work, not release.
- **H3 usability:** five early sessions by M4. Eight of ten users complete the
  wallet journey without developer help by M7.
- Publish costs and failures. Separate team, test, and subsidised use from paid adoption.
- Complete H4/H5's [support and community targets](04-maintenance-and-community.md).

The ten repeat users form an early validation cohort. Report whether the selected
task's cost or responsiveness improves enough to justify Head funding, operation,
and recovery against the requirements agreed at M2. Record whether the application
operator will continue at the measured cost, and recommend continuation, changes,
or stopping. Report the reusable outputs and adoption evidence separately.

## Dependencies and limits

- Application, wallet, and target-chain partners are not yet confirmed.
- Mainnet needs review fixes, funding caps, a withdrawal rehearsal, and named operators.
- H1 delays must not block the Cardano application and wallet work.
- H1 supplies new-chain signing and transaction construction; H3 supplies the
  shared Cardano client. H1's pilot uses public testnets, one additional chain,
  its native asset, and one liquidity provider. Further chains, assets, and swaps
  through multiple intermediaries remain later work.
- Report missed targets. Preserve review and recovery requirements if dates slip.
- By M9, trials need funded continuation or completed closure.
- A second application and a combined agent/cross-chain demo are stretch work.
  A hosting business and new wallet product are outside scope.
