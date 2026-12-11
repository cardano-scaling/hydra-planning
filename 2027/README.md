# Hydra Proposal 2027

Draft outline · 11 December 2026

- Nine months. Three engineers. 27 engineer-months.
- Progress review at month 6. Funding amount to be costed.

## Proposed work

- **[H1 — Multi-chain](01-multi-chain.md):** run Hydra on one additional blockchain.
  Exchange its native asset with ADA. Keep each asset on its own chain.
- **[H2 — Agent payments](02-agentic-applications.md):** one application using
  x402, the HTTP payment standard. Users approve a spending budget once.
- **[H3 — Delegated Head access](03-wallet-integration.md#delegated-head-access):**
  users sign and submit transactions. Operators run the Head and sign snapshots.
- **[H3 — Wallet integration](03-wallet-integration.md):** one existing Cardano
  browser wallet. Show funds, approve spending, and track withdrawals.
- **[H4/H5 — Core and community](04-maintenance-and-community.md):** maintain
  Hydra and help external developers use it.

## Why

- Give another network's users a route into Cardano.
- Make repeated small payments practical for agents.
- Let people use Hydra without operating nodes.

## Planning

- H2 and H3 use Cardano. They can proceed independently of H1.
- The new chain stays on testnets. The Cardano application targets a capped mainnet trial.
- See the [delivery plan](05-delivery-plan.md) for milestones, budget, and targets.
- See the [source notes](06-research-notes.md) for existing work to build on.
- See [supporting detail](detail/README.md) for design choices and technical background.
