# Delivery plan

[Proposal](README.md) ; [Operating detail](detail/operations-and-delivery.md)

- M2 determines whether H1's port and pilot proceed. Acceptance targets below
  remain the basis for reporting delivery; material changes require explicit approval.

## Capacity and budget

The programme spans nine months with three engineers, giving 27 engineer-months
including contingency. M1-M9 are months from the programme's start.

| Work | Engineer-months |
| --- | ---: |
| H1 - Multi-chain | 6 |
| H2 - Agent applications | 5.5 |
| H3 - Head discovery and delegated access | 5.5 |
| H4 - Maintenance and wallet PoC | 6.5 |
| H5 - Community | 1.5 |
| Contingency | 2 |
| **Total** | **27** |

H4's provisional allocation is:

| H4 activity | Engineer-months |
| --- | ---: |
| Core maintenance: releases, compatibility, fixes, model alignment, and recovery drills | 4.5 |
| Wallet specification, PoC implementation, review, fixes, and evaluation | 2 |
| **H4 total** | **6.5** |

Refine this estimate by M2 and report actual effort in the existing monthly
reports. Core maintenance and the wallet specification and PoC remain committed.

- H4 takes about 24% of capacity, covering core maintenance and wallet engineering.
  Report their effort separately. Wallet coordination and feedback use H5's
  allocation; H3's 5.5 engineer-months cover discovery and delegated access.
  Shared client work is counted once under H3.
- H1's six engineer-months cover feasibility and, if it passes, the port and
  public-testnet pilot.
- Add independent review, infrastructure, evaluation, and community expenses.
- Rates and quotes are still needed.

## M2 decisions

By M2, define H2's PoC task, the agent's purchasing decision, service pricing,
asset, payment method, and evaluation requirements. Start with direct payments;
choose escrow only if the task needs its delivery, refund, and dispute lifecycle.
Define H3's research on intended spending and deposits across Heads, its ledger
trust investigation, metadata format, and operator publication workflow. Estimate
the trust study, explorer, client, required endpoint adapters, and evaluation
effort within its allocation. Map the shared client to supported node APIs and
evidence formats, and agree the interfaces needed by H1, H2, and H4.
Publish an initial wallet specification and define the PoC environment,
interfaces, implementation responsibilities, and evaluation plan. Cost this
work within H4, and coordination within H5, alongside their other commitments.
Refine the provisional H4 split, the wallet/application boundary, the interaction
with Head discovery, and the metadata needed to find funds after restoration.
The core team owns wallet PoC delivery and implements it if another team does not.
Publish evidence and a proceed/stop decision for H1's conditional work below.
Record the remaining effort for software, integration, and evaluation separately
within each workstream's allocation.

| Activity | Conditions for proceeding | If unmet |
| --- | --- | --- |
| H1 port and pilot | Head contract prototype supporting the selected workload within measured transaction and state-size limits; documented recovery conditions; and an application flow with repeated transactions and swaps into ADA, supported by a cost comparison with direct swaps | Publish feasibility findings; hold the implementation allocation |

- Further funding for H1's conditional work requires published evidence and milestone
  acceptance. Hold unreleased allocations; return them unless an alternative use
  is explicitly approved. Publish material changes and their effect on targets.
- A negative feasibility result can complete the study milestone. It does not
  complete the port or pilot milestones. Report stopped and missed targets explicitly.

## Milestones

- **M1–2:** establish the usage baseline and interfaces. Complete H1 feasibility
  and publish the initial wallet specification and PoC plan. Define H2's PoC
  and evaluation requirements.
  Research H3's spending and deposit decisions. Define the ledger trust questions,
  evidence to investigate, and initial discovery and metadata designs.
  Book independent review for work that proceeds.
- **M3–5:** build reusable payment and client software, H2's agent application,
  and its reference service. Implement H3's explorer extension, metadata
  publication, and reference client, alongside the wallet PoC. Prioritise the
  shared Cardano deposit, submission, verification, and withdrawal operations
  so H1's Cardano scripts, H2, and H4 can integrate while discovery and trust
  research continue. Run five early usability sessions by M4, including wallet
  designs, and revise the specification from implementation findings. Prototype
  discovery information passed to the
  wallet and deposits initiated there. If H1 passes feasibility, implement the
  new-chain Head and native-asset/ADA swap route.
- **M6:** review progress. Demonstrate H2's agent selecting paid work within its
  budget and completing the task, payment, and recovery workflow using the shared
  client. Demonstrate H3's journey from intended spending to deposit, payment,
  and withdrawal, including balances in multiple Heads. Review the ledger trust
  findings and users' understanding of operator responsibilities. Demonstrate
  the wallet PoC and its implementation of the draft specification.
  If H1 proceeds, demonstrate its scripted
  testnet flow for funding, swapping, refunds, and settlement.
  Review remaining integrations and evaluations. Propose maintenance owners
  and ongoing costs.
- **M6–7:** finish integrations, independent review, and blocking fixes.
  Complete H3's ledger trust tests, usability, and failure evaluation, and the
  wallet PoC's verification and usability evaluation. Report their results separately.
  Exercise wallet restoration with existing funds in two Heads, including a
  balance received inside a Head without the user's own L1 deposit.
  Before H1's pilot, test recovery if either Head stops signing, including after
  secret disclosure, and check swap deadlines against recovery times on both chains.
- **M8–9:** complete H2's testnet evaluation, release the PoC and supporting
  software, and report results. Release H3's explorer extension, metadata
  specification, client software, trust assessment, and evaluation findings.
  Publish the revised wallet specification, runnable PoC, setup instructions,
  and evaluation results. Run H1's pilot if its conditions are met, starting
  early in M8. Reserve time for withdrawal and closure by M9.
  Compare H1's measured pilot costs and withdrawal times with its feasibility estimates.

