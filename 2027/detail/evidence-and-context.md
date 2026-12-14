# Evidence and context

[Source summary](../06-research-notes.md) · [Detail index](README.md)

Baseline: 11 December 2026. Treat reported results as evidence for their stated
version and workload, not as forecasts for the proposed application.

## Prior Hydra delivery

- The [2026 programme](https://dreptalk.com/t/io-hydra-d4acd6c7/) covered
  performance, operations, ecosystem support, and maintenance/developer experience.
  The tracker marks those four areas done as of 30 November 2026.
- The [outcome and close-out report](https://cardano-scaling.github.io/hydra-updates/deliverables/kpi/)
  is marked not started and due 30 January 2027. Its TVL, active-user, and transaction
  measurements remain a 2026 obligation. Refresh the
  [renewal scorecard](../README.md#building-on-2026-delivery) before submission;
  use the report as baseline evidence when available.
- The 2026 tracker records a ten-fold end-to-end throughput improvement and a
  Blockfrost-backed testnet lifecycle reduced from over an hour to about 13.5 minutes.
  Keep the workload and backend context when citing these figures.
  [Delivery tracker](https://cardano-scaling.github.io/hydra-updates/).
- The protocol refactoring, browser playground, delegated demonstration, and
  existing client libraries are starting points for the proposal.
  [Playground](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/dev/head-playground-runtime.mdx),
  [delegated demo](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/delegated-demo/README.md),
  [clients](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/clients.md).
- Delivery records support execution capability. They do not establish paid adoption.
- The [2027 additions](../README.md#building-on-2026-delivery) build on existing
  demonstrations, libraries, and contracts. Shipped work and the outstanding 2026
  close-out are excluded from new feature delivery; maintenance covers the new period.

## Masumi

- Its preprod report gives a 37.7 ms median and 99.81% transaction-fee reduction
  over 10,200 L2 transactions. The comparison amortises Head lifecycle fees
  against an L1 escrow lock; it excludes hosting and complete service-task costs.
  [Milestone report](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-l2-milestone4-report.md).
- The same report documents withdrawal and escrow-reconciliation problems.
  Raw transaction throughput does not establish reliable completion of the escrow workflow.
- Its mainnet supplement lists 50 deposit and withdrawal records from operator
  API exports. Those statuses were not independently checked on chain for that
  update. They do not establish repeat paid use or complete Head histories.
  [Mainnet supplement](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-l2-milestone4-report.md#appendix-b-mainnet-settlement-supplement-2026-09-26).
- Check the current status of reported issues and assessment coverage before reuse.
  [Benchmark report](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-l2-benchmark-report.md),
  [security assessment](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/audits/Hydra-Integration-Security-Assessment-October-2026.pdf).

## Position in Cardano scaling

| Project | Published focus | Relevance |
| --- | --- | --- |
| [Leios](https://github.com/cardano-foundation/CIPs/blob/master/CIP-0164/README.md) | More L1 throughput | Hydra can still serve repeated interactions with separate confirmation and settlement |
| [Hydrozoa](https://github.com/cardano-hydrozoa/hydrozoa) | Multi-party state channels | Compare operating experience and seek compatible interfaces |
| [Midgard](https://github.com/Anastasia-Labs/midgard) | Optimistic rollup | A different L2 design; compare its documented tradeoffs |

- These are context, not delivery dependencies or confirmed partnerships.
- Use the [Layer 2 working group](https://github.com/cardano-scaling/wg-layer2)
  to share findings and discuss compatibility.

## Evidence still needed

- A measured chain choice, affordable recovery, and a credible port estimate.
- A recurring task and a service the team can implement for H2's PoC, with
  evaluation requirements defined by M2. Provider collaboration is optional.
- An H3 ledger trust assessment identifying what users can verify, which
  differences from L1 matter, and what depends on operator behaviour.
- Research on users' intended spending and deposits across Heads, a metadata
  design that fits the explorer, and evidence that users understand their powers
  and dependencies.
- An initial H4/H5 wallet specification and PoC plan by M2, followed by a runnable
  implementation and evaluation that inform revisions. Include the interaction
  with Head discovery, wallet-initiated deposits, and what is needed to find
  existing funds after restoration. The core team owns delivery; wallet-team
  feedback and implementation contributions are optional.
- Complete task costs, recovery results, and feedback on the usefulness of the PoC.
