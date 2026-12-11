# Operations and delivery notes

[Delivery plan](../05-delivery-plan.md) · [Maintenance outline](../04-maintenance-and-community.md) · [Detail index](README.md)

## Partner agreements

| Partner | Contribution to establish by M2 |
| --- | --- |
| Paid-service application | Real task, service API, pricing, integration owner, users, and trial operation |
| Wallet maintainer | Interface feedback, supported browser, review slot, and release route |
| Target-chain collaborator | Settlement and wallet review; application or liquidity interest |
| Head operators | Snapshot signing, monitoring, outage response, L1 fee reserves, and closure duties |

- Masumi is a candidate, not a confirmed partner. One organisation may fill several roles.
- Confirm who supplies each deployment and its funding. A technical reviewer
  is not automatically a customer or liquidity provider.
- Record missing commitments and affected milestones at M2.
- Shared test endpoints need an owner, data policy, and end date. Supply a local
  test setup for developers who cannot use the endpoint.

## Review and trial readiness

- Book reviewers in M1–2 for M6–7. Include implementation fixes in the engineering budget.
- H1 review covers settlement contracts, signatures, commitments, node integration,
  and swap timeouts across both dispute paths.
- H2/H3 review covers signing authority, budget accounting, client permissions,
  proof verification, duplicate payments, and recovery.
- Before mainnet: resolve blocking findings, agree per-user and total funding
  caps, obtain user consent, and fund L1 recovery fees.
- Rehearse budget revocation, client disconnection, operator outage, and withdrawal.
- Start trials early in M8. Preserve the four-week cross-chain and six-week
  application evidence windows, plus settlement time before M9 ends.
- If delayed, report the missed evidence target. Do not skip review or assume unfunded support.

## Maintenance practice

- Review the backlog with builders and operators. Prioritise funds, recovery,
  compatibility, and blocked integrations.
- Publish supported node, Cardano, API, and script versions.
- Document backups, restore procedures, and when an upgrade requires closing Heads.
- Use the existing private [security reporting process](https://github.com/cardano-scaling/hydra/security/policy).
- Fold lessons from [Hydra operations guidance](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/how-to/operating-hydra.md)
  and [Masumi's runbooks](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-operations.md)
  into examples and recovery drills.
- Measure representative workloads: latency, memory, growing state, deposit and
  exit costs, and recovery time. Investigate regressions before adding benchmarks.
- Keep abstract model proofs distinct from implementation agreement tests.
  New ledgers and contracts need their own coverage.
  [Formalisation scope](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/dev/agda.md).

## Adoption evidence

- Baseline existing use in M1. An external integration needs its own owner and
  client code using the new payment and recovery interface.
- Count repeat users through a consenting cohort, not wallet addresses.
- Separate team tests, grants, and subsidies from independent paid use.
- Compare the same service task on Hydra, Cardano L1, and the partner's current
  method, including prepaid credits or batching where relevant.
- Include setup effort, locked funds, fees, hosting, signing, agent costs,
  service price, support hours, failed tasks, and refunds.
- Report whether the partner will continue at the measured cost.

## Continuation

- By M6, propose maintainers, supported versions, costs, and funding sources
  for the core, backend, adapter, client library, and examples.
- Show the extra cost of maintaining the second chain separately.
- By M9, fund continued trial operation or complete withdrawal and closure.
  Publish support end dates for unfunded components.
