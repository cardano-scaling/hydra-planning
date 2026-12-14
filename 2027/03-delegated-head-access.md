# H3 - Head discovery and delegated access

[Proposal](README.md) ; [Agent applications](02-agentic-applications.md) ; [Design detail](detail/delegated-head-access.md)

## Summary

Help users decide where to deposit and spend their funds across one or more
Heads, based on the applications and recipients they want to pay, the operators,
and the trust required. Investigate what users can verify about the ledger rules
operators enforce and what still relies on trust. Extend the existing Hydra
explorer and build a reference workflow from the delegated Head demonstration
and existing libraries. Evaluate both spending decisions and users' understanding
of their powers and dependencies. The shared client also supports H2's agent payments;
the wallet specification and PoC sit within [H4/H5](04-maintenance-and-community.md#wallet-specification-and-poc).

## Decide where to deposit and spend

- Research how users want to spend their funds and what information helps them
  choose suitable Heads, decide how much to deposit, and use existing balances.
  Use these findings to design the discovery and payment journeys.

- Extend the existing explorer with opt-in listings for Heads offering access
  to external clients.

- Let users inspect a Head's operators and terms before choosing to deposit.
  An open Head is not automatically a service accepting external clients.

- Users may use and hold funds in any number of Heads. A wallet can remember
  a Head's identity and service details and offer a deposit action. Depositing
  places funds in that Head; remembering it does not create protocol membership.

## Operator information and trust

- Work out the trust regime: how users can establish which Cardano ledger
  rules operators actually enforce, which differences from L1 are acceptable,
  and whether others could compromise spending authority or withdrawal to L1.
  Distinguish operator declarations, verifiable evidence, and remaining assumptions.

- Publish a small metadata format linking each Head to operator profiles,
  contact details, client endpoints, fees, and funding and withdrawal
  arrangements.

- Bind declarations to the network, Head, and relevant participant keys.
  Support authenticated updates and expiry, starting with operator-hosted
  metadata registered in the explorer.

- Distinguish chain-derived facts, operator declarations, and observed service
  availability. Key endorsements do not establish an operator's trustworthiness.

- Explain who controls the participant keys, including any declared common
  ownership, and which actions users can take themselves. Show who handles
  withdrawals, outages, and recovery, and how to contact them.

- Users keep their spending keys. Operators sign snapshots and handle L1
  recovery. All operators must sign for normal progress; protection depends
  on an honest operator enforcing the agreed ledger rules and able to act.
  Explain these dependencies before depositing.

## Client workflow

- Start with the intended payment or application. Identify a suitable Head and
  any funds already available there; choose a deposit amount only if more
  funds are needed. Explain any movement required from L1 or another Head.

- Explore passing discovery information to the wallet so it can initiate a
  deposit into a known Head. Design this interaction with the H4/H5 wallet PoC;
  the user still chooses the amount and approves the deposit transaction.

- Deposit and wait until funds are available. Inspect, sign, and submit
  transactions with the user's spending key.

- Show balances and confirmation evidence for each Head. Label stale or
  incomplete results, and reconcile pending transactions after an interruption
  before retrying. Funds in different Heads are not a single spendable balance.

- Request withdrawal and track the return to L1. Explain what the user can
  do if an endpoint fails or an operator stops cooperating.

- Reuse existing libraries for the shared Cardano client interface and
  implementation. H3 owns shared discovery, deposit, submission, verification,
  and withdrawal operations; H4 owns the wallet interface, including deposit
  initiation. H2 owns spending policy and payment records.

## Delivery and evaluation

- By M2, define the spending journeys, ledger trust questions and investigation,
  metadata format, and operator publication workflow. Identify the node APIs,
  evidence formats, and any endpoint adapters needed for the shared client,
  including their effort within H3's allocation.

- Release the explorer extension, metadata specification, reusable client
  software, examples, and reproducible test results. Publish the trust assessment,
  including what can be verified about ledger enforcement and what cannot.

- Demonstrate the journey on two separately configured testnet deployments,
  each with at least two operator nodes holding distinct participant keys.
  Exercise at least three client keys across the deployments. The team can
  operate both Heads; label their ownership accurately.

- Run five early usability sessions by M4. By M7, eight of ten users should
  choose suitable Heads for their intended spending, identify operators and
  trust requirements, and deposit, transact, and withdraw without developer help.
  Include users with funds in more than one Head.

- Test stale or misleading listings, invalid evidence, changed ledger rules,
  network interruptions, endpoint failures, operator stalls, and recovery.
  Check whether users understand the difference between an unavailable endpoint
  and a stalled Head.

- Keep node administration separate from client access. Distinguish transaction
  submission, Head confirmation, and L1 settlement.

- Evaluate discovery and delegated access through H3's reference client, sharing
  software with the H4/H5 wallet PoC. Report delivery and usability for each separately.
