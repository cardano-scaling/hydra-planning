# Hydra Proposal 2027

Draft outline · 11 December 2026

Hydra already supports applications on Cardano. This proposal builds on that
delivery to improve integration and support further adoption.

## Proposed work

- **[H1. Multi-chain](01-multi-chain.md):** assess feasibility, then implement
  Hydra on one additional blockchain and demonstrate a swap into ADA if the
  feasibility conditions pass, using the shared hydra-node codebase.
- **[H2. Agent payments](02-agentic-applications.md):** build and evaluate an
  agent payment PoC using x402, with a reference service and optional provider
  collaboration. Users approve a spending budget once.
- **[H3. Head discovery and delegated access](03-delegated-head-access.md):**
  choose where to deposit and spend across Heads, understand operator and ledger
  trust requirements, and use a supported client workflow.
- **[H4/H5. Core and community](04-maintenance-and-community.md):** maintain
  Hydra, publish a tentative wallet specification and implement a PoC for fund
  visibility, signing, deposits, and restoration, and help external developers
  and operators use Hydra.

## Why

- Test whether another network's users gain a useful route into Cardano.
- Make repeated small payments practical for agents.
- Help people place funds where they want to spend them, understand their powers
  and dependencies when using operator-run Heads, and see their funds clearly.

## Building on 2026 delivery

The [2026 delivery tracker](https://cardano-scaling.github.io/hydra-updates/),
with status dated 30 November 2026, records:

| 2026 commitment | Reported delivery |
| --- | --- |
| Performance | Done: throughput and binary encoding improvements |
| Operational excellence | Done: persistence, monitoring, and protocol refactoring |
| Ecosystem support | Done: delegated demonstration, working group, and workshop |
| Maintenance and developer experience | Done: security releases, compatibility, and improvements to the specification and tests |

The next steps address integration effort, application economics, and continued
operation.

See the [evidence notes](detail/evidence-and-context.md) for sources and limits.

## Planning

- H2 and H3 use Cardano. They can proceed independently of H1.
- H2's PoC and testnet evaluation are delivered by the team. Provider collaboration
  is optional.
- The team owns delivery of the H4/H5 wallet specification and PoC. Another
  team may implement the PoC; the core team delivers it if needed.
- The new chain stays on testnets.
- See the [delivery plan](05-delivery-plan.md) for milestones, budget, and targets.
- See the [source notes](06-research-notes.md) for existing work to build on.
- See [supporting detail](detail/README.md) for design choices and technical background.
