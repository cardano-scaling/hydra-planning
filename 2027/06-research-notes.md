# Source notes

[Proposal](README.md) ; [Evidence and context](detail/evidence-and-context.md)

Baseline: 11 December 2026. Recheck versions before implementation.
Cited projects provide evidence of existing work; these references imply no
commitment to participate in this programme.

- **Hydra:** [release 2.5.0](https://github.com/cardano-scaling/hydra/releases/tag/2.5.0),
  [inspected code](https://github.com/cardano-scaling/hydra/tree/168acbf347ab68138897a26c64be81a442e536ef),
  and [2026 delivery tracker](https://cardano-scaling.github.io/hydra-updates/).
- **Porting:** [Head playground](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/dev/head-playground-runtime.mdx)
  demonstrates reusable logic. Real chain integration and settlement remain work.
- **Routing:** [existing router](https://github.com/cardano-scaling/hydra-lightning-router)
  connects Cardano Heads. Cross-chain recovery needs a new design.
- **Agent payments:** [Masumi report](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-l2-milestone4-report.md)
  documents an existing integration. It does not establish repeat paid demand.
- **Adapter:** [pinned API](https://github.com/cardano-scaling/hydra-adapter/blob/f23946d651d2ccb16664aeb371e4260c4d00e9d9/docs/api.md)
  exposes discovery and Head state. Public payment operations remain work.
- **x402:** [Cardano scheme](https://github.com/coinbase/x402/blob/0e6e8c55d86b4f14234fb6e49a4052074fb93e57/specs/schemes/exact/scheme_exact_cardano.md)
  targets L1. Hydra needs distinct Head identity and confirmation evidence.
- **Wallets:** [recognition draft](https://github.com/skoniog/CIPs/blob/e478b64544f8b116601b3562e1b5309eb9728527/CIP-hydra-head-utxo-recognition/README.md)
  is a starting point for H4/H5's tentative specification and working PoC.
  Recognition and transaction signing need separate work, using H3's shared
  client and verification code.
- **Delegation:** [existing demo](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/delegated-demo/README.md)
  lets external users fund, transact, and withdraw with their own keys.
  H3 adds discovery based on intended spending, a ledger trust assessment,
  operator information, and an evaluated journey across multiple Head balances.
- **Discovery:** [Hydra explorer](https://github.com/cardano-scaling/hydra-explorer)
  aggregates chain observations; its [client API](https://github.com/cardano-scaling/hydra-explorer/blob/master/api/client-api.yaml)
  exposes Head state and participant information. H3 adds opt-in service listings,
  authenticated operator metadata, and a flow from intended spending to
  deposits and payments through the reference client.
- **Ledger trust:** [configuration guidance](https://hydra.family/head-protocol/docs/configuration)
  describes supported differences from L1 and settlement constraints. The
  [Head validator](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/hydra-plutus/src/Hydra/Contract/Head.hs)
  checks the settlement protocol, not every off-chain transaction's ledger
  validation. H3 investigates evidence of rule enforcement and the effects of
  deviations on users' authority and ability to recover funds.
- **Trust model:** [delegated topology](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/topologies/delegated-head/index.md)
  separates spending keys from operator keys. Progress and dispute handling
  still depend on operators.

## Further research on agent payments

These topics are for later work, outside the funded H2 PoC and its acceptance criteria.

- Route agent payments between two Cardano Heads using the
  [existing router](https://github.com/cardano-scaling/hydra-lightning-router).
  This needs liquidity and application integration, but is independent of H1's
  additional-chain implementation.
- Explore x402 [batch settlement](https://github.com/coinbase/x402/blob/0e6e8c55d86b4f14234fb6e49a4052074fb93e57/specs/schemes/batch-settlement/scheme_batch_settlement.md)
  for deferred redemption, with a separate Hydra design.
- Consider [AP2 authorisation](https://ap2-protocol.org/) and
  [MPP sessions](https://github.com/tempoxyz/mpp-specs) as design references for
  future integrations.
- Explore combining cross-chain funding with an agent payment. Such a flow must
  bind the quote, recipient, and service request; possession of a swap secret alone
  is not payment evidence.
