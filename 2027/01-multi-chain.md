# H1 — Multi-chain Hydra

[Proposal](README.md) · [Delivery plan](05-delivery-plan.md)

## Outcome and value

Deliver a Hydra Head backed by one additional L1, then connect it to a
Cardano-backed Head through an asset swap. The funded outcome includes the node
integration, settlement contracts, user entry path, and recovery tests.

The full Head implementation serves two purposes. Applications on the additional
network can use Hydra for repeated transactions, and users can exchange that
network's native asset for ADA through a common set of tools.

This matters for four reasons:

- **Native assets on their own chains.** Linked hash locks allow the exchange
  to complete or refund within the stated timing assumptions, without issuing
  wrapped tokens. Funds remain locked in the Head contracts until settlement,
  subject to each Head's security assumptions.
- **Fast on both sides.** Once both Heads are funded and their participants are
  responsive, the exchange can complete inside the Heads without waiting for
  blocks. Repeat users and the liquidity provider spread entry and exit fees
  over several exchanges.
- **A route into Cardano.** Users and liquidity on the other network gain a
  direct path to Cardano assets and applications.
- **Cardano technology on another chain.** A peer-reviewed, formally specified
  protocol becomes multi-chain infrastructure. Separating the chain layer also
  lowers the cost of any later chain.

A direct swap between a Cardano Head and an ordinary contract on the other chain
is a useful comparison. It may be cheaper for occasional exchanges. The full
port adds a transaction environment on the other side and can spread entry and
exit costs over repeated use. The month-2 design report will compare these
costs and record the expected workload. The delivery commitment remains a Head
on another chain.

## First user journey

Alice connects a wallet on the selected network, funds a Head, and requests a
quote to exchange its native asset for ADA. A liquidity provider supplies ADA
from a Cardano Head. Alice receives it at a Cardano address she controls and
can use it in the Head or withdraw it to L1.

There are two separate Heads, each backed by its own chain. The provider holds
inventory on both sides. Linked hash time-locked contracts (HTLCs) make each
payment conditional on the same secret and provide refunds after their
deadlines. Assets remain on their original chains.

```mermaid
flowchart TB
    User["User: target-chain wallet and Cardano receiving address"]
    User --> B["Head on the additional chain"]
    B <-->|"Conditional swap"| A["Head on Cardano"]
    B <-->|"Funding and settlement"| LB["Additional L1"]
    A <-->|"Funding and settlement"| LA["Cardano L1"]
    LP["Liquidity provider: inventory on both sides"] --- B
    LP --- A
    A --> Receive["ADA available to the user"]
```

The quote shows both amounts, fees, expiry, and recovery conditions. Report
liquidity requirements and rebalancing costs alongside transaction fees. A
testnet liquidity provider proves the mechanism; commercial liquidity is a
separate adoption dependency.

The route could later let an agent fund a Cardano service from another network.
That integration must bind the service request to the quote, asset, recipient,
and confirmed payment. Knowledge of an HTLC secret alone does not establish
that the service has been paid. H2's initial x402 flow does not require HTLCs.
Masumi's separate Cardano and EVM payment support makes it a useful design
reference; interest in a cross-chain Hydra route remains to be established.
The combination is optional and follows the base deliveries.
[Masumi EVM payment rail](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/x402.md).

## Chain choice and early evidence

Begin with an Ethereum L1 implementation study and compare Ergo. Select one
chain by month 2 using measured verification cost, enforceable recovery,
implementation effort, wallet support, and access to a technical collaborator.

| Candidate or route | Relevance | Treatment |
| --- | --- | --- |
| Ethereum L1 | Established contract tooling; tests Hydra against an account-based settlement system | First executable verification and escrow experiment |
| Ergo | Its extended UTxO model offers a useful comparison for output and settlement rules | Compare design and cost; alternative implementation candidate |
| Bitcoin / Lightning | Relevant to asset exchange with Cardano. Hydra's current snapshot and commitment verification cannot be ported unchanged; a Bitcoin settlement design or Lightning route would require separate work | Discuss as an alternative swap route; excluded from this programme's implementation |
| Midnight, partner chains, or EVM L2s | Could provide later settlement targets, each with different capabilities and trust assumptions | Record concrete collaborator proposals; commit to only one additional L1 |

