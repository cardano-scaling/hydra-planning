# Head discovery and delegated-access design notes

[Outline](../03-delegated-head-access.md) · [Detail index](README.md)

## Discovery and connection

- The user journey is to find a suitable Head, understand its operators and
  terms, connect, fund, transact, and withdraw. Connecting means accessing
  an operator's service as a transaction client, not joining the participant
  set that signs snapshots.
- Extend the existing explorer, whose API already exposes Head identity,
  network, lifecycle, and participant information.
  [Explorer API](https://github.com/cardano-scaling/hydra-explorer/blob/master/api/client-api.yaml).
- Add opt-in service listings linked to observed Heads. Show purpose, supported
  applications or assets, admission requirements, fees, and whether operators
  are accepting users and deposits. An open Head alone does not establish this.
- Keep chain observations, operator declarations, and service checks visibly
  distinct. Show when each was last updated. A reachable endpoint does not
  establish that all operators are signing or that balance evidence is current.
- Pass the selected Head descriptor to the reference client for user approval
  before funding. Allow the same descriptor to be supplied directly by an
  application, so the explorer is not a required gateway for every connection.

## Head and operator metadata

Start with a versioned document hosted over HTTPS and registered with the
explorer. Define the format and authentication in M1-2, then publish an example
and instructions for operators. The PoC does not require a new on-chain registry.

| Information | Purpose |
| --- | --- |
| Network, Head ID, participant keys, and supported protocol version | Bind the service description to the intended Head and its observed configuration |
| Operator profiles and key mappings | Identify the declared organisations, websites, contacts, and any common control of participant keys |
| Service description and admission | Explain supported uses, assets, access requirements, and whether users or deposits are currently accepted |
| Client and proof endpoints | Locate the supported APIs and evidence, including any alternate endpoints for the same Head |
| Fees, withdrawal arrangements, and recovery contacts | Explain the service terms and who is responsible when normal operation fails |
| Version, update time, expiry, and endorsements | Authenticate declarations and recognise stale or changed information |

- Prototype signed endorsements tying each operator's declaration to its
  relevant participant keys. Show which mappings are endorsed and which claims
  remain unconfirmed. Endorsements demonstrate key control, not legal identity,
  organisational independence, or honesty.
- Validate the network, Head, and participant bindings against L1 evidence.
  A metadata URL locates information; it does not establish trust in that information.
- Define how operators update, expire, and withdraw listings. Show stale or
  unavailable information explicitly. Require renewed approval for material
  changes to the user's selected service terms or connection details.
- Reuse the Head descriptor and proof endpoint information in H2 and the
  [H4/H5 wallet work](wallet-integration.md). The recognition draft's endpoint
  hints help locate evidence after a deposit; discovery before funding also
  needs the operator's service advertisement.
  [Recognition draft](https://github.com/skoniog/CIPs/blob/e478b64544f8b116601b3562e1b5309eb9728527/CIP-hydra-head-utxo-recognition/README.md).
- Limit address disclosure during discovery and identify the L1 data source
  used for verification. Browsing listings should not require a wallet address.

## Roles and authority

| Role | Keys and responsibility |
| --- | --- |
| Transaction client | Holds spending authority; checks, signs, and submits transactions |
| H2 policy signer | Holds the application account's spending key and enforces an approved budget |
| Head operators | Hold snapshot keys; validate state, monitor L1, settle, and contest |
| Application endpoint | Serves client operations with authentication and request limits; keeps administration separate |
| Explorer | Presents Head observations and service listings; does not receive spending authority or guarantee operator behaviour |

- Delegating operation and delegating spending are separate choices.
- Clients may disconnect. Every operator must still sign for normal Head progress.
- Recovery needs an honest operator with the latest confirmed state, keys, fee
  reserves, and chain access before the dispute deadline.
- Client spending keys and verified balances do not grant independent closure or contest rights.
  [Delegated topology](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/topologies/delegated-head/index.md).
- Show which organisation is declared to control each participant key. Several
  nodes under common control do not provide independent operators.
- Explain these arrangements before funding, using practical questions: who can
  delay a payment or withdrawal, who handles recovery, how long might it take,
  and what can the client do if the service disappears? State the actual
  contestation period and recovery steps without presenting them as a guaranteed
  withdrawal time.

## Client implementation

- Build on the delegated demonstration and existing client libraries. Publish
  the supported shared interface and reusable implementation needed for funding,
  transaction submission, verification, reconnection, and withdrawal.
- Support an interactive signer for the reference client and H2's separately
  authorised policy signer. H2 owns spending permissions, task records, and
  receipts. A discovered Head cannot change those permissions.
- Reconcile pending payments before retrying after an interruption. Show the
  selected Head and network, balance evidence, and the status of deposits and
  withdrawals. Keep submission, Head confirmation, and L1 settlement distinct.
- Match proof formats to the selected Hydra scripts and snapshot encoding.
- Keep client endpoints separate from node administration. H1 owns foreign-chain
  signing and transaction construction; the shared client covers the Cardano side.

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

## Evaluation and failure checks

- Use two separately configured testnet deployments with different advertised
  service arrangements, at least three client keys, and two operator nodes.
  Team operation is sufficient; describe common ownership accurately.
- Test mismatched Head or network identifiers, unsupported or invalid endorsements,
  misleading operator claims, expired listings, and changed endpoints or terms.
  Reject invalid identity bindings and make unsupported claims visible.
- Disconnect a client while others transact. Reconcile its pending payments on return.
- Fail a client endpoint while operators remain active. Reconnect through another
  endpoint for the same Head without creating duplicate payments.
- Stop an operator. Show stalled progress and exercise operator-led recovery;
  an endpoint change cannot replace the missing snapshot signature.
- Test wrong Heads, changed assets or recipients, missing signatures, stale or
  incomplete evidence, and closure.
- Run five early sessions by M4. By M7, eight of ten users should find a suitable
  Head, identify its operators and recovery dependencies, and complete funding,
  a payment, and withdrawal without developer help. Record comprehension and
  task completion separately, including endpoint failure versus operator stall.
- Use the reference client regardless of the external wallet release schedule.
  Share evaluation sessions with wallet work where useful, and report the
  results for each interface separately.
- Release the explorer extension, metadata specification, reusable client code,
  examples, and reproducible tests. Publish usability findings and remaining
  limitations by M9 under the [delivery plan](../05-delivery-plan.md).
