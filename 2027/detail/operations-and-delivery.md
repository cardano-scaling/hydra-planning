# Operations and delivery notes

[Delivery plan](../05-delivery-plan.md) · [Maintenance outline](../04-maintenance-and-community.md) · [Detail index](README.md)

## Delivery responsibilities

| Role | Responsibility or contribution |
| --- | --- |
| H1 team | Feasibility, selected-chain integration, swap scripts, and the testnet pilot, including arranging Head and liquidity-provider operation and recovery review |
| H2 team | Agent application, reference service, task and pricing, asset/payment method, testnet hosting, Head operation, and evaluation; define the PoC scope by M2 |
| H3 team | Research on spending and deposit decisions, ledger trust assessment, explorer extension, operator metadata, shared client and required endpoint adapters, testnet deployments, and usability evaluation |
| H4/H5 team | Own the wallet specification, PoC implementation, and evaluation within H4; maintainer coordination, operator guidance, and feedback within H5 |
| External service provider (optional) | Help select a realistic task, supply a service endpoint, or contribute integration and evaluation feedback |
| Wallet collaborator (optional) | Specification feedback, PoC implementation or integration, and review; the core team completes delivery if needed |
| Target-chain collaborator | Settlement and signing review; pilot operation and liquidity arrangements if H1 proceeds |
| Head operators | Snapshot signing, monitoring, outage response, L1 fee reserves, and closure duties |

- Workstream roles are responsibilities within the same three-engineer programme.
  Sequence H3's shared client and required endpoint adapters before the H1,
  H2, and H4 integrations that use them. Record this sequencing in the M2 plan.
- External agreements are not yet confirmed. Cited projects provide technical
  evidence without implying participation. One organisation may fill several roles.
- Confirm who supplies each deployment and its funding. A technical reviewer
  is not automatically a customer or liquidity provider.
- Publish evidence and a decision for H1's [M2 condition](../05-delivery-plan.md#m2-decisions).
  H2's PoC and testnet evaluation proceed with the team's reference service;
  optional external contributions are agreed separately. H4/H5 publish the
  initial wallet specification and PoC plan by M2 and deliver the implementation
  themselves if another team does not. Production wallet release schedules and
  maintainer agreements are not prerequisites for the specification or PoC.
  H1 requires its feasibility decision before implementation.
- Shared test endpoints need an owner, data policy, and end date. Supply a local
  test setup for developers who cannot use the endpoint.

## Review and evaluation readiness

- Book reviewers in M1–2 for M6–7. Include implementation fixes in the engineering budget.
- H1 review covers settlement contracts, node integration, and swap claims and
  refunds on each underlying chain. Test recovery if either Head stops signing,
  including after secret disclosure. Check that swap deadlines and the latest safe
  time to reveal the secret allow for closure, contestation, settlement, and chain
  confirmation times under the documented recovery assumptions.
- H2/H3 review covers signing authority, budget accounting, client permissions,
  proof verification, duplicate payments, and recovery. Include H3's metadata
  authentication, identity bindings, stale or misleading listings, changed
  endpoints, and the distinction between service reachability and Head progress.
- Review H3's ledger trust assessment: acceptable differences from L1, evidence
  of rule enforcement, tests with altered ledger rules, and remaining operator assumptions.
  Distinguish detection by a client from enforceable recovery through the protocol.
- Review H4's wallet specification and PoC for balance presentation, signing consent,
  evidence handling, pending movements, and withdrawal. Include the tentative
  wallet/application boundary, deposits initiated from the wallet using H3's
  discovery information, and any metadata required to rediscover funds.
- Publish reproducible results for H2's spending and recovery acceptance checks:
  concurrent requests, duplicate requests, restarts with pending payments,
  stopping new spending, and withdrawal of remaining funds.
- Include H2's UX comparison of Head snapshot confirmation and L1 settlement
  in the evaluation report, with payment terms and responses identifying the mode.
