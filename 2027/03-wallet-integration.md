# H3 — Wallet integration

[Proposal](Hydra%20Proposal%202027.md) · [Agent applications](02-agentic-applications.md)

## Outcome

Users of one existing Cardano browser wallet can see funds held in a Head,
approve application spending, and follow the return of funds to L1. The same
wallet supports the Cardano side of the cross-chain route.

The first release covers one browser-wallet integration, the supported Hydra
version, and the small Heads used by the application trials. H3 has **four
engineer-months** for the proof interface, verification library, integration
contribution, and user testing. Work with the wallet maintainer on review and
release; a new general-purpose wallet is outside this allocation.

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
| M1–2 | Maintainer agreement sought; recognition and signing scope defined | Partner status, contribution plan, supported versions, and interface design |
| M3–4 | Early balance and approval prototype | At least five observed user sessions; recorded misunderstandings and changes |
| M3–6 | Verification library, proof interface, and development integration | Real deposit, payment, and withdrawal journey; positive and adversarial test vectors |
| M7–9 | Integration in the selected wallet and trial preparation | Maintainer review; tests against two separately configured deployments; at least eight of ten observed users complete the journey without developer help |
| M10–12 | Release support and application-trial fixes | Public wallet release evidence, integration guide, compatibility results, and follow-up user feedback |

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
