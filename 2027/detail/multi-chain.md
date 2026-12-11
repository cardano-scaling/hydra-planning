# Multi-chain design notes

[Outline](../01-multi-chain.md) · [Detail index](README.md)

## Which chains

| Candidate | Why consider it | Treatment in this plan |
| --- | --- | --- |
| Ethereum L1 | Contract tooling and an account-based settlement model | First verification and escrow experiment |
| Ergo | An extended UTxO model, useful for comparing output and settlement rules | Alternative candidate; compare cost and effort |
| Bitcoin / Lightning | Another route for exchanging assets with Cardano | Later work; needs a separate settlement or payment-channel design |
| Midnight, partner chains, EVM L2s | Possible future settlement targets | Record concrete partner interest; no delivery commitment |

- Assess candidates by M2. Select **one additional L1** only if the feasibility
  conditions are met; otherwise publish the findings and stop the port.
  Neither Ethereum nor Ergo is a confirmed choice.
- Compare verification fees, transaction limits, dispute recovery, wallet support,
  implementation effort, and access to a technical collaborator.
- Ergo's ledger similarity does not make Cardano scripts portable unchanged.
  [Ergo model](https://docs.ergoplatform.com/dev/protocol/eutxo/).
- Ethereum's BLS12-381 operations may help commitment verification. They do not
  verify Hydra's Ed25519 snapshot signatures. The Ed25519 precompile proposal
  is stagnant. Benchmark the complete verifier, or cost a reviewed signature change.
  [EIP-2537](https://eips.ethereum.org/EIPS/eip-2537),
  [EIP-665](https://eips.ethereum.org/EIPS/eip-665),
  [Hydra signature verification](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/hydra-plutus/src/Hydra/Contract/Head.hs).

## What the port needs

- Reuse Head logic, networking, and persistence where their assumptions hold.
- Separate Cardano-specific observation, addresses, values, fees, and transaction construction.
- Implement a restricted ledger and real settlement contracts. The browser
  playground uses simulated chain behaviour and symbolic cryptography.
  [Chain interface](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/hydra-node/src/Hydra/Chain.hs),
  [playground runtime](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/dev/head-playground-runtime.mdx).
- Define spending keys, snapshot keys, payout addresses, signed-state encoding,
  commitment parameters, and replay protection across Heads and chains.
- Start with two participants, the native asset, and ownership or conditional
  payment outputs. Every supported output must settle on the backing chain.
- Fund at session start and withdraw through closure. Incremental deposits,
  withdrawals while open, and arbitrary contracts on the new chain are later work.
- Keep one codebase and Cardano regression coverage. Update models and tests
  when shared protocol assumptions change.

## Testnet swap workflow

- A user funds the new-chain Head and requests its native asset/ADA quote.
- One liquidity provider holds inventory in both Heads.
- Linked hash time-locked contracts use the same secret. Each leg can pay its
  beneficiary or refund after its deadline. Assets stay on their backing chains.
- Show amounts, fees, expiry, and recovery conditions before signing.
- Provide a scripted funding, swap, refund, and settlement flow with testnet accounts.
  Explain any separate Head spending key and its backup. Use H3's shared client
  for the Cardano side. A dedicated new-chain browser flow is stretch work.
- Reuse the [Hydra router](https://github.com/cardano-scaling/hydra-lightning-router),
  [HTLC validator](https://github.com/cardano-scaling/htlc), and
  [invoice format](https://github.com/cardano-scaling/hydra-invoices) where compatible.
- Compare the full port with a direct swap to an L1 contract. Occasional swaps
  may favour the simpler route; repeated activity may justify a second Head.
- Include locked liquidity, rebalancing, hosting, and exit fees in the comparison.
- Identify the Cardano activity the route could support and why the selected
  workload benefits from a second Head. Portability alone does not justify proceeding.

## Recovery cases

| Case | Design requirement |
| --- | --- |
| Other swap leg never appears | Keep the secret private; refund after the deadline |
| Operator stops signing after secret disclosure | Close and enforce the claim or refund within the allowed time |
| Old snapshot is submitted | An equipped honest participant contests it in time |
| Funding or settlement rolls back | Reconcile backing and suspend unsafe continuation |
| Coordinator restarts or receives a duplicate | Resume from durable records without creating a second swap |

- Deadlines must cover both dispute paths, settlement, chain inclusion, and
  final claims. Define a latest safe time to reveal the secret.
- No finite deadline covers an unbounded chain outage.
- Each Head needs an honest participant with state, keys, monitoring, and fee reserves.
- Earlier [interoperability work](https://cardano-scaling.github.io/eutxo-l2-interop/close-out/index.html)
  settled disputes on one L1. Independent chains need a new recovery argument.
- Feasibility is capped at 1.5 engineer-months through M2. The decision needs
  executable cost measurements, state-size limits, a recovery argument, a pilot
  operating plan, and an estimate within the remaining 4.5 engineer-months.
- The [M2 conditions](../05-delivery-plan.md#m2-decisions) govern further work.
  A study recommending against the port can be complete while the port and pilot
  remain undelivered.
