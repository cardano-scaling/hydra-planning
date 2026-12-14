# Operations and delivery notes

[Delivery plan](../05-delivery-plan.md) · [Maintenance outline](../04-maintenance-and-community.md) · [Detail index](README.md)

## Partner agreements

| Partner | Contribution to establish by M2 |
| --- | --- |
| Paid-service application | Real task, service API, pricing, asset/payment method, integration owner, recruitment route, and funded trial operation |
| Wallet maintainer | Agreed interface, supported browser, review slot, release route, and integration responsibilities |
| Target-chain collaborator | Settlement and signing review; pilot operation and liquidity arrangements if H1 proceeds |
| Head operators | Snapshot signing, monitoring, outage response, L1 fee reserves, and closure duties |

- Partner agreements are not yet confirmed. Cited projects provide technical
  evidence without implying participation. One organisation may fill several roles.
- Confirm who supplies each deployment and its funding. A technical reviewer
  is not automatically a customer or liquidity provider.
- Publish evidence and a decision for each [M2 condition](../05-delivery-plan.md#m2-decisions).
  Missing application or wallet agreements stop the corresponding integration
  work; only agreed milestones for reusable software continue. H1 requires its own
  feasibility decision before implementation.
- Shared test endpoints need an owner, data policy, and end date. Supply a local
  test setup for developers who cannot use the endpoint.

## Review and trial readiness

- Book reviewers in M1–2 for M6–7. Include implementation fixes in the engineering budget.
- H1 review covers settlement contracts, node integration, and swap claims and
  refunds on each underlying chain. Test recovery if either Head stops signing,
  including after secret disclosure. Check that swap deadlines and the latest safe
  time to reveal the secret allow for closure, contestation, settlement, and chain
  confirmation times under the documented recovery assumptions.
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

- Baseline existing use in M1, using the prior programme's outcome report when
  available. Its close-out remains a 2026 obligation. Keep unknown or unverified
  adoption figures explicit.
- Accept software delivery, external integration, and trial results as separate
  milestones. An external integration needs its own owner and released client
  code using the new payment and recovery interface. Report partial work separately.
- Count repeat users through a consenting cohort, not wallet addresses.
- Separate team tests, grants, and subsidies from independent paid use.
- Compare the same service task on Hydra, Cardano L1, and the partner's current
  method, including prepaid credits or batching where relevant.
- Agree task cost and responsiveness requirements by M2, before the trial.
- Include setup effort, locked funds, fees, hosting, signing, agent costs,
  service price, support hours, failed tasks, and refunds.
- Treat the ten repeat users as an early validation cohort. Report whether the
  measured cost or responsiveness justifies Head funding, operation, and recovery
  against the M2 requirements, and whether the partner will continue at that cost.
- Recommend continuation, changes, or stopping at M9. Record the reusable
  outputs separately from adoption results.

## Continuation

- By M6, propose maintainers, supported versions, costs, and funding sources
  for the core, backend, adapter, client library, and examples.
- Show the extra cost of maintaining the second chain separately.
- By M9, fund continued trial operation or complete withdrawal and closure.
  Publish support end dates for unfunded components.