- Resolve blocking review findings before software releases and H1's pilot.
- Rehearse budget revocation, network interruptions, operator outage, and withdrawal.
- Evaluate H3 on two separately configured testnet deployments, each with at
  least two operator nodes holding distinct participant keys. Record the actual
  ownership of operator keys, including team-controlled deployments.
  Include users with funds in both Heads and tasks requiring a choice of balance
  or an additional deposit. Research how intended spending shapes these choices.
  Check understanding of ledger evidence, operator responsibilities, and recovery
  powers as well as completion of deposits, payments, and withdrawals.
- Share early sessions and participant recruitment with wallet evaluation where
  useful. Report H3 reference-client and H4/H5 wallet PoC outcomes separately.
  The wallet journey can use H3's reference client as its supporting application.
  Check that the PoC implements the proposed wallet behaviour and interfaces;
  shared-client tests alone do not demonstrate that. Record production wallet
  adoption as an additional outcome.
- Test a fresh wallet installation or restoration with funds already in two
  Heads, including funds received without the user's own L1 deposit. Record
  discovery from keys and public data separately from recovery using documented
  metadata restoration or import. Publish the required data and remaining limits.
- Compare deposit initiation from the wallet and from an application, using
  H3's shared operations. Refine the discovery interaction and division of
  responsibilities from the PoC and user feedback.
- Complete H2's testnet evaluation by M9. Start H1's pilot early in M8, preserving
  its four-week testnet window and settlement time before M9 ends.
- If delayed, report the missed evidence target. Do not skip review or assume unfunded support.

## Maintenance practice

- Review the backlog with builders and operators. Prioritise funds, recovery,
  compatibility, and blocked integrations.
- Track core maintenance, wallet specification, and PoC engineering separately
  against the [provisional H4 allocation](../05-delivery-plan.md#capacity-and-budget).
  Include specification, implementation, review, fixes, and evaluation in the
  wallet estimate; keep both core maintenance and wallet delivery committed.
  Track wallet and operator coordination under H5; charge H3's discovery and
  client implementation to H3 once.
- Publish supported node, Cardano, API, and script versions.
- Use the nine monthly progress reports to record supported versions,
  compatibility updates, significant fixes, unresolved regressions, and actual
  effort against the H4 allocation.
- For each of the three quarterly recovery drills, publish the scenario,
  tested versions, procedure, results, supporting evidence, and follow-up actions.
  Track follow-up issues through the same maintenance reports.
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

## Evaluation and adoption evidence

- Baseline existing use in M1, using the prior programme's outcome report when
  available. Its close-out remains a 2026 obligation. Keep unknown or unverified
  adoption figures explicit.
- Accept software delivery, H2's PoC and evaluation, external integration, and
  pilot results separately. H2 includes the team's application and reference
  service. Record any external service integration as an additional outcome,
  identifying its owner and use of the payment and recovery interface.
- Separate team tests, grants, and subsidies from independent paid use.
- Compare the same service task on Hydra, Cardano L1, and a relevant alternative
  such as prepaid credits or batching. Include a collaborator's current method
  where available.
- Set task cost and responsiveness requirements by M2, before evaluation.
- Include setup effort, locked funds, fees, hosting, signing, agent costs,
  service price, support hours, failed tasks, and refunds.
- Separate service and model costs from payment fees and Head operation. Compare
  short and longer sessions, including setup and withdrawal. Estimate whether,
  and after how many requests, Hydra becomes cheaper than each alternative;
  state assumptions and report if no such point is found.
- Report whether the measured cost or responsiveness justifies Head funding,
  operation, and recovery against the M2 requirements.
- Recommend continuation, changes, or stopping at M9. Record the reusable
  outputs separately from adoption results.

## Continuation

- By M6, propose maintainers, supported versions, costs, and funding sources
  for the core, backend, adapter, explorer extension, metadata publication,
  client library, wallet specification and PoC, and examples.
- Show the extra cost of maintaining the second chain separately.
- By M9, fund continued test deployment operation or complete withdrawal and closure.
  Publish support end dates for unfunded components.
