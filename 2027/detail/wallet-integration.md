# Wallet specification and PoC design notes

[Maintenance and community](../04-maintenance-and-community.md#wallet-specification-and-poc) · [Detail index](README.md)

## Ownership and scope

- H4 owns a tentative wallet specification, a working PoC, and its evaluation.
  H5 owns maintainer coordination, developer support, and user feedback.
- Use H3's shared client, Head descriptor, and verification code. H3 owns
  discovery and delegated access. Evaluate its reference client and the wallet
  PoC separately, while sharing implementation where useful.
- The core team is accountable for delivery. Another team may implement the
  PoC or contribute components; the core team implements or completes it if
  that contribution is unavailable. Work proceeds without an external agreement.
- By M2, publish an initial specification and define the PoC environment,
  interfaces, implementation responsibilities, and evaluation plan. Estimate
  engineering and evaluation within H4, and coordination within H5, alongside
  their maintenance and community commitments.
- Implement the PoC as a development wallet, reference extension, or prototype
  integration in an existing wallet. Use testnets and publish a reproducible setup.

## Recognition and signing

- Keep the specification provisional while implementing it. Cover the data and
  interfaces needed for fund recognition, transaction presentation and signing,
  pending movements, and withdrawal. Record open questions and revise the draft
  from the PoC and wallet-team feedback.
- Update the existing recognition proposal to establish which Head holds funds
  and what evidence supports the displayed balance.
  [Recognition draft](https://github.com/skoniog/CIPs/blob/e478b64544f8b116601b3562e1b5309eb9728527/CIP-hydra-head-utxo-recognition/README.md).
- Specify which actions belong in the wallet and which remain in the application.
  The wallet must explain Head-held funds and the transactions it asks users to approve.
- Recognition and transaction signing need separate work. CIP-30 signing support
  alone does not show that a wallet can explain Head-held inputs; document any
  required signing extension separately from the recognition proposal.
  [CIP-30](https://cips.cardano.org/cip/CIP-0030).
- Keep interactive wallet approval separate from H2's policy signer. The agent's
  budget approval does not remove the browser wallet's per-operation consent requirements.
- Reuse H3's [verification requirements](delegated-head-access.md#verification-requirements)
  for identity, authenticity, freshness, completeness, and pending changes.
  Match evidence formats to the supported scripts and snapshot encoding.

## Wallet presentation

- Separate L1 funds, funds in each Head, pending deposits, withdrawals, and closure.
  Associate each Head balance with its identity and operator information.
- Track funds in any number of Heads; deposits determine where funds are held.
  Identify the source Head for each payment, whether it supports the intended
  use, and any further deposit or movement required.
- Count each movement once. Reconcile rollbacks before presenting a deposit as recoverable.
  [Deposit lifecycle](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/how-to/incremental-commit.md).
- Before signing, show Head, network, assets, recipients, fees, and balance changes.
  A changed amount or recipient needs new approval.
- Preserve the last verified balance and its age when evidence is unavailable.
  Label partial or stale results, and distinguish pending actions from confirmed funds.
- Apply H3's trust findings when describing evidence. A verified snapshot or
  balance alone should not be presented as proof of ledger rule enforcement.
- Provide a route to the selected service's withdrawal instructions, recovery
  arrangements, and contacts, using the same descriptor as H3's discovery flow.

## PoC delivery and usability

- Publish the draft specification, runnable PoC source, setup instructions,
  and results showing that the implementation exercises the proposed interfaces
  and wallet behaviour. A development wallet or reference extension can meet
  this target without a production wallet release or upstream merge.
- Demonstrate fund recognition, understandable transaction approval, and
  tracking deposits and withdrawals on testnets. A mock-up or shared client
  library alone does not demonstrate the wallet specification in use.
- Check wrong Head or network, changed transaction details, invalid or stale
  evidence, network interruptions, pending movements, and withdrawal. Record
  specification gaps found during implementation and the resulting revisions.
- Include wallet designs in the five early usability sessions by M4. By M7,
  eight of ten users should be able to identify their funds and complete funding,
  spending, and withdrawal without developer help using the wallet PoC.
  Sessions may be shared with H3; record outcomes for each interface separately.
- Accept specification delivery, the working PoC, and usability results separately.
  H3's reference-client results alone do not satisfy wallet PoC or usability
  targets. Report adoption or release in a production wallet as an additional outcome.
