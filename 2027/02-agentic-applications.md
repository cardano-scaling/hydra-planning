# H2 — Agent applications

[Proposal](README.md) · [Wallets and delegated access](03-wallet-integration.md)

## Outcome

Let an agent buy a service repeatedly within a budget the user approves once.
Deliver one complete application, the Hydra adapter operations it needs, and a
partner-run trial on Cardano.

For example: "Check these records using this data service, spend at most 5 ADA,
and stop this evening." The user selects the provider and approves the amount.
The agent requests work as needed. A separate signing component checks each
payment against the approved limits, and the application records both payments
and service results. The user can stop further spending and withdraw the
remaining balance.

This workload plays to Hydra's strengths: many small payments between
accounts in a funded Head, each confirmed without waiting for blocks and with
no per-payment L1 fee. Masumi has implemented this pattern
(see below). H2 makes it reusable: a standard payment interface,
user-approved budgets, and receipts that other agent platforms can adopt. The
adapter's proposed two-user token swap informs the transaction design.

## Starting point and reuse

**Masumi provides implementation and operating experience.** Its payment service
uses two-party Heads and supports its payment contracts through the same API as
its L1 payments. Published evidence includes preprod benchmarks, reported
mainnet settlement records, operating guidance, and an integration security
assessment. The benchmark figures measure transaction performance; they do not
establish the cost or reliability of a complete paid service task. The
[research notes](06-research-notes.md#application-and-wallet-findings) record
those distinctions and the issues found during testing.
[Milestone report](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-l2-milestone4-report.md),
[benchmark report](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-l2-benchmark-report.md),
[operations guide](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-operations.md),
[security assessment](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/audits/Hydra-Integration-Security-Assessment-October-2026.pdf).

At commit `f23946d`, the adapter exposes A2A discovery and `head-state`.
It has internal Hydra query, submission, and observation code; public payment
operations, authentication, and durable task handling remain work to deliver.
[Pinned API](https://github.com/cardano-scaling/hydra-adapter/blob/f23946d651d2ccb16664aeb371e4260c4d00e9d9/docs/api.md),
[adapter README](https://github.com/cardano-scaling/hydra-adapter/blob/f23946d651d2ccb16664aeb371e4260c4d00e9d9/README.md).

Use the existing A2A interface and Hydra client libraries. Agree the payment
operations with the first application partner rather than building a general
agent framework.
[A2A specification](https://a2a-protocol.org/latest/specification/),
[Hydra clients](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/clients.md).

**Payment standard.** Build one Hydra payment option for x402, the HTTP payment
standard. Its Cardano scheme provides transaction and signing formats to reuse,
but its verification rules and confirmation policy target L1. A Hydra option
needs different state queries and confirmation evidence; changing the submission
endpoint alone is insufficient.
[x402](https://docs.x402.org/introduction),
[x402 Cardano scheme](https://github.com/coinbase/x402/blob/0e6e8c55d86b4f14234fb6e49a4052074fb93e57/specs/schemes/exact/scheme_exact_cardano.md),
[A2A x402 extension](https://github.com/google-agentic-commerce/a2a-x402).

By M2, select one transfer method and one asset with the application partner,
seek review from the x402 Cardano maintainers, and pin the interface version.
Publish the Head and network identifiers, payment requirements, confirmation
evidence, and retry rules. Clients and services explicitly opt into this
settlement option; an L1 confirmation requirement cannot be satisfied by a Head
snapshot. Use H3's verification work where applicable.

The funded output is a versioned specification, working client and server
integration, and shared compatibility tests, submitted upstream. Upstream
acceptance is an external dependency. The **4.5 engineer-month** allocation covers
this one payment path, spending controls, recovery, and one external application
over nine months, reusing H3's shared delegated Head client interface.
AP2 authorisation, additional transfer methods, and other payment standards
are separate extensions.

## Application design

```mermaid
flowchart TB
    User["User: approves provider, budget and expiry"] --> Signer["User-controlled policy signer"]
    User --> Agent["Agent: requests paid tasks"]
    Agent --> Adapter["Adapter: requests, limits and durable task records"]
    Adapter <-->|"Check and sign each payment"| Signer
    Adapter <-->|"Submit and verify"| Client["Shared delegated Head client"]
    Client <-->|"Client API and confirmation evidence"| Head["Operator-run Cardano Hydra Head"]
    Adapter <-->|"x402 payment request, price and result"| Service["Paid service"]
    Head --> Receipt["Receipt: payment and service status"]
    Service --> Receipt
    Receipt --> User
```

The reference design uses a separately funded account and a user-controlled
signing process. The agent receives access to payment operations, while the
signer keeps the spending key outside the model and its messages. The main
wallet funds the account; the application explains its ownership, backup,
and recovery.

H2 uses the [delegated Head workflow](03-wallet-integration.md#delegated-head-access)
for funding, transaction submission, confirmation, reconnection, and withdrawal.
The application acts as a transaction client; operators retain snapshot-signing
and dispute responsibilities. H3 owns the shared interface and verification
library. H2 adds the policy signer, budget accounting, and service-task lifecycle.
A person can use the same interface with individual wallet approvals, without
granting an agent spending authority.

The signer checks permitted recipients, asset identifiers, price per request,
total spend, fees, and expiry. A small account balance bounds exposure if the
signer is compromised. The policy adds restrictions while that component behaves
correctly; it is not an on-chain guarantee against a stolen signing key.
Select and review the exact key-storage and authorisation mechanism by month 2.

For the first application, use one asset and one service provider: ADA, or one
native token selected with the partner. If a stablecoin is chosen, document its
issuer and redemption assumptions, identify it by policy and asset name, and
include the ADA needed for settlement. Maintain funded balances that can settle
on L1; avoid creating a separate output too small
to settle for every request. Hydra's older pay-per-use sketch is useful context,
but needs a current implementation and tests.
[Pay-per-use sketch](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/use-cases/payments/pay-per-use-api/index.md).

## Payment and task rules

| Requirement | Behaviour |
| --- | --- |
| Authority | Bind each request and budget to the user, account, application, Head, and network |
| Available funds | Wait for the selected deposit confirmation policy and `CommitFinalized` before spending an incremental deposit |
| Budget accounting | Persist approved limits, reserved amounts, and confirmed spending; include pending requests when checking the remaining budget |
| Concurrency | Reserve inputs and spending capacity atomically; recheck state before signing |
| Confirmation | Distinguish requested, signed, submitted, snapshot-confirmed, and settled on L1 |
| Retries | Use stable task and payment identifiers; reconcile ambiguous outcomes before attempting another charge |
| Cancellation | Stop new authorisations promptly; show submitted payments as pending until their outcome is known |
| Expiry and revocation | Enforce them in the signer and application; neither action reverses a payment already signed or submitted |
| Receipts | Link the task, quote, payment evidence, amount, and service-delivery status |
| Withdrawal | Stop new spending, reconcile pending payments, and return the remaining funds through the supported Head procedure |

A timeout alone cannot establish that a signed payment is harmless. Reserve its
budget until it is confirmed, invalidated by ledger evidence, or safely expired
under the applicable validity rules. Test delayed submissions, retries,
concurrent requests, crashes, and policy changes.

A Hydra confirmation proves a payment occurred. It does not prove a service
returned a correct result. Agree a delivery and refund policy with the provider.
The service must recognise a repeated request and return its existing result or
status without charging again. Report disputed or missing service delivery
separately from payment success.

Treat provider messages, tool results, and agent instructions as untrusted input.
They cannot change recipients or spending permissions. Keep node administration
out of the public application API.

## Work and acceptance

| Period | Delivery | Evidence |
| --- | --- | --- |
| M1–2 | Select the task, partner, asset, and x402 transfer method; specify the Hydra option, authorisation, and recovery | Documented user need, partner status, cost baseline, versioned interface draft, and reviewed signer design |
| M3–5 | Working Cardano testnet application and x402 client/server integration using the shared delegated client | User funds an account, approves a budget, completes repeated paid tasks, cancels, and withdraws; compatibility, restart, and overspending tests |
| M6–7 | Independent review, external integration, and mainnet preparation | Review fixes, compatibility tests with the reference clients, delegated-access failure tests, withdrawal rehearsal, and readiness record |
| M8–9 | Capped mainnet trial and supported adapter release | Six-week usage record, repeat-user evidence, incidents, costs, and continuation or completed closure |

H2's working application can use the H3 development integration while the
wallet maintainer completes its release. Public wallet adoption is measured
separately. A combined agent-driven cross-chain application is future work;
neither H1 nor H2 depends on it.

The nine-month commitment covers one external application using the released
interface. A second external application is a stretch target, pursued only if
the core deliveries and support fit the allocation. Start the reviewed trial at
the beginning of M8 to leave six consecutive weeks for paid use and time for
withdrawal and closure within M9. A delay shortens the evidence window and must
be reported; the readiness requirements still apply.

Two follow-on opportunities build on this work, outside the base commitment.
The one-hop HTLC coordination built for H1 could also connect two Cardano Heads
through an intermediary, reducing the need for a direct Head with every
counterparty. This requires liquidity and application integration; the routing
code alone does not extend Masumi's payment contracts. A separate Hydra binding
for x402's `batch-settlement` scheme could support its deferred-redemption model.
[x402 batch settlement](https://github.com/coinbase/x402/blob/0e6e8c55d86b4f14234fb6e49a4052074fb93e57/specs/schemes/batch-settlement/scheme_batch_settlement.md).

## Deployment and responsibility

The application partner provides or contracts the Head operation for its trial.
It names the participant organisations, who signs snapshots, who responds to
outages, who can contest old state, and who pays L1 recovery costs. The team
supports deployment and diagnosis within the allocated integration work.

Application users keep control of their spending authority. Head operators hold
the keys used to agree snapshots. Under the delegated model, normal progress
requires every participant; protection during disputes requires an honest,
equipped participant able to act in time. A user's spending key alone does not
provide independent Head recovery.
[Delegated topology](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/topologies/delegated-head/index.md).

In a two-party Head between the buying and selling sides, as Masumi uses, each
participant protects its own funds. End users who fund an agent through a Head
they do not run rely on the delegated-model assumptions above; the wallet shows
this clearly (H3).

Fund temporary development and test deployments. Do not establish a team-run
hosting product, a service marketplace, or a continuing 24-hour operating
obligation. If a partner cannot provide a suitable deployment, retain the
testnet application and report the mainnet target as unmet.

Before real-value use, require:

- Independent review of the new payment, signing, shared client, and recovery
  paths, with blocking findings resolved.
- Written per-user and total funding caps, approved by the trial owner, plus
  fee reserves and clear consent from participating users.
- Completed budget-revocation, client-disconnection, operator-outage, and
  withdrawal rehearsals.
- A named operator response process, supported versions, and a funded end date
  or continuation agreement.

## Evidence of value

Compare the same recurring task on Hydra, Cardano L1 (including x402's L1
payments on Cardano), and the partner's existing payment method, including
prepaid credits or batching where available. Use Masumi's published results as
reference data, and measure the selected task on the supported release before
claiming an improvement. Include setup effort, deposit and exit fees, locked
funds, operator costs, service price,
signing effort, agent costs, and normal and disrupted completion times. Report
the usage level at which Hydra becomes worthwhile, if one is observed.

The target is one externally operated application using the 2027 payment
integration and completing paid tasks in each of six consecutive weeks, with
at least ten consenting users completing tasks in four separate weeks during
that period. Count people through the consenting trial cohort, not wallet
addresses. Report new and returning users against the M1 baseline, and identify
team use and subsidies separately.

Also report successful and failed tasks, refunds, duplicate-charge incidents,
support effort, and whether the partner will continue at the measured cost.
These results determine the case for wider deployment.
