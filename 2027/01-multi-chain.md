# H1 - Multi-chain Hydra

[Proposal](README.md) ; [Delivery plan](05-delivery-plan.md) ; [Design detail](detail/multi-chain.md)

## Summary

Explore running Hydra on a second blockchain and connecting it to Cardano
through swaps between that chain's native asset and ADA. If feasibility passes,
implement the new-chain Head and swap route in the shared hydra-node codebase.
Heads handle repeated transactions off chain, with each asset settling on its
own blockchain without wrapped tokens. Test whether this creates a useful
route into Cardano compared with a direct swap.

## Feasibility (M2)

- Assess a concrete route into Cardano. Compare the selected workload with a
  direct cross-chain swap, including fees, locked liquidity, hosting, and exit costs.

- Prototype the critical operations of a Hydra Head contract on the new
  network: verifying signed snapshots, closing the Head, contesting old
  snapshots, and settling funds. Publish tests measuring transaction costs and
  supported state sizes, and document the conditions needed to recover funds
  if an operator stalls or a swap fails.

- Describe an application flow with repeated transactions in the new Head
  and swaps into ADA. Estimate whether, and at what transaction volume, it
  becomes cheaper than direct swaps after including Head setup and operating
  costs.

## Deliver if feasibility passes

- Implement a Hydra Head on one additional L1 blockchain, adding its node
  integration and settlement contracts to the shared Hydra codebase. Support
  two participants and the chain's native asset, within the state-size limits
  established during feasibility.

- Support opening and funding a Head, transacting off chain, and closing it
  to settle funds on the new network, including contesting outdated snapshots.

- Implement a swap route between the new chain's native asset and ADA using
  one liquidity provider. Use conditional payments with refund paths if the
  swap expires. Each asset settles on its own chain, without wrapped tokens.

- Provide a scripted testnet demonstration of funding, swapping, refunds,
  and settlement. H1 implements signing and transaction construction for the
  new chain; H3 provides the shared client for the Cardano side.

- Reuse existing Head logic and routing components where they support the
  selected chain and swap design.

## Limits and checks

- Run the pilot for four consecutive weeks on public testnets. Additional
  chains, assets, and swaps routed through multiple intermediaries are reserved
  for later work.

- Set swap deadlines to allow enough time for disputes and settlement
  on both chains.

- Review the contracts and recovery procedures before starting the pilot.
  Measure transaction fees, required liquidity, operator running costs,
  and how long it takes to withdraw funds.
