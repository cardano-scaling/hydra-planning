# H1 — Multi-chain Hydra

[Proposal](README.md) · [Delivery plan](05-delivery-plan.md) · [Design detail](detail/multi-chain.md)

## Deliver

- A working Head on one additional L1 blockchain.
- Node integration and settlement contracts in the shared Hydra codebase.
- Two Head participants. One native asset. Bounded state size.
- Open, fund, transact, close, contest, and settle.
- One swap route between that native asset and ADA. One liquidity provider.
- Conditional payments with refunds. No wrapped tokens.
- A simple browser flow for funding, swapping, and settlement.
  H1 owns the new-chain wallet connection; H3 supplies the Cardano side.

## Design decisions

- Study Ethereum first and compare Ergo. Select one chain by month 2.
- Measure signature verification costs and disputed settlement costs.
- Confirm recovery rules and remaining effort before committing to the port.
- Reuse Head logic and routing work where compatible.
- Compare costs with a direct cross-chain swap. The port also enables repeated
  transactions on the new chain.

## Limits and checks

- Fund the new Head at session start. Withdraw through closure.
- Public testnets only. Extra chains, assets, and multi-hop routing are later work.
- Test old snapshots, stalled operators, rollbacks, restarts, and refunds.
- Swap deadlines must allow disputes and settlement on both chains.
- Each Head needs all participants for progress and an equipped honest
  participant for dispute protection.
- Review contracts and recovery before the pilot. Measure fees, liquidity,
  operator costs, and withdrawal times.
