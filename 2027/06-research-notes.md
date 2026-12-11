# Source notes

[Proposal](README.md) · [Evidence and context](detail/evidence-and-context.md)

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
  is a starting point. Recognition and transaction signing need separate work.
- **Delegation:** [existing demo](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/delegated-demo/README.md)
  lets external users fund, transact, and withdraw with their own keys.
  The proposed addition is a reusable, tested client and wallet workflow.
- **Trust model:** [delegated topology](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/topologies/delegated-head/index.md)
  separates spending keys from operator keys. Progress and dispute handling
  still depend on operators.
