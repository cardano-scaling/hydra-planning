# Research notes and source baseline

[Proposal](README.md) · [Delivery plan](05-delivery-plan.md)

Sources checked on **11 December 2026**. Milestones, effort allocations, and
usage targets are proposed commitments; the sources below establish the current
technical starting point.

## Existing Hydra work

| Component | Baseline | Implication |
| --- | --- | --- |
| Hydra release | [2.5.0, published 4 December 2026](https://github.com/cardano-scaling/hydra/releases/tag/2.5.0) | Use the supported release as the starting point; existing improvements are prior delivery |
| Implementation inspected | [Commit 168acbf](https://github.com/cardano-scaling/hydra/tree/168acbf347ab68138897a26c64be81a442e536ef), 9 December 2026 | Pins the code references used in this proposal |
| Adapter | [Commit f23946d](https://github.com/cardano-scaling/hydra-adapter/commit/f23946d651d2ccb16664aeb371e4260c4d00e9d9), 10 December 2026 | Public API supports discovery and Head state; payment operations and durable tasks remain delivery work |
| Wallet recognition | [CIPs PR #1254](https://github.com/cardano-foundation/CIPs/pull/1254), open and unmerged; draft head e478b64 | Advance the existing draft and implementation; an accepted standard is an external outcome |
| Delegated Head demonstration | [Demo at commit 168acbf](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/delegated-demo/README.md) | External users retain spending keys while operators run the Head; H3 turns the demonstration into a reusable client workflow shared with H2 |
| 2026 programme | [Public delivery tracker](https://cardano-scaling.github.io/hydra-updates/) | The Q3–Q4 tracker records nine milestones due by November as delivered on time; the KPI milestone is due on 30 January 2027. Delivery dates do not establish user adoption |
| Masumi payment service | [Commit bb09ec7](https://github.com/masumi-network/masumi-payment-service/tree/bb09ec7273c2f558e0a22dd92383b13786a63925), 9 December 2026 | Existing agent-to-agent payments in two-party Hydra Heads; baseline for H2 |

Pin the supported code and protocol versions when implementation begins.
Standards and public branch links can change during the funding period.

## Multi-chain findings

| Finding | Primary source | Consequence |
| --- | --- | --- |
| The current router links Hydra Heads | [Router repository](https://github.com/cardano-scaling/hydra-lightning-router) | Reuse HTLC concepts; a second settlement chain and Bitcoin Lightning support are separate implementations |
| An earlier dispute design resolves outputs together on Cardano L1 | [Interoperability milestone 4](https://cardano-scaling.github.io/eutxo-l2-interop/ms4/index.html), [close-out](https://cardano-scaling.github.io/eutxo-l2-interop/close-out/index.html) | Establish a new cross-chain recovery argument |
| The chain interface includes Cardano-specific types | [Chain module](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/hydra-node/src/Hydra/Chain.hs) | Budget for node refactoring and a restricted target-chain ledger, as well as contracts |
| The Head logic runs with a simplified ledger in tests and the browser playground | [Simple ledger](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/hydra-node/src/Hydra/Ledger/Simple.hs), [playground runtime](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/dev/head-playground-runtime.mdx) | Protocol code can be reused, but symbolic cryptography and simulated chain/network behaviour leave real settlement and node integration to implement and estimate |
| Cardano Head contracts verify Ed25519 snapshot signatures on-chain | [Head validator](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/hydra-plutus/src/Hydra/Contract/Head.hs#L961) | The target chain must verify the same signatures affordably, or use a reviewed alternative scheme |
| Ethereum activated Pectra in May 2025, including BLS12-381 operations | [Pectra](https://ethereum.org/en/roadmap/pectra/), [EIP-2537](https://eips.ethereum.org/EIPS/eip-2537) | Test exact commitment compatibility and cost |
| The Ed25519 precompile proposal is stagnant | [EIP-665](https://eips.ethereum.org/EIPS/eip-665) | Existing snapshot signatures need a separate cost assessment; BLS precompiles do not solve that problem |
| Ergo has an extended UTxO model | [Ergo documentation](https://docs.ergoplatform.com/dev/protocol/eutxo/) | Useful comparison candidate, with its own scripts and settlement rules |

The additional-chain selection is an engineering decision to make after
experiments. No completed benchmark establishes that Ethereum or Ergo is the
best target. Bitcoin, Midnight, partner chains, and EVM L2s remain possible
future routes, without implementation or partnership claims in this proposal.

## Application and wallet findings

The adapter README describes a same-Head token swap with human signatures. The
2027 plan instead develops repeated paid-service requests with bounded authority.
This requires new payment, signing, and recovery work.
[Pinned README](https://github.com/cardano-scaling/hydra-adapter/blob/f23946d651d2ccb16664aeb371e4260c4d00e9d9/README.md),
[pinned API](https://github.com/cardano-scaling/hydra-adapter/blob/f23946d651d2ccb16664aeb371e4260c4d00e9d9/docs/api.md).

**Masumi's evidence.** Its September 2026 milestone report gives a 37.7 ms
preprod median and 99.81% transaction-fee reduction over 10,200 L2 transactions.
The cost comparison amortises Head lifecycle fees against an L1 escrow lock;
it excludes hosting and the cost of completing a service task. The report also
documents escrow-reconciliation failures during testing.

Its mainnet supplement lists 50 deposit and withdrawal records from operator
API exports, explicitly without independent on-chain verification for that
update. These records support implementation and operating experience; they do
not establish repeat paid use. The separate benchmark report distinguishes raw
ADA transfers from the more involved escrow workflow. Reproduce the selected
application workload before claiming equivalent costs or performance.

Masumi also publishes an operations guide and an integration security assessment,
and its software supports EVM payments through x402. Check the assessment's
coverage and the status of reported issues before reusing the implementation.
[Milestone report](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-l2-milestone4-report.md),
[benchmark report](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-l2-benchmark-report.md),
[operations guide](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-operations.md),
[security assessment](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/audits/Hydra-Integration-Security-Assessment-October-2026.pdf),
[EVM payment rail](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/x402.md).

**Agent-payment standards.** A2A supplies agent communication, and the A2A x402
extension carries x402 payments over it. The x402 Cardano `exact` scheme targets
L1 and includes direct, Masumi escrow, and script payments. Its facilitator
checks L1 state and confirmation policy. H2 therefore needs an explicit Hydra
settlement option, including Head identity and verifiable confirmation evidence.
For Masumi escrow, the x402 scheme covers the initial lock; service completion,
release, refund, and dispute handling have their own lifecycle.

x402 also defines deferred settlement, and its Lightning scheme verifies a
preimage against an authenticated invoice. Neither supplies a ready-made Hydra
payment proof. MPP's sessions and AP2's authorisation model are relevant design
references; implementing them is outside H2's one x402 payment path.
[A2A](https://a2a-protocol.org/latest/specification/),
[A2A x402 extension](https://github.com/google-agentic-commerce/a2a-x402),
[x402](https://docs.x402.org/introduction),
[x402 Cardano scheme](https://github.com/coinbase/x402/blob/0e6e8c55d86b4f14234fb6e49a4052074fb93e57/specs/schemes/exact/scheme_exact_cardano.md),
[x402 batch settlement](https://github.com/coinbase/x402/blob/0e6e8c55d86b4f14234fb6e49a4052074fb93e57/specs/schemes/batch-settlement/scheme_batch_settlement.md),
[x402 Lightning scheme](https://github.com/coinbase/x402/blob/0e6e8c55d86b4f14234fb6e49a4052074fb93e57/specs/schemes/exact/scheme_exact_lnbtc.md),
[MPP specifications](https://github.com/tempoxyz/mpp-specs),
[AP2](https://ap2-protocol.org/).

Hydra has an older pay-per-use design and existing client libraries. Reuse these
as inputs, while testing their behaviour against the supported release.
[Pay-per-use design](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/use-cases/payments/pay-per-use-api/index.md),
[client libraries](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/clients.md).

The reported wallet problem and recognition proposal provide evidence of a real
integration gap. The draft uses Hydra 2.3.0 as its baseline. Update it against
the selected deployment and test recognition separately from signing.
[Issue #2818](https://github.com/cardano-scaling/hydra/issues/2818),
[pinned recognition draft](https://github.com/skoniog/CIPs/blob/e478b64544f8b116601b3562e1b5309eb9728527/CIP-hydra-head-utxo-recognition/README.md),
[CIP-30](https://cips.cardano.org/cip/CIP-0030).

A signed state can be authentic but old. Evidence for one output can be valid
while other outputs are omitted. H3 therefore requires explicit treatment of
freshness and completeness. These are implementation requirements, rather than
claims of an exploit in a released wallet integration.

**Delegated client baseline.** The existing devnet demonstration has three
operators and two external users. Its scripted path exercises funding, an L2
transfer, and withdrawal; users sign their own transactions while operators
sign snapshots. This establishes a starting implementation, not released
wallet support or evidence of reliable operation under client and operator
failures.
[Pinned delegated demo](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/delegated-demo/README.md).

The nine-month proposal adds a shared client interface, verification and
reconnection rules, wallet integration, and explicit failure acceptance. H3
owns that deliverable; H2 supplies the policy-controlled payment use case.
Delegating Head operation and authorising an agent to spend are separate
decisions. Client disconnection can leave other users unaffected, while a
missing operator snapshot signature still stops normal progress.
[Delegated topology](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/topologies/delegated-head/index.md).

## Protocol and operating limits

**Confirmation and progress.** All Head participants sign a confirmed snapshot.
Recovery depends on the protocol assumptions and an equipped honest participant.
A non-signing participant can stop normal progress. State these conditions
separately for each Head on a cross-chain route.
[Protocol overview](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/protocol-overview.md).

**User and operator keys.** In the delegated topology, users control spending
keys while operators hold snapshot-signing authority. Giving clients remote
control of snapshot keys is a different arrangement requiring additional
infrastructure.
[Delegated topology](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/topologies/delegated-head/index.md),
[managed topology](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/topologies/managed/index.mdx).

**Deposits and recovery.** Incremental deposits become spendable through the
supported finalisation process. Rollbacks and already-signed state affect
recovery; an expiry by itself is insufficient evidence to refund.
[Deposit documentation](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/how-to/incremental-commit.md).

**Formal assurance.** The Agda work distinguishes abstract model proofs from
implementation agreement tests. A new ledger, verifier, or contract needs its
own coverage and review.
[Agda documentation](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/dev/agda.md).

**Capacity.** The inspected known-issues page still states 4,095 outputs, while
Hydra 2.5.0 and the implementation parameters give 32,767. Use versioned release
and implementation evidence when setting limits. The new-chain release has a
separate measured state-size limit.
[2.5.0 release](https://github.com/cardano-scaling/hydra/releases/tag/2.5.0),
[parameters](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/hydra-plutus/src/Hydra/Contract/KZGParameters.hs).

## Place in Cardano's scaling work

| Project | Published focus | Relevance to this proposal |
| --- | --- | --- |
| [Leios](https://github.com/cardano-foundation/CIPs/blob/master/CIP-0164/README.md) | Increased L1 transaction throughput; the inspected CIP is proposed | Improves a different part of the system from repeated transactions inside a Head; no deployment date is assumed |
| [Hydrozoa](https://github.com/cardano-hydrozoa/hydrozoa) | Multi-party state channels for Cardano | Relevant comparison for operating experience and shared interfaces |
| [Midgard](https://github.com/Anastasia-Labs/midgard) | Optimistic rollup for Cardano | A different L2 design; compare documented tradeoffs without borrowing its guarantees |

These projects are context, rather than dependencies of the nine-month plan.
Use the [Layer 2 working group](https://github.com/cardano-scaling/wg-layer2) to
share findings and discuss interoperability.

## Evidence still needed

The first two months must establish the target-chain costs and recovery bounds,
a real recurring service task, wallet and application participation, and the
remaining implementation effort. Baseline existing Hydra use and integration
problems before reporting growth.

The nine-month allocations are planning estimates. Validate the restricted
second-chain implementation within 8.25 engineer-months, H2 within 4.5, and the
combined wallet and delegated client work within H3's 4.5. Independent review
and blocking fixes must complete by M7 for the planned M8 trial starts. Four
weeks of cross-chain testnet evidence and six weeks of paid application use
provide limited observation; report their duration alongside any findings.

The mainnet trial then tests repeated use and economics. A public-testnet port,
a published standard, or a transaction count alone cannot answer whether an
application has paying users or can cover its running costs.

The delivery record is supported by the dated items in the tracker:
[performance](https://cardano-scaling.github.io/hydra-updates/deliverables/perf/),
[operations](https://cardano-scaling.github.io/hydra-updates/deliverables/operations/),
[ecosystem support](https://cardano-scaling.github.io/hydra-updates/deliverables/ecosystem/),
and [maintenance](https://cardano-scaling.github.io/hydra-updates/deliverables/maintenance/).
This covers the tracked Q3–Q4 commitments, rather than an independent audit of
all Hydra work during 2026.

## Short glossary

| Term | Meaning here |
| --- | --- |
| Head | A shared off-chain transaction environment whose resulting state can settle on a backing blockchain |
| L1 / L2 | The settlement blockchain / an environment that processes transactions using it for settlement |
| UTxO | An unspent transaction output: a unit of ledger state available to spend |
| Snapshot | State agreed and signed by the Head's participants |
| Transaction client | A wallet or application that signs and submits transactions under the user's spending authority without operating a Head node |
| Delegated Head | A topology in which operators run the Head and sign snapshots while clients retain spending authority and rely on operators for progress and dispute handling |
| HTLC | A conditional payment claimable with a secret, with a refund path after a deadline |
| CIP | Cardano Improvement Proposal |
| A2A | Agent-to-Agent communication protocol |
| x402 | An open standard for paying for HTTP resources, used by agents; a server answers with HTTP 402 and payment terms |
| Engineer-month | One engineer's allocated time for one month |