## Acceptance targets

Software, PoC delivery, external integration, and evaluation results have separate
acceptance and payment milestones. Completion of one stage does not satisfy another.
External provider collaboration is optional for H2. Wallet PoC delivery is owned
by the core team, with optional implementation contributions from another team.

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
  Publish the confirmation UX experiment comparing a fully signed Head snapshot
  with waiting for L1 settlement, including preferences, waiting time, fees,
  and understanding of payment status.
- **H3 trust assessment:** publish the intended ledger rules and acceptable
  differences from L1, methods investigated for verifying their enforcement,
  and the remaining trust assumptions. Test altered ledger rules for their
  effects on spending authority, progress, and L1 settlement. Separate what
  clients can detect from what operators and L1 can enforce.
- **H3 discovery:** published user research and a released explorer extension
  helping users choose where to deposit and spend based on intended payments
  and existing balances. Include opt-in service listings, operator information,
  ledger claims and evidence, and deposit and withdrawal terms. Publish metadata,
  authentication and update rules, and operator examples. Distinguish chain
  facts, operator declarations, verified behaviour, and service observations.
- **H3 client:** released shared client interface and implementation, reference
  client, required endpoint adapters, examples, and verification and recovery
  tests, reusing existing libraries. Demonstrate discovery, deposits, payment,
  and withdrawal on two separately configured testnet deployments, each with
  at least two operator
  nodes holding distinct participant keys. Exercise at least three client keys
  across the deployments, including a user with funds in both Heads selecting
  the appropriate balance or deposit for each payment. Declare who controls the
  operator keys.
- **H3 failure checks:** reproducible results for mismatched identities, invalid
  endorsements or evidence, stale or misleading listings, changed endpoints,
  network interruptions, operator stalls, and recovery. Show users what remains
  possible in each failure case.
- **H3 usability:** five early sessions by M4. By M7, eight of ten users choose
  suitable Heads for intended spending, identify operators and trust requirements,
  and deposit, pay, and withdraw without developer help. Include balances in
  multiple Heads. Report comprehension and task completion separately, including
  ledger claims versus evidence and endpoint failure versus operator stall.
- **H4 maintenance:** three quarterly recovery drills with published scenarios,
  results, supporting evidence, and follow-up actions. Use the nine monthly
  reports to record supported versions, compatibility updates, significant
  fixes, unresolved regressions, and effort against the provisional H4 allocation.
- **H4/H5 wallet specification:** published tentative specification, building
  on the recognition proposal, for fund recognition, transaction presentation
  and signing, deposit initiation, and pending deposits and withdrawals. Define
  a provisional wallet/application boundary, interaction with Head discovery,
  and the metadata needed for rediscovery and restoration. Publish an initial
  draft by M2 and revise it from implementation and evaluation findings.
- **H4/H5 wallet PoC:** runnable implementation of the specification on testnets,
  with published source, setup instructions, and verification and failure results.
  A development wallet, reference extension, or prototype integration can satisfy
  this target. The core team delivers it if another team does not. Track production
  wallet adoption separately; an external release or upstream merge is not required.
- **H4/H5 wallet discovery and restoration:** demonstrate a deposit initiated
  from the wallet using a known Head's discovery information. From a fresh
  installation or restored wallet, find and verify existing balances in two
  Heads, including funds received without the user's own L1 deposit. Report
  what is discovered from keys and public data separately from recovery using
  documented metadata restoration or import, and state any remaining limits.
- **H4/H5 wallet usability:** include wallet designs in the five early sessions
  by M4. By M7, eight of ten users identify their funds and complete funding,
  spending, and withdrawal without developer help using the wallet PoC and its
  supporting application.
  Include wallet-initiated deposits and finding existing funds after restoration.
  Sessions may be shared with H3; report each interface's outcomes separately.
- Publish costs and failures. Separate team, test, and subsidised use from paid adoption.
- Complete H4/H5's [support and community targets](04-maintenance-and-community.md).

H2's evaluation reports whether the selected task's cost or responsiveness
justifies Head funding, operation, and recovery against the M2 requirements.
Recommend further development, changes, or stopping and report ongoing operating
costs. Report team testing and external evaluation separately.

## Dependencies and limits

- The team owns H2's PoC application, reference service, and testnet operation.
  External provider collaboration is optional. Wallet and target-chain
  collaborators are not yet confirmed; the wallet PoC proceeds with core-team
  implementation when needed.
- H1 delays must not block the Cardano application, discovery, or wallet work.
- H1's Cardano scripts, H2, and H4 depend on H3's shared client operations and
  any required endpoint adapters. Deliver those before integrations require them;
  completing the explorer and ledger trust study is not a prerequisite for
  initial integration against the supported Cardano deployment.
- The team can operate H3's testnet deployments. Discovery and delegated-access
  acceptance use the reference client and do not depend on independent operator
  participation. Label team operation accurately.
- H4/H5 own the wallet specification, PoC, evaluation, and maintainer coordination.
  Use H3's shared client and descriptor, including for deposits initiated from
  the wallet. Develop the tentative discovery interaction jointly with H3;
  H4 owns wallet presentation and approval. H2 retains its own spending policy
  and payment records. Keep wallet and H3 acceptance separate.
- H1 supplies new-chain signing and transaction construction; H3 supplies the
  shared Cardano client. H1's pilot uses public testnets, one additional chain,
  its native asset, and one liquidity provider. Further chains, assets, and swaps
  through multiple intermediaries remain later work.
- Report missed targets. Preserve review and recovery requirements if dates slip.
- By M9, test deployments need funded continuation or completed closure.
- A second application is stretch work.
  A hosting business and a new production wallet product are outside scope;
  the wallet PoC is included.
