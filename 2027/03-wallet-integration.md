# H3 — Wallets and delegated Head access

[Proposal](README.md) · [Agent applications](02-agentic-applications.md) · [Design detail](detail/wallets-and-delegated-access.md)

## Delegated Head access

- Users act as transaction senders and signers. They keep their spending keys.
- Operators run nodes, sign snapshots, monitor L1, and handle disputes.
- Clients can disconnect without stopping other users' transactions.
- Delegating Head operation does not grant an agent permission to spend.
  H2's policy signer requires separate approval.

## Deliver

- A supported client workflow built from the existing delegated demonstration.
- One shared Cardano client interface and library, used by the wallet and H2.
  H3 owns this delivery; H2 owns spending policy and payment records.
- One released integration in an existing Cardano browser wallet.
- An update to the existing Head-fund recognition proposal.

## Client workflow

- Connect to an approved Head and network.
- Deposit and wait until funds are available.
- Inspect, sign, and submit transactions without operator keys.
- Verify balances and confirmation evidence. Label stale or incomplete results.
- Reconnect and reconcile pending transactions before retrying.
- Request withdrawal and track the return to L1.

## Essential checks

- Keep node administration separate from the client API.
- Distinguish submission, Head confirmation, and L1 settlement.
- Test multiple clients, disconnections, invalid proofs, endpoint failures,
  operator stalls, and withdrawal.
- All operators must sign for normal progress. Dispute protection needs an
  honest operator with the keys, state, and resources to act in time.
- Spending keys alone do not let clients close or contest a Head independently.
  Changing endpoints cannot bypass a missing operator signature.
