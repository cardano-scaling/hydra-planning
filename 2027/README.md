# Hydra Proposal 2027

**Status: Draft**

*Multi-chain Hydra, agent payments, and delegated Head access from everyday wallets.*

Draft · 11 December 2026

| Funding scope | Proposal |
| --- | --- |
| Duration | 9 months, with a six-month progress review |
| Team | Three engineers |
| Capacity | 27 engineer-months, including maintenance and community work |
| Funding amount | Pending final costing; see the [budget](05-delivery-plan.md#capacity-and-budget) |

## What we propose

We propose nine months of work that takes Hydra beyond Cardano and makes it a
practical way for agents to pay for services. Hydra will run on one additional
blockchain and exchange assets with Cardano without issuing wrapped tokens.
On Cardano, an agent will buy a service repeatedly within a budget its user
approves once. Users will interact as transaction senders and signers through
a wallet or application, while operators run the Head. They will see their
funds, control spending, and follow withdrawal in a wallet they already use.

A Hydra Head is a shared transaction environment backed by a blockchain. Its
participants operate nodes, agree on transactions inside the Head, then settle
the resulting balances on the backing chain. Application users can hold spending
keys without joining that operator group. Each transaction is confirmed inside
the Head without waiting for blocks. L1 fees apply to opening, funding,
withdrawing, and closing, rather than to every transaction.

By the end of the programme, we aim to deliver:

- **Multi-chain Hydra:** a working Head on one additional layer-one blockchain
  (L1), with a reviewed public-testnet route for exchanging its native asset
  with ADA. Each asset stays on its own chain.
- **An agent payment application:** an agent buys a recurring service within a
  user-approved budget, using the open x402 payment standard, with receipts,
  spending controls, and recovery after interruptions. A partner runs a small
  Cardano mainnet trial with capped funds.
- **Delegated Head access:** a reusable client interface for funding, signing,
  submitting, verifying, and withdrawing without running a Head node. Users
  can disconnect while other clients continue transacting. H3 owns this
  shared deliverable, used by the wallet and H2's agent application.
- **A wallet integration:** users of an existing Cardano browser wallet can see
  their Head funds, approve spending, and follow withdrawals.
- **Continued core support:** maintained releases, reliable upgrade and recovery
  procedures, and practical help for independent developers.

The second-chain implementation is a central delivery of this proposal. The
agent application and Cardano wallet work proceed independently while that
implementation develops. Combining the cross-chain route with agent payments
is a later extension; the funded applications first work separately.

## Why this should help adoption

Hydra has become more capable, but applications still face several practical
barriers. Wallets can fail to recognise funds held inside a Head. Developers
must handle deposits, confirmations, retries, and recovery themselves. Users
from another network lack a supported Hydra route into Cardano.
[Reported wallet problem](https://github.com/cardano-scaling/hydra/issues/2818),
[current adapter API](https://github.com/cardano-scaling/hydra-adapter/blob/f23946d651d2ccb16664aeb371e4260c4d00e9d9/docs/api.md).

**Multi-chain Hydra broadens who can use the protocol.** A Head on another
network lets applications use Hydra there and exchange assets with a
Cardano-backed Head. The first route connects two funded pools through a
liquidity provider: a user exchanges the other network's native asset for ADA,
which can then be used in a Cardano application or withdrawn to a wallet.
Each asset remains on its own backing chain.

The investment in a full Head implementation gives developers repeated
transactions within that network, plus common Hydra tools and a route to
Cardano. A direct cross-chain swap alone would address only the exchange step.
The month-2 design report compares the costs of both approaches, so the route
and its pricing rest on measured costs, including the cost of maintaining the
new backend.

**Agent payments suit Hydra.** An agent completing a task may need many small
purchases of data or computation. Approving every purchase by hand breaks that
workflow, and paying on L1 for each one costs time and fees. The proposed
application lets the user approve a limited budget once, while a separate
signing component enforces the limits. We will measure completed tasks, costs,
and repeat use against the service's existing payment method and a Cardano L1
implementation.

**An existing integration gives us a concrete starting point.** Masumi has
implemented agent payments in two-party Hydra Heads. It publishes preprod test
results and reports mainnet deposits and withdrawals from its operators' API
records. This demonstrates implementation and operating experience; repeat
paid use remains something to measure. Its operations guide documents the
Head management, verification, monitoring, and recovery work an application
team needs.
[Masumi milestone report](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-l2-milestone4-report.md),
[Masumi Hydra operations guide](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-operations.md).

**The 2027 additions make that experience reusable.** We will deliver a Hydra
payment option for x402, the HTTP payment standard, together with spending
controls, recovery, and wallet support. The existing x402 Cardano scheme settles
on L1. Our work adds an explicitly identified Head, verified confirmation
evidence, and tests that independent clients and services can run. We will
contribute the specification and implementation upstream and demonstrate them
in one external application, with a second integration as a stretch target.
[x402 Cardano scheme](https://github.com/coinbase/x402/blob/0e6e8c55d86b4f14234fb6e49a4052074fb93e57/specs/schemes/exact/scheme_exact_cardano.md).

**Delegated Head access separates application use from operation.** A stable
group of operators can serve users who connect only when they need to transact.
Users retain spending authority; operators sign snapshots and handle settlement
and disputes. We will turn the existing delegated demonstration into a supported
client workflow, with verified confirmation, reconnection, and withdrawal tests.
The same interface supports individual wallet approvals and H2's separately
authorised policy signer. Delegating Head operation does not itself grant an
agent permission to spend.
[Delegated demo](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/delegated-demo/README.md).

**Wallet support makes these applications usable.** Users need to see where their
money is, what they have authorised, and how to leave. Integration support then
helps application teams turn the protocol and examples into something their
users can use.

These are testable adoption claims. The programme includes both engineering
acceptance criteria and evidence from external users.

## Why Hydra remains useful as Cardano scales

Leios aims to increase Cardano's L1 transaction throughput. Hydra serves a
different need: repeated interactions in a separate transaction environment,
with confirmations agreed by its participants. More L1 capacity can improve
entry and settlement; applications can still benefit from doing repeated work
inside a Head. Head confirmation and final settlement on L1 remain distinct.
[Leios proposal](https://github.com/cardano-foundation/CIPs/blob/master/CIP-0164/README.md),
[Hydra protocol](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/protocol-overview.md).

Hydrozoa also develops state channels for Cardano; Midgard develops an optimistic
rollup. Our contribution is to extend the existing Hydra implementation to a
second chain and make its wallet and application interfaces easier to use.
Multi-chain Hydra also takes a Cardano-developed, formally specified protocol to
another ecosystem and gives its users a direct route to Cardano. We will share
findings and seek compatible interfaces through the Layer 2 working group.
[Hydrozoa](https://github.com/cardano-hydrozoa/hydrozoa),
[Midgard](https://github.com/Anastasia-Labs/midgard),
[working group](https://github.com/cardano-scaling/wg-layer2).

## Work and milestones

| Workstream | By month 6 | By month 9 |
| --- | --- | --- |
| **[H1 — Multi-chain](01-multi-chain.md)** | Selected chain; measured verification costs; restricted Head lifecycle including contested closure; swap prototype | Reviewed second-chain release, minimal wallet entry, and one asset-pair route with refund and recovery tests; four weeks on public testnets |
| **[H2 — Agent applications](02-agentic-applications.md)** | Repeated paid-service task on Cardano testnet, with enforced budgets, receipts, and restart recovery | Reusable adapter release and six-week partner-run mainnet trial, subject to readiness review; evidence of repeated paid use |
| **[H3 — Wallets and delegated Head access](03-wallet-integration.md)** | Updated recognition proposal, shared client and verification libraries, and tested development-wallet journey | One existing browser-wallet integration and shared client release; verified signing, submission, withdrawal, and disconnect/recovery tests |
| **[H4 — Maintenance](04-maintenance-and-community.md#h4-maintenance)** | Supported releases, issue response, compatibility work, recovery tests, and proposed maintenance owners and costs | Continued support, current specification, three recovery drills, and funded continuation or completed trial closure |
| **[H5 — Community building](04-maintenance-and-community.md#h5-community-building)** | Application and wallet partners; practical examples, workshop, and integration sessions | One external application integration, four office hours, one workshop, one presentation, nine reports, and adoption findings |

The first two months settle the chain, application workflow, shared client and
wallet interfaces, and cost estimates. Months 3–5 build the foundations.
Integration, independent review, and fixes run through months 6–7. Reviewed
trials start in month 8, with releases, evidence, and continuation or closure
completed by month 9.

The recommended term is nine months. A separately funded six-month phase would
use 18 engineer-months and need a funded three-month continuation for the final
releases and trials. The shorter scope concentrates on one external application
and bounded observation periods; a second application is a stretch target.
The [delivery plan](05-delivery-plan.md) records the allocations and scope limits.

## Team and delivery foundation

Three engineers will share protocol and chain work, application integration,
wallet and delegated-client support, maintenance, and community duties. The plan
reserves 6.75 engineer-months for maintenance and 1.5 for unexpected work.
Specialist security review is a separate budget item.

Hydra enters this programme with a strong public delivery record. The Q3–Q4
2026 tracker records all nine milestones due by November as delivered on or
before their dates. In 2026 the team:

- simplified the protocol in release 2.0, so Heads open directly and receive
  funds through deposits;
- added partial fanout in 2.2 and raised Head capacity eight-fold, to 32,767
  outputs, in response to a builder's request;
- increased end-to-end throughput ten-fold, and cut a full Head lifecycle on a
  public testnet using the Blockfrost backend from over an hour to about 13.5
  minutes;
- developed a machine-checked protocol model in Agda and tests comparing the
  node and on-chain validators with that model;
- separated the Head protocol logic from Cardano integration; it now runs in a
  browser playground in the documentation, which is the starting point for H1;
- re-established the Hydra working group and published metrics, dashboards,
  operating recipes, and a delegated-Head demonstration.

This proposal builds on that work, the existing router and adapter, and the
wallet recognition draft.
[2026 delivery tracker](https://cardano-scaling.github.io/hydra-updates/),
[Hydra releases](https://github.com/cardano-scaling/hydra/releases),
[playground runtime](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/dev/head-playground-runtime.mdx).

The scope covers one additional chain, one native asset pair, one payment
workflow, one shared delegated client interface on Cardano, and one browser
wallet. The first new-chain release supports two participants and returns funds
to L1 through Head closure. Application partners
operate their deployments. The team supplies software, integration help, and
test deployments; a commercial Head hosting service is outside the funded work.

## Acceptance, partners, and continued operation

Success means more than releasing code. The targets include a reproducible
cross-chain route, a released wallet and delegated client integration, and one
external application using the 2027 releases to serve paid tasks over six
consecutive weeks. Within that trial, at least ten users should return in four
separate weeks. Existing deployments form the baseline. A second application,
preferably from a team new to Hydra, is a stretch target. Test transactions, team
activity, and subsidised use will be reported separately from independent paid
use.

Delegated-access acceptance separately exercises at least three independently
keyed transaction clients and two operators. It covers funding, signing,
submission, verified confirmation, withdrawal, disconnected clients, endpoint
failure, and operator-led recovery. Engineering test accounts do not count
toward the independent paid-use target.

The mainnet trial uses the existing Cardano implementation. It starts only after
review of the payment, signing, and delegated client changes, capped funding,
a withdrawal rehearsal, and an agreed operator response procedure. The new chain remains on testnets
during this programme.

Application operators remain part of the trust model. Normal Head progress
requires all participants to sign; recovery requires an equipped, honest
participant able to act within the dispute period. A user's spending key alone
does not grant independent closure or contest rights. Users receive clear
information about those conditions and expected withdrawal times.
[Delegated Head model](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/topologies/delegated-head/index.md).

We will seek a paid-service application partner, an existing wallet maintainer,
and a target-chain collaborator. Masumi's existing integration makes it a lead
candidate for the application trial. Partner commitments are not confirmed in
this draft, and their participation and release schedules remain external
dependencies. By month 6, each new component will have a proposed maintenance
owner and cost. By month 9, each trial will have funded continuation or completed
withdrawal and closure within the programme.

The [delivery plan](05-delivery-plan.md) sets out the resource allocation,
acceptance evidence, dependencies, and response to delays. The
[research notes](06-research-notes.md) document the technical starting point.
