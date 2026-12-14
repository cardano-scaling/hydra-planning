# Head discovery and delegated-access design notes

[Outline](../03-delegated-head-access.md) ; [Detail index](README.md)

## Discovery, deposits, and spending

- Start by researching what users want to pay for, which applications and
  recipients they use, and how they decide where to keep funds. Explore both
  discovery through the explorer and a payment request that identifies a Head.
- Design the journey around choosing where to deposit and spend. Users may
  inspect and use any number of Heads and hold funds in several at once.
  Deposits and withdrawals change where funds are held; accessing an endpoint
  creates no membership or exclusive relationship with a Head.
- Help users identify where a recipient or application accepts payment, whether
  they already have suitable funds there, and how much more they need to deposit.
  Show fees, trust requirements, and any movement needed from another Head.
  Use withdrawal to L1 and redeposit as the reference route where necessary;
  do not assume automatic transfers between Heads.
- Extend the existing explorer, whose API already exposes Head identity,
  network, lifecycle, and participant information.
  [Explorer API](https://github.com/cardano-scaling/hydra-explorer/blob/master/api/client-api.yaml).
- Add opt-in service listings linked to observed Heads. Show purpose, supported
  applications or assets, admission requirements, fees, and whether operators
  are accepting users and deposits. An open Head alone does not establish this.
- Keep chain observations, operator declarations, and service checks visibly
  distinct. Show when each was last updated. A reachable endpoint does not
  establish that all operators are signing or that balance evidence is current.
- Pass the Head identity, service details, and terms to the reference client
  or wallet so the user can choose a balance or initiate a deposit. An application
  can supply the same descriptor directly. Prototype the wallet handoff with
  H4/H5; refine its interface from user feedback.
- A wallet can remember a Head and call this "connected" in its interface.
  This means it has the details needed to use the service, not protocol membership
  or permission to deposit automatically. Users can retain details for many Heads.

## Head and operator metadata

Start with a versioned document hosted over HTTPS and registered with the
explorer. Define the format and authentication in M1-2, then publish an example
and instructions for operators. The PoC does not require a new on-chain registry.

| Information | Purpose |
| --- | --- |
| Network, Head ID, participant keys, and supported protocol version | Bind the service description to the intended Head and its observed configuration |
| Operator profiles and key mappings | Identify the declared organisations, websites, contacts, and any common control of participant keys |
| Service description and admission | Explain supported uses, assets, access requirements, and whether users or deposits are currently accepted |
| Applications, recipients, and payment requirements | Help users establish where their intended payment can be made and which balance or deposit it requires |
| Declared ledger rules, parameters, and supporting evidence | Explain the intended transaction rules, differences from L1, and what has actually been checked |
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
  changes to deposit or spending terms. Changes to endpoints do not move funds;
  retain the identity and history of every Head in which the user has funds.
- Reuse the Head descriptor and proof endpoint information in H2 and the
  [H4/H5 wallet work](wallet-integration.md). The recognition draft's endpoint
  hints help locate evidence after a deposit; discovery before funding also
  needs the operator's service advertisement.
  [Recognition draft](https://github.com/skoniog/CIPs/blob/e478b64544f8b116601b3562e1b5309eb9728527/CIP-hydra-head-utxo-recognition/README.md).
- Specify which descriptor data can be rediscovered and which must be retained
  or supplied after wallet restoration. Include finding funds received inside
  a Head without the user making an L1 deposit, using H4's restoration scenario.
- Limit address disclosure during discovery and identify the L1 data source
  used for verification. Browsing listings should not require a wallet address.

## Ledger trust and enforcement

The trust study must establish whether users can verify that operators enforce
the intended Cardano ledger rules, what evidence is needed, and how departures
affect users. Publishing a version or configuration is a declaration, not proof
of the code running remotely or of its continued enforcement.

- Define the supported ledger rules and parameters, including deliberate Hydra
  differences from L1. The existing configuration allows differences such as
  zero transaction fees, while output constraints must still permit settlement
  on L1. Identical settings to L1 are not the acceptance criterion.
  [Ledger configuration](https://hydra.family/head-protocol/docs/configuration).
- Separate proof that operators signed a snapshot from proof that its state
  follows valid transactions under the agreed rules. L1 checks snapshot
  commitments and settlement conditions; it does not replay every Head
  transaction's spending-authorisation and script checks.
  [Head validator](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/hydra-plutus/src/Hydra/Contract/Head.hs).
- Investigate independent validation from an anchored starting state and a
  complete transaction and deposit/withdrawal history. Identify the data,
  verification cost, and availability assumptions required. Checking a history
  establishes properties of those transitions, not which binary every operator runs.
- Assess what configuration attestations and behavioural checks add, and what
  they cannot prove. State whether stronger evidence is feasible within H3;
  implementing a new system for proving ledger validity would require a separate estimate.
- Account for control of snapshot keys: evidence about a running node must also
  address whether those keys can endorse states outside its validation process.
- Test deviations that preserve the intended payment semantics, changes that
  bypass spending-authorisation or script checks, and outputs that cannot be
  withdrawn to L1. Distinguish one operator disagreeing with an honest validator
  from every operator signing a state produced under different rules.
- Determine which cases cause stalled progress, unauthorised redistribution,
  or failed settlement, and which the existing L1 contract prevents. Distinguish
  detecting a bad state from having an enforceable way to recover funds.
- Publish the required trust assumptions, evidence available before depositing
  and while spending, and any remaining gaps. In particular, explain the reliance
  on an honest operator enforcing the agreed rules and acting during recovery;
  holding spending keys alone does not establish those guarantees.

## Roles and authority

| Role | Keys and responsibility |
| --- | --- |
| Transaction client | Holds spending authority; checks, signs, and submits transactions |
| H2 policy signer | Holds the application account's spending key and enforces an approved budget |
| Head operators | Hold snapshot keys; validate state, monitor L1, settle, and contest |
| Application endpoint | Serves client operations with authentication and request limits; keeps administration separate |
| Explorer | Presents Head observations and service listings; does not receive spending authority or guarantee operator behaviour |

- Delegating operation and delegating spending are separate choices.
- Clients may go offline without blocking other users. Every operator must still
  sign for normal Head progress.
- Protection requires an honest operator enforcing the agreed ledger rules.
  Recovery also needs the latest confirmed state, keys, fee reserves, and chain
  access before the dispute deadline.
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
  transaction submission, verification, recovery after interruptions, and withdrawal.
- By M2, map these operations to the supported node APIs and evidence formats.
  H3 owns any endpoint adapters needed to serve the promised client operations
  and balance evidence while keeping administration separate. Include their
  effort in H3's estimate; H2 owns the x402 service and task/payment records.
- Expose deposit construction and submission for both applications and the wallet.
  H4 owns the wallet's initiation and approval flow; H3 owns the shared operations.
- Support an interactive signer for the reference client and H2's separately
  authorised policy signer. H2 owns spending permissions, task records, and
  receipts. A discovered Head cannot change those permissions.
- Track balances, evidence, and pending actions separately for each Head.
  Choose the source Head for each payment and reconcile pending payments before
  retrying after an interruption. Show deposit and withdrawal status without
  presenting funds across Heads as immediately interchangeable. Keep submission,
  Head confirmation, and L1 settlement distinct.
- Match proof formats to the selected Hydra scripts and snapshot encoding.
- Keep client endpoints separate from node administration. H1 owns foreign-chain
  signing and transaction construction; the shared client covers the Cardano side.

## Verification requirements

| Check | Behaviour |
| --- | --- |
| Identity | Bind evidence to network, Head, scripts, participant keys, and lifecycle |
| Authenticity | Verify snapshot signatures and the commitment covering each output |
| Ledger enforcement | Report which rules and transitions have been independently checked and which remain operator claims or trust assumptions |
| Freshness | Reject regression below the highest verified state; show observation time and uncertainty |
| Completeness | Verify the complete state for supported Head sizes, or label the balance partial |
| Pending changes | Interpret deposits and withdrawals under the supported confirmation rules |
| Failure | Keep the last verified balance and its age; reject unsupported formats |

- An authentic snapshot may be old. A valid proof for one output may omit other funds.
- Snapshot signatures and output membership alone do not establish ledger
  compliance; apply the distinctions from the trust study when presenting evidence.
- Multiple sources can expose disagreement; availability alone does not prove freshness.
- Publish positive and adversarial test vectors. Measure proof size, browser
  verification time, and memory before choosing supported state limits.

## Evaluation and failure checks

- Use two separately configured testnet deployments with different advertised
  service arrangements. Each Head has at least two operator nodes with distinct
  participant keys; exercise at least three client keys across the deployments.
  Team operation is sufficient; describe common ownership accurately.
- Give users spending tasks supported by different Heads. Include existing
  balances in both Heads, a need for an additional deposit, and a recipient
  that cannot accept funds from the Head where the user currently holds them.
  Check whether users choose a suitable source and understand any required movement.
- Test mismatched Head or network identifiers, unsupported or invalid endorsements,
  misleading operator claims, expired listings, and changed endpoints or terms.
  Reject invalid identity bindings and make unsupported claims visible.
- Interrupt a client's network access while others transact. Reconcile its
  pending payments on return.
- Fail a client endpoint while operators remain active. Resume access through another
  endpoint for the same Head without creating duplicate payments.
- Stop an operator. Show stalled progress and exercise operator-led recovery;
  an endpoint change cannot replace the missing snapshot signature.
- Test wrong Heads, changed assets or recipients, missing signatures, stale or
  incomplete evidence, and closure.
- Publish reproducible results for the altered ledger cases above, showing what
  clients can detect and what operators and L1 can enforce. Report unresolved
  verification or recovery gaps explicitly.
- Run five early sessions by M4 to refine discovery around intended spending.
  By M7, eight of ten users should choose suitable Heads, identify their operators
  and trust requirements, and deposit, pay, and withdraw without developer help.
  Include balances in multiple Heads. Record comprehension and task completion
  separately, including ledger claims versus evidence and endpoint failure
  versus operator stall.
- Use the reference client for H3's evaluation. Share sessions with the wallet
  PoC where useful, and report the results for each interface separately.
- With H4, test discovery information passed to the wallet, a deposit initiated
  there, and restoration of the metadata needed to find existing Head balances.
- Release the explorer extension, metadata specification, reusable client code,
  examples, and reproducible tests. Publish usability findings and remaining
  limitations by M9 under the [delivery plan](../05-delivery-plan.md).
