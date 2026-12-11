# H1 — Multi-chain Hydra

[Proposal](README.md) · [Delivery plan](05-delivery-plan.md) · [Design detail](detail/multi-chain.md)

## Feasibility by M2

- Spend at most 1.5 engineer-months on the study. Study Ethereum first and compare Ergo.
- Publish executable signature-verification and disputed-settlement measurements,
  state-size limits, and a recovery argument.
- Assess a concrete route into Cardano. Compare the selected workload with a
  direct cross-chain swap, including fees, locked liquidity, hosting, and exit costs.
- Explain whether repeated transactions justify the second Head and what
  Cardano usage the route could support. Portability alone is insufficient.
- Proceed with one chain only if the [M2 conditions](05-delivery-plan.md#m2-decisions)
  are met and the remaining delivery fits within 4.5 engineer-months.
- Publish the findings even if the decision is to stop. A completed study
  does not satisfy the port or pilot targets.

## Deliver if feasibility passes

- A working Head on one additional L1 blockchain.
- Node integration and settlement contracts in the shared Hydra codebase.
- Two Head participants. One native asset. Bounded state size.
- Open, fund, transact, close, contest, and settle.
- One swap route between that native asset and ADA. One liquidity provider.
- Conditional payments with refunds. No wrapped tokens.
- A scripted testnet flow for funding, swapping, refunds, and settlement.
  H1 owns new-chain signing and transaction construction; H3 supplies the Cardano client.
- Reuse Head logic and routing work where compatible.

## Limits and checks

- Fund the new Head at session start. Withdraw through closure.
- Public testnets only. Extra chains, assets, and multi-hop routing are later work.
- A dedicated new-chain browser flow is stretch work.
- Test old snapshots, stalled operators, rollbacks, restarts, and refunds.
- Swap deadlines must allow disputes and settlement on both chains.
- Each Head needs all participants for progress and an equipped honest
  participant for dispute protection.
- Review contracts and recovery before the pilot. Measure fees, liquidity,
  operator costs, and withdrawal times.