The existing [Hydra lightning router](https://github.com/cardano-scaling/hydra-lightning-router)
routes ADA and native-token payments between two Cardano Heads through an
intermediary. It uses an [HTLC validator](https://github.com/cardano-scaling/htlc)
and an [invoice format](https://github.com/cardano-scaling/hydra-invoices), and
tests refunds after the deadline. Reuse that work after checking compatibility
with the supported Hydra release.

Ethereum's BLS12-381 precompiles arrived with Pectra in May 2025. They are relevant
to commitment verification, but they do not verify Hydra's current Ed25519
snapshot signatures. The separate Ed25519 precompile proposal remains stagnant.
Benchmark the complete verification path at the intended party and output counts,
including close and contest transactions.
[EIP-2537](https://eips.ethereum.org/EIPS/eip-2537),
[Pectra activation](https://ethereum.org/en/roadmap/pectra/),
[EIP-665](https://eips.ethereum.org/EIPS/eip-665).

If a different signature scheme is necessary, include its protocol, key handling,
review, and maintenance costs in the chain decision. Similarity between Ergo's
ledger model and Cardano's also needs testing; it does not make their scripts
interchangeable.
[Ergo model](https://docs.ergoplatform.com/dev/protocol/eutxo/).

The month-2 evidence comprises:

- An executable verification and escrow experiment, with transaction size and
  fee measurements for normal settlement and disputed settlement.
- A restricted ledger design, key mapping, maximum supported state size, and
  rules for funding, closure, and HTLC payouts.
- One concrete user workflow and asset pair, an estimate of liquidity needs,
  and the status of application, liquidity, and technical collaborators.
- A reviewed recovery argument, remaining-work estimate, and projected cost of
  maintaining the backend after 2027.

The cost and recovery limits are agreed before implementation. If the first
candidate fails, assess the alternative within the same work allocation. If
neither fits, report the blocked commitment and seek an explicit revision to
scope or funding.

## Scope for a three-engineer team

H1 has **8.25 engineer-months** over the nine-month programme. The initial release
supports two Head participants, the target chain's native asset, and a bounded
set of ownership and HTLC outputs.
The cross-chain route uses that asset and ADA, one configured intermediary,
and one hop. Deliver one reproducible testnet route with a minimal browser entry
flow; quote aggregation, automated liquidity management, and an operator
dashboard are outside this allocation. Reuse H3's Cardano client and wallet work.

The required lifecycle is open, fund, transact, close, contest, and settle.
Users fund the new Head at the start of a session and can recover their balances
through closure. Depositing again or withdrawing while the new Head remains open
is an extension beyond this release. The existing Cardano backend retains its
supported features.

The Head logic is generic over its transaction type, and a simplified ledger
exercises it in tests and the browser playground. That provides useful protocol
code to reuse. The playground substitutes symbolic cryptography and simulates
the chain and network; it does not exercise real settlement contracts or durable
node operation. The port therefore still needs chain integration, a restricted
ledger, contracts, cryptographic verification, and recovery tests. The month-2
experiments test whether that work fits the 8.25 engineer-month allocation.
The estimate must cover the complete lifecycle and review fixes; a shorter
programme does not remove the settlement or recovery requirements.
[Simple ledger](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/hydra-node/src/Hydra/Ledger/Simple.hs),
[playground runtime](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/dev/head-playground-runtime.mdx).

The target is a shared Hydra release with selectable chain support. Separate
node processes run the two Heads. The current chain interface contains Cardano
parameters, addresses, and values, so the work includes separating chain-specific
code from reusable protocol code.
[Current interface](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/hydra-node/src/Hydra/Chain.hs).

Reuse networking, persistence, and Head logic where their assumptions hold.
Isolate chain observation, rollback handling, transaction construction, fee
calculation, and settlement encoding. Keep the Cardano backend in the regression
tests. A permanently divergent fork would undermine the maintenance case.

The port must define:

| Area | Required design |
| --- | --- |
| Backing and assets | Exact integer units, conserved deposits, and rejection of unsupported assets or output types |
| User authority | A clear relation between the native L1 wallet, any separate Head spending key, and the eventual payout address |
| Operator authority | Snapshot signing keys, party membership, and a versioned signature scheme |
| Signed state | Binding to chain, Head, version, snapshot number, and pending state changes; replay tests across Heads and chains |
| Commitments | Exact encoding, verification parameters, and any trusted setup assumptions |
| Settlement | An enforceable L1 payout for every supported output; HTLC conditions survive closure and remain claimable or refundable |
| Observation | Explicit confirmation and rollback rules; restart reconciliation from durable records |

Arbitrary Plutus contracts, token wrapping, additional assets, and multi-hop
routing are beyond the initial implementation.

## Wallet entry is part of H1

The public-testnet route includes a browser flow from the selected network's
wallet through funding, exchange, and settlement. If the Head needs a separate
spending key, the application must explain its purpose, create it under user
control, and provide a recovery procedure. Exporting private keys to a command
line is insufficient for acceptance.

A user receiving ADA supplies a Cardano address and connects the supported
Cardano wallet where signing is required. The month-2 design settles this
two-wallet journey and the authority each wallet grants. H1 funds the target-chain
integration; H3 supplies the Cardano wallet work and reviews the shared experience.

## Schedule and acceptance

| Period | Delivery | Evidence |
| --- | --- | --- |
| M1–2 | Chain selection and restricted protocol design | Executable experiments, costs, recovery argument, wallet flow, and work estimate |
| M3–5 | Node-driven Head lifecycle on a local development network | Two participants fund, transact, close, contest an old state, and settle; restart and rollback tests |
| M5–7 | HTLC settlement, cross-chain coordination, and wallet entry; independent review in M6–7 | Successful swaps and failure tests, browser journey, review findings and fixes |
| M8–9 | Reviewed public-testnet release and at least four consecutive weeks of observation | Reproducible deployment, swap/refund records, recovery drills, costs, and maintenance or closure evidence |

The nine-month plan limits public-testnet observation to four weeks of required
evidence. Complete the review and blocking fixes by M7, and begin the pilot in
M8 with time reserved for recovery and closure by M9. Longer observation and
additional routes require follow-on capacity. Report any missed observation
target explicitly if implementation or review takes longer.

Choose a supported public testnet when the implementation is ready. Testnet
availability and lifecycle must be checked then.
[Ethereum network guidance](https://ethereum.org/developers/docs/networks/).

## Recovery requirements

A lock is usable only after confirmation under the selected Head and L1 rules.
Specify a common hash function and secret encoding, and map deadlines to each
chain's time rules. Validate the asset, amount, beneficiary, secret hash, chain,
and expiry before accepting either leg.

The longer timeout must allow the other leg to resolve and still leave time
for both Head dispute paths, settlement, L1 inclusion, monitoring, and the final
claim. Set a latest safe secret-disclosure time as well. Include contest
extensions and rollback assumptions. Finite deadlines cannot cover an
unbounded L1 outage.

Earlier interoperability work includes dispute resolution that brings outputs
together on one L1. That step cannot be reused unchanged across independent
chains.
[Interoperability findings](https://cardano-scaling.github.io/eutxo-l2-interop/close-out/index.html),
[dispute design](https://cardano-scaling.github.io/eutxo-l2-interop/ms4/index.html).

| Failure | Required result |
| --- | --- |
| Matching lock never appears or a quote expires | Keep the secret private; refund the funded leg after its deadline |
| A participant stops signing, including immediately after secret disclosure | Recover the Head and enforce the corresponding claim or refund within the stated timing assumptions |
| An old snapshot is submitted | An equipped honest participant contests it and preserves the relevant conditional output |
| A chain rolls back funding or settlement | Reconcile, suspend unsafe continuation, and account for each unit of backing once |
| A coordinator restarts or receives the same request twice | Resume from recorded evidence without creating another swap |
| Inventory runs out | Reject or re-quote before locking the user's funds |
| A proof, recipient, chain identifier, or deadline is substituted | Reject the operation |

Each Head needs an honest participant with the keys, state, monitoring, fee
reserves, and chain access to act during a dispute. All participants are needed
for normal progress. State these assumptions for each Head separately and
publish cooperative and disputed withdrawal times.

Update the specification, Agda model, and agreement tests wherever shared
HeadLogic or its assumptions change. Independent review covers contracts,
signature and proof encoding, node integration, and timeout composition.
Resolve blocking findings before the public pilot.

Report swap and refund completion, normal latency, observed recovery time,
L1 fees, committed inventory, and operator resources. Keep fault tests separate
from ordinary public-testnet observations.
