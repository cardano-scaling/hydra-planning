# Wallet and delegated-access design notes

[Outline](../03-wallet-integration.md) · [Detail index](README.md)

## Roles and authority

| Role | Keys and responsibility |
| --- | --- |
| Transaction client | Holds spending authority; checks, signs, and submits transactions |
| H2 policy signer | Holds the application account's spending key and enforces an approved budget |
| Head operators | Hold snapshot keys; validate state, monitor L1, settle, and contest |
| Application endpoint | Serves client operations with authentication and request limits; keeps administration separate |

- Delegating operation and delegating spending are separate choices.
- Clients may disconnect. Every operator must still sign for normal Head progress.
- Recovery needs an honest operator with the latest confirmed state, keys, fee
  reserves, and chain access before the dispute deadline.
- Client spending keys and verified balances do not grant independent closure or contest rights.
  [Delegated topology](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/topologies/delegated-head/index.md).
- The separate managed-Head proposal lets clients retain snapshot keys. The pinned
  node has no ready-made remote signing mode; that arrangement needs extra infrastructure
  and keeps those clients involved in snapshot approval.
  [Managed topology](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/topologies/managed/index.mdx).

## Recognition and signing

- Recognition establishes which Head holds funds and what evidence supports the balance.
- Signing lets the user understand and approve a transaction using Head-held inputs.
- CIP-30 signing support alone does not show that a wallet can explain these inputs.
  Keep any signing extension distinct from the recognition proposal.
  [CIP-30](https://cips.cardano.org/cip/CIP-0030),
  [recognition draft](https://github.com/skoniog/CIPs/blob/e478b64544f8b116601b3562e1b5309eb9728527/CIP-hydra-head-utxo-recognition/README.md).
- Match proof formats to the selected Hydra scripts and snapshot encoding.
- Start with a user-approved Head descriptor. A discovery URL locates data;
  it does not establish trust. Limit address disclosure and identify the L1 data source.

## Verification requirements

| Check | Behaviour |
| --- | --- |
| Identity | Bind evidence to network, Head, scripts, participant keys, and lifecycle |
| Authenticity | Verify snapshot signatures and the commitment covering each output |
| Freshness | Reject regression below the highest verified state; show observation time and uncertainty |
| Completeness | Verify the complete state for supported Head sizes, or label the balance partial |
| Pending changes | Interpret deposits and withdrawals under the supported confirmation rules |
| Failure | Keep the last verified balance and its age; reject unsupported formats |

- An authentic snapshot may be old. A valid proof for one output may omit other funds.
- Multiple sources can expose disagreement; availability alone does not prove freshness.
- Publish positive and adversarial test vectors. Measure proof size, browser
  verification time, and memory before choosing supported state limits.

## Wallet presentation

- Separate L1 funds, funds in each Head, pending deposits, withdrawals, and closure.
- Count each movement once. Reconcile rollbacks before presenting a deposit as recoverable.
  [Deposit lifecycle](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/how-to/incremental-commit.md).
- Before signing, show Head, network, assets, recipients, fees, and balance changes.
  A changed amount or recipient needs new approval.
- For H2, show the funded account, provider, budget, expiry, and stop control.
- H1 owns new-chain signing and transaction construction for its testnet scripts.
  A dedicated browser flow is stretch work. An Ethereum wallet cannot be assumed
  to sign Cardano transactions.

## Failure and release checks

- Confirm the wallet maintainer's interface, review, release, and integration
  commitments under the [M2 conditions](../05-delivery-plan.md#m2-decisions).
  If absent, hold wallet-specific work and continue the shared client.
- Track client software, external wallet release, and usability separately.
  Report reference-client testing separately if the wallet release is blocked.
- Disconnect a client while others transact. Reconcile its pending payments on return.
- Fail a client endpoint while operators remain active. Reconnect through another
  endpoint for the same Head without creating duplicate payments.
- Stop an operator. Show stalled progress and exercise operator-led recovery;
  an endpoint change cannot replace the missing snapshot signature.
- Test wrong Heads, changed assets or recipients, missing signatures, stale or
  incomplete evidence, and closure.
- Test against two separately configured deployments.
- A development wallet can support testing during maintainer review. A pull
  request or reference extension does not count as a released wallet integration.
