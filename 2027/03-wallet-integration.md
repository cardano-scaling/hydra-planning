# H3 — Wallet integration and delegated Head access

[Proposal](README.md) · [Agent applications](02-agentic-applications.md)

## Outcome

Users of one existing Cardano browser wallet can see funds held in a Head,
sign and submit transactions, and follow the return of funds to L1 without
running a Head node. Deliver a reusable delegated Head client interface shared
by this wallet journey and H2's agent application. The same wallet supports the
Cardano side of the cross-chain route.

The first release covers one browser-wallet integration, the supported Hydra
version, and the small Heads used by the application trial. H3 has **4.5
engineer-months** over the nine-month programme for the shared client interface,
proof verification, wallet contribution, and user testing. Build on existing
client libraries and work with the wallet maintainer on review and release.

## Existing work and partner agreement

The wallet recognition problem is recorded in
[hydra#2818](https://github.com/cardano-scaling/hydra/issues/2818).
[CIPs PR #1254](https://github.com/cardano-foundation/CIPs/pull/1254) already proposes
recognition and display of Head-held funds. It remains an open draft, with
participation and signing treated separately.

Update that proposal with its author and wallet maintainers. Its pinned version
uses Hydra 2.3.0 as a baseline; the implementation must match the actual supported
scripts and snapshot encoding.
[Recognition draft](https://github.com/skoniog/CIPs/blob/e478b64544f8b116601b3562e1b5309eb9728527/CIP-hydra-head-utxo-recognition/README.md),
[snapshot representation](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/hydra-tx/src/Hydra/Tx/Snapshot.hs).

By month 2, seek a named wallet maintainer, an agreed contribution, supported
browser, and review slot. Record which work the Hydra team supplies and which
work the wallet team accepts. Their contribution is a dependency to confirm,
rather than additional staffing assumed in the budget.

## Delegated Head access

Make the transaction client a supported role. A person can use a wallet to
authorise individual transactions; an application can use H2's policy signer
for an approved spending budget. Neither client needs to run a Hydra node or
hold the keys used to sign snapshots.

| Role | Responsibility |
| --- | --- |
| Transaction client | Retains spending authority, checks transaction effects, signs and submits payments, and verifies confirmation evidence |
| Head operators | Run the nodes, validate transactions, sign snapshots, monitor L1, and carry out settlement and dispute handling |
| Application endpoint | Exposes the agreed client operations with authentication and request limits; keeps node administration separate |

The existing delegated demonstration has three operators and two external users
who deposit, transact, and withdraw using their own spending keys. The funded
addition is a versioned client interface, wallet integration, and tested recovery
process built from that starting point.
[Delegated demo](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/delegated-demo/README.md),
[delegated topology](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/topologies/delegated-head/index.md).

The shared workflow covers:

1. Connect to a user-approved Head descriptor, identify its operators and
   network, and explain its funding and recovery conditions.
2. Deposit through the supported process and wait for confirmed availability;
   query funds with the verification rules below.
3. Build or inspect a transaction, bind the request to the intended Head and
   network, sign under the user's authority, and submit through the client API.
4. Distinguish submission from snapshot confirmation and L1 settlement. Persist
   transaction references and reconcile pending outcomes after a disconnect
   before constructing a replacement payment.
5. Stop new spending, reconcile outstanding transactions, request withdrawal,
   and follow cooperative withdrawal or operator-led closure through to L1.

Delegating Head operation leaves spending decisions with the transaction
client. Delegating spending to H2's policy signer is a separate authorisation.
The wallet must explain which authority the user has granted in each case.

Clients may disconnect without halting other users. Normal Head progress still
requires every operator's snapshot signature, and dispute protection requires
an honest operator with the keys, state, monitoring, and fee reserves to act in
time. A spending key or verified balance alone does not provide independent
closure or contest rights. Switching an API endpoint cannot bypass a stalled
snapshot signer.

The H3 owner is accountable for the shared client release and delegated-access
acceptance. H2 integrates that interface and owns payment policy, task records,
and service receipts. Record shared work once in the relevant allocation.
The first release covers the existing Cardano backend and bounded Head sizes;
a hosting platform, additional client-language implementations, and new
protocol recovery rights require separate scope.

## Recognition and signing

**Recognition** establishes which Head holds funds and what evidence supports
the displayed balance. Deliver a versioned proof interface, verification library,
and test vectors that other wallets can reuse.

**Signing** lets a user understand and approve the application's transactions.
CIP-30 provides transaction signing, including partial signing, but support for
that API alone does not establish that a wallet can explain and sign transactions
with Head-resident inputs.
[CIP-30](https://cips.cardano.org/cip/CIP-0030).

The first integration must exercise both. Keep any additional signing interface
distinct from the recognition proposal. A wallet does not need to become a Head
operator or snapshot signer to provide these functions.

For H2, show the separately funded application account, the amount transferred
to it, the approved provider and budget, and how to stop further spending.
H2 implements the policy signer; H3 makes its ownership and effects visible.
Standard browser-wallet support must not be described as automatic support for
delegated spending.

## Verification design

```mermaid
flowchart TB
    L1["L1: Head identity, scripts, parties and lifecycle"] --> Verify["Wallet verification library"]
    Proof["Endpoint: signed state and output evidence"] --> Verify
    Cache["Previously verified state"] --> Verify
    Verify --> View["Balance, Head, status and observation time"]
```

Start with an application-supplied Head descriptor that the user approves.
A discovery URL identifies where to look; it does not establish that the returned
data is trustworthy. Limit address disclosure and explain which L1 data provider
the wallet uses.

| Check | Required behaviour |
| --- | --- |
| Identity | Bind evidence to the correct network, Head, supported scripts, participant keys, and lifecycle |
| Authenticity | Verify snapshot signatures and the commitment covering each displayed output |
| Freshness | Reject regression below the highest verified state; record observation time and show when current state is unknown |
| Completeness | Verify a complete state for the initially supported Head sizes, or explicitly label a partial balance |
| Pending changes | Interpret deposits and withdrawals under the supported encoding and confirmation policy |
| Failure | Preserve the last verified information with its age when a source is unavailable or evidence fails verification |
| Compatibility | Reject unsupported versions and proof formats with a useful explanation |

A valid historical snapshot can be authentic without being the latest state.
A membership proof can establish one output without establishing every output
belonging to the wallet. These distinctions must remain visible in the API and
interface. Independent data sources can help detect disagreement, but their
availability does not prove freshness by itself.

A proof library also leaves the Head's operating and dispute assumptions intact.
It does not give an ordinary wallet the operator keys and state needed to
contest an old snapshot.

## User experience

Keep L1 funds, funds in each Head, and pending movements distinct. Count a
deposit or withdrawal once, even while several representations are visible.

| Displayed state | Information the user needs |
| --- | --- |
| Available on L1 | Funds available for ordinary blockchain transactions |
| Deposit pending | Destination Head, observed progress, and recovery conditions |
| Available in Head | Verified allocation, snapshot reference, observation time, and whether new transactions can proceed |
| Withdrawal pending | Amount leaving the Head and settlement progress |
| Head closing | Why activity stopped, dispute progress, and the next expected step |
| Returned to L1 | Confirmed destination output |
| State unavailable or stale | Last verified balance, its age, and the reason for uncertainty |

Before signing, show the network, Head, assets, recipients, fees, and effect on
the user's balances or authorisation. A changed recipient or amount requires
new approval. For pending deposits, handle rollback reconciliation rather than
assuming that expiry alone permits recovery.
[Deposit lifecycle](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/how-to/incremental-commit.md).

H1 funds the native wallet connection and Head-key setup on the additional
chain. H3 reviews the shared journey and supplies the Cardano integration.
An Ethereum wallet cannot be assumed to sign Cardano transactions.

## Delivery and acceptance

| Period | Delivery | Evidence |
| --- | --- | --- |
| M1–2 | Maintainer agreement sought; shared client, recognition, and signing scope defined | Partner status, contribution plan, supported versions, operator responsibilities, and interface design |
| M3–4 | Early balance and approval prototype | At least five observed user sessions; recorded misunderstandings and changes |
| M3–5 | Shared client and verification libraries, proof interface, and development integration | Real deposit, payment, and withdrawal journey with client-held spending keys; positive and adversarial test vectors |
| M6–7 | Integration in the selected wallet, independent review, and trial preparation | Maintainer review; delegated-access failure tests; tests against two separately configured deployments; at least eight of ten observed users complete the journey without developer help |
| M8–9 | Shared client release, wallet release support, and application-trial fixes | Public wallet release evidence, versioned client API and examples, compatibility results, and follow-up user feedback |

Delegated-access acceptance uses at least three independently keyed transaction
clients and two Head operators. These are engineering test roles; they do not
count as independent users in the adoption scorecard.

| Scenario | Required evidence |
| --- | --- |
| Client participation | Each client funds, signs, submits, verifies a payment, and withdraws without receiving operator keys or node administration access |
| One client disconnects | The other clients continue transacting; the returning client reconciles its state and pending payments |
| Client endpoint is unavailable | A client reconnects through another endpoint for the same Head, verifies evidence, and avoids a duplicate payment while the operators remain active |
| An operator stops signing | The client reports stalled progress; equipped operators demonstrate recovery and return of funds under the stated dispute assumptions |
| Evidence is stale or invalid | The client rejects invalid evidence, identifies known regressions, and shows uncertainty when freshness cannot be established |

Use development builds while the upstream release is being reviewed. A reference
extension, an open pull request, and a released wallet integration are different
outcomes; report which one exists. If the partner release slips, the application
can continue in controlled testing, but the production-wallet adoption target
remains unmet.

Test wrong Heads, substituted recipients, missing signatures, changed assets,
old snapshots, incomplete results, provider disagreement, restarted clients,
and Head closure. Measure proof size, verification time, and memory at the
supported state sizes on the selected browser. Set limits from those results
and report the maximum tested configuration.

A Cardano mainnet application trial uses the H2 readiness criteria. User sessions
should cover seeing funds, approving a budget, stopping spending, and withdrawing,
including a disrupted case.
