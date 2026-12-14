# Hydra Proposal 2027

Draft outline · 11 December 2026

Hydra already supports applications on Cardano. This proposal builds on that
delivery to improve integration and support further adoption.

## Proposed work

- **[H1. Multi-chain](01-multi-chain.md):** Implement the Hydra protocol on an
  additional blockchain; drive the protocol with the same hydra-node codebase;
  perform a multi-chain swap.
- **[H2. Agent payments](02-agentic-applications.md):** build and evaluate an
  agent payment PoC using x402, with a reference service and optional provider
  collaboration. Users approve a spending budget once.
- **[H3. Head discovery and delegated access](03-delegated-head-access.md):**
  find Heads through the explorer, understand their operators and trust requirements,
  and fund, use, and withdraw through a supported client workflow.
- **[H4/H5. Core and community](04-maintenance-and-community.md):** maintain
  Hydra, improve fund visibility and signing in an existing Cardano browser
  wallet, and help external developers and operators use Hydra.

## Why

- Test whether another network's users gain a useful route into Cardano.
- Make repeated small payments practical for agents.
- Help people choose and use operator-run Heads with an understanding of their
  powers and dependencies, and see their funds clearly in their wallet.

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
- The H4/H5 wallet release depends on the [month-2 conditions](05-delivery-plan.md#m2-decisions).
  H3's discovery and delegated-access delivery is independent of that release.
- The new chain stays on testnets.
- See the [delivery plan](05-delivery-plan.md) for milestones, budget, and targets.
- See the [source notes](06-research-notes.md) for existing work to build on.
- See [supporting detail](detail/README.md) for design choices and technical background.
