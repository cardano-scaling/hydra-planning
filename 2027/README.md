# Hydra Proposal 2027

Draft outline · 11 December 2026

Hydra already supports applications on Cardano. This proposal builds on that
delivery to improve integration and support further adoption.

- Nine months. Three engineers. 27 engineer-months.
- Decisions on conditional work at month 2; progress review at month 6.
- Funding amount to be costed.

## Proposed work

- **[H1 — Multi-chain](01-multi-chain.md):** assess one additional blockchain.
  If the month-2 conditions are met, build a Head and native-asset/ADA swap route.
  Keep each asset on its own chain.
- **[H2 — Agent payments](02-agentic-applications.md):** one application using
  x402, the HTTP payment standard. Users approve a spending budget once.
- **[H3 — Delegated Head access](03-wallet-integration.md#delegated-head-access):**
  users sign and submit transactions. Operators run the Head and sign snapshots.
- **[H3 — Wallet integration](03-wallet-integration.md):** one existing Cardano
  browser wallet. Show funds, approve spending, and track withdrawals.
- **[H4/H5 — Core and community](04-maintenance-and-community.md):** maintain
  Hydra and help external developers use it.

## Why

- Test whether another network's users gain a useful route into Cardano.
- Make repeated small payments practical for agents.
- Improve wallet and client access for people who do not operate nodes.

## Building on 2026 delivery

The [2026 delivery tracker](https://cardano-scaling.github.io/hydra-updates/),
with status dated 30 November 2026, records:

| 2026 commitment | Reported delivery |
| --- | --- |
| Performance | Done: throughput and binary encoding improvements |
| Operational excellence | Done: persistence, monitoring, and protocol refactoring |
| Ecosystem support | Done: delegated demonstration, working group, and workshop |
| Maintenance and developer experience | Done: security releases, compatibility, and improvements to the specification and tests |
| Outcome measurement and close-out | Not started; due 30 January 2027 |

The [outcome report](https://cardano-scaling.github.io/hydra-updates/deliverables/kpi/)
remains part of the 2026 programme. Its measurements are inputs to this plan.
Refresh this scorecard before submission. Repeat paid use remains unquantified
in the evidence collected here.

The next steps address integration effort, application economics, and continued
operation. Existing demonstrations and shipped improvements are foundations:

| Existing foundation | Addition proposed for 2027 |
| --- | --- |
| Delegated demonstration and client libraries | Supported shared client, verification, reconnection, and recovery tests |
| Adapter and published payment integrations | Spending policy, durable payment records, and Hydra-specific x402 integration |
| Head-fund recognition draft | Wallet workflow and release in an existing browser wallet |
| Playground and routing experiments | Feasibility study; conditional real-chain settlement and cross-chain recovery |
| Core releases and tooling | Compatibility, security, and operating support during this programme |

See the [evidence notes](detail/evidence-and-context.md) for sources and limits.

## Planning

- H2 and H3 use Cardano. They can proceed independently of H1.
- External application and wallet releases depend on the
  [month-2 conditions](05-delivery-plan.md#m2-decisions).
- The new chain stays on testnets. The Cardano application targets a capped mainnet trial.
- See the [delivery plan](05-delivery-plan.md) for milestones, budget, and targets.
- See the [source notes](06-research-notes.md) for existing work to build on.
- See [supporting detail](detail/README.md) for design choices and technical background.
