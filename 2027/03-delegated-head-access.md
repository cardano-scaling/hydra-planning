# H3 - Head discovery and delegated access

[Proposal](README.md) ; [Agent applications](02-agentic-applications.md) ; [Design detail](detail/delegated-head-access.md)

## Summary

Help users find Heads they can use, understand who operates them and what they
must trust, and fund, use, and withdraw from a Head without running a node.
Extend the existing Hydra explorer with operator listings and connection details,
and build a reference client workflow from the delegated Head demonstration and
existing libraries. Evaluate whether users can complete the journey and understand
their powers and dependencies. The shared client also supports H2's agent payments;
wallet integration sits within [H4/H5](04-maintenance-and-community.md#wallet-integration).

## Find a Head

- Extend the existing explorer with opt-in listings for Heads offering access
  to external clients. Show their purpose, network, supported assets or
  applications, and admission requirements.

- Show whether operators are accepting users and deposits, alongside the
  observed Head state and the time of the latest service check.

- Let users inspect a Head's operators and terms before choosing to connect.
  An open Head is not automatically a service accepting external clients.

## Operator information and trust

- Publish a small metadata format linking each Head to operator profiles,
  contact details, client endpoints, fees, and funding and withdrawal arrangements.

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
  on an honest operator able to act. Explain these dependencies before funding.

## Client workflow

- Discover a suitable Head, inspect its operators and terms, and approve its
  connection details. Connecting as a client does not make the user a
  snapshot-signing participant or grant spending permission.

- Deposit and wait until funds are available. Inspect, sign, and submit
  transactions with the user's spending key.

- Show balances and confirmation evidence, label stale or incomplete results,
  and reconcile pending transactions after reconnection before retrying.

- Request withdrawal and track the return to L1. Explain what the user can
  do if an endpoint fails or an operator stops cooperating.

- Reuse existing libraries for the shared Cardano client interface and
  implementation. H3 owns connection, funding, submission, verification, and
  withdrawal; H2 owns spending policy and payment records.

## Delivery and evaluation

- By M2, define the metadata format, operator publication workflow, trust
  explanations, and client handoff. Confirm the scope fits H3's allocation.

- Release the explorer extension, metadata specification, reusable client
  software, examples, and reproducible test results.

- Demonstrate the journey on two separately configured testnet deployments,
  with at least three client keys and two operator nodes. The team can operate
  both deployments; label their ownership accurately.

- Run five early usability sessions by M4. By M7, eight of ten users should
  find a suitable Head, identify its operators and recovery dependencies,
  and fund, transact, and withdraw without developer help.

- Test stale or misleading listings, invalid evidence, client disconnections,
  endpoint failures, operator stalls, and recovery. Check whether users
  understand the difference between an unavailable endpoint and a stalled Head.

- Keep node administration separate from client access. Distinguish transaction
  submission, Head confirmation, and L1 settlement.

- Deliver discovery and delegated access independently of a wallet release.
  Report software delivery and usability outcomes separately.
