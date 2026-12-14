# Wallet integration design notes

[Maintenance and community](../04-maintenance-and-community.md#wallet-integration) · [Detail index](README.md)

## Ownership and scope

- H4 owns engineering for integration in one existing Cardano browser wallet.
  H5 owns maintainer coordination, developer support, and user feedback.
- Use H3's shared client, Head descriptor, and verification code. H3 owns
  discovery and delegated access, and can deliver independently of a wallet release.
- By M2, agree the interface, supported browser, review process, release route,
  and responsibilities with a wallet maintainer. Estimate the engineering and
  evaluation effort within H4, and coordination within H5, alongside their
  maintenance and community commitments.
- If the agreement or capacity is absent, hold wallet-specific implementation
  and report the wallet release as unmet. Record the decision under the
  [M2 conditions](../05-delivery-plan.md#m2-decisions).

## Recognition and signing

- Update the existing recognition proposal to establish which Head holds funds
  and what evidence supports the displayed balance.
  [Recognition draft](https://github.com/skoniog/CIPs/blob/e478b64544f8b116601b3562e1b5309eb9728527/CIP-hydra-head-utxo-recognition/README.md).
- Agree which actions belong in the wallet and which remain in the application.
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

## Release and usability

- Track shared-client delivery, wallet release, and wallet usability separately.
  A development wallet can support testing during maintainer review; a pull
  request or reference extension records partial progress toward release.
- Target one released integration in an existing Cardano browser wallet.
  Check wrong Head or network, changed transaction details, invalid or stale
  evidence, network interruptions, pending movements, and withdrawal.
- Include wallet designs in the five early usability sessions by M4. By M7,
  eight of ten users should be able to identify their funds and complete funding,
  spending, and withdrawal without developer help using the wallet integration.
  Sessions may be shared with H3; record outcomes for each interface separately.
- Report prototype results separately when testing precedes wallet release.
  H3's reference-client results do not satisfy wallet release or usability targets.
