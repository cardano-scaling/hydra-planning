# Multi-chain design notes

[Outline](../01-multi-chain.md) ; [Detail index](README.md)

## Feasibility (M2)

### Candidate chains

| Candidate | Why consider it | Treatment in this plan |
| --- | --- | --- |
| Ethereum L1 | Contract tooling and an account-based settlement model | Candidate for the Head contract prototype |
| Ergo | An extended UTxO model, useful for comparing output and settlement rules | Candidate for the Head contract prototype |
| Bitcoin / Lightning | Another route for exchanging assets with Cardano | Later work; needs a separate settlement or payment-channel design |

- Neither Ethereum nor Ergo is a confirmed choice. The implementation covers
  one additional L1 and its native asset.

- Compare verification fees, transaction limits, dispute recovery, signing tools,
  implementation effort, and access to a technical collaborator.

- Ergo's ledger similarity does not make Cardano scripts portable unchanged.
  [Ergo model](https://docs.ergoplatform.com/dev/protocol/eutxo/).

### Head contract prototype

- Prototype snapshot signature verification, closure, contesting an old snapshot,
  and settlement on the candidate network, adapting Hydra's signing scheme if
  needed. Publish tests showing the transactions required for each operation and
  their costs.

- Measure how verification and settlement costs change as the Head's state grows.
  Use the network's transaction limits and these measurements to establish the
  supported state size.

- Document how claims or refunds can be enforced after an operator stalls or
  a swap fails, including the keys, state, monitoring, and time needed for recovery.

### Application and cost comparison

- Describe an application flow with repeated transactions in the new Head and
  swaps into ADA. Specify the expected transaction frequency, session duration,
  amounts exchanged, and state size.

- Compare the same workload with a route that swaps directly against an L1
  contract on the other chain, without deploying a second Head. Include setup,
  transaction and settlement fees, locked liquidity, rebalancing, hosting,
  operator costs, and withdrawal times.

- Use the measured costs and workload assumptions to estimate whether, and at
  what transaction volume, the Head route becomes cheaper. State the assumptions
  and report if no such volume is found for the selected workload.

## Implementation if feasible

- Add the new chain's node integration and settlement contracts to the shared
  Hydra codebase. Support two participants and the chain's native asset within
  the state-size limits established during feasibility.

- Reuse Head logic, networking, and persistence where their assumptions hold.

- Adapt chain observation, addresses, values, fees, signing, and transaction
  construction to the selected network.

- Implement a restricted ledger and real settlement contracts.

- Support opening and funding a Head, transacting off chain, closing, contesting
  outdated snapshots, and settling funds. Ownership and conditional-payment
  outputs must be enforceable on the backing chain.

- Keep one codebase and Cardano regression coverage. Update models and tests
  when shared protocol assumptions change.

## Testnet swap workflow

- Provide scripts demonstrating funding, a native-asset/ADA swap, refunds,
  and settlement using testnet accounts. H1 implements signing and transaction
  construction on the new chain; H3 provides the shared Cardano client.

- A user funds the new-chain Head and requests a quote for a swap into ADA.

- One liquidity provider holds inventory in both Heads.

- Link the payments with hash time-locked contracts that use the same secret.
  Claims use the secret; unclaimed funds have a refund path after that leg's
  deadline. Assets settle on their own chains, without wrapped tokens.

- Show amounts, fees, expiry, and recovery conditions before signing.

- Reuse the [Hydra router](https://github.com/cardano-scaling/hydra-lightning-router),
  [HTLC validator](https://github.com/cardano-scaling/htlc), and
  [invoice format](https://github.com/cardano-scaling/hydra-invoices) where compatible.

## Limits and checks

- Run the pilot for four consecutive weeks on public testnets. Additional
  chains, assets, and swaps through multiple intermediaries remain later work.

- Test recovery if either Head stops signing during a swap, including after the
  secret is revealed. Show how claims and refunds can be enforced on each
  underlying chain. Set swap deadlines and the latest safe time to reveal the
  secret to allow for Head closure, contestation, settlement, and chain
  confirmation times.

- Recovery depends on an honest participant in each Head having the required
  state, keys, monitoring, and fee reserves. Document assumptions about chain
  availability; finite deadlines cannot cover an unbounded outage.

- During the pilot, measure transaction fees, liquidity requirements, operator
  running costs, and withdrawal times. Use the results to check the feasibility
  estimates against the demonstrated application flow.
