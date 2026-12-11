# H4 and H5 — Maintenance and community building

[Proposal](README.md) · [Delivery plan](05-delivery-plan.md)

## H4 Maintenance

### Outcome and capacity

Keep the Cardano implementation reliable and supported throughout the programme.
Reserve **6.75 engineer-months, or 25% of the team's nine-month capacity**, for
maintenance. Track this allocation explicitly and conduct one recovery drill
per quarter, for three drills across the programme.

Recent releases show the need for continuing support: Hydra 2.4.1, released a
day after 2.4.0, fixed a critical snapshot-validation vulnerability, and 2.5.0
included Cardano compatibility and operational changes.
[2.4.1 release](https://github.com/cardano-scaling/hydra/releases/tag/2.4.1),
[2.5.0 release](https://github.com/cardano-scaling/hydra/releases/tag/2.5.0).

| Responsibility | Work | Evidence |
| --- | --- | --- |
| Supported releases | Maintain the Cardano, node, and API compatibility matrix; test dependency changes and release fixes | Tested versions, release notes, packages, and upgrade instructions |
| Reliability | Address priority bugs; test deposits, withdrawals, rollbacks, restarts, stalled participants, and settlement | Reproductions, regression tests, and quarterly recovery drills |
| Specification | Keep implementation, protocol specification, Agda, and agreement tests aligned | Reviewed changes with explicit proof and test coverage |
| Developer support | Keep examples and API documentation current; diagnose integration problems | Release-tested examples and resolved or clearly assigned issues |
| Performance | Measure representative application workloads and investigate regressions | Comparable latency, memory, recovery, and settlement-cost results |

New features and their review fixes are charged to H1, H2, or H3. H4 covers
existing functionality, compatibility, and shared maintenance; record work once.

### Support and release practice

Review the backlog monthly with application developers and operators.
Prioritise risks to funds and recovery, broken compatibility, and blocked
integrations. Give accepted issues an owner and a next update date.

During published working hours, aim to acknowledge suspected security or recovery
issues within one working day and triage ordinary reports within five working
days. These are response targets; resolution depends on the issue. Use the
existing private reporting process for vulnerabilities.
[Security policy](https://github.com/cardano-scaling/hydra/security/policy).

Test the documented lifecycle and upgrade path for supported releases. Explain
when Heads must settle before an upgrade, how persistent state is backed up,
and which script versions remain supported. Keep the distinction between model
proofs, assumptions, and implementation tests clear.

Application teams already write their own procedures. Masumi publishes runbooks
for the 2.4.1 upgrade, contest monitoring, and recovery. Fold such operator
experience into the supported operations guidance, so that each new team does
not have to rediscover it.
[Operations guidance](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/how-to/operating-hydra.md),
[Masumi operations guide](https://github.com/masumi-network/masumi-payment-service/blob/bb09ec7273c2f558e0a22dd92383b13786a63925/docs/hydra-operations.md),
[formalisation scope](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/dev/agda.md).

Use a small, repeatable performance suite based on the funded applications.
Include transaction latency, changing output counts, deposits and withdrawals,
resource use, and recovery time. Investigate measured regressions before adding
new benchmark scenarios.

Research within H4 addresses a concrete compatibility, correctness, or performance
question. Broader protocol redesigns need a separate proposal. If maintenance
demand exceeds the allocation, use contingency and revise the feature schedule
openly.

## H5 Community building

### Outcome and capacity

Help independent developers complete useful integrations and stay with them
through their first users. Allocate **1.5 engineer-months** to partner
coordination, teaching, and reporting. Technical integration work remains in
the relevant engineering workstream. The plan has no additional community or
product staff.

Start with the existing Hydra and Layer 2 communities, including Masumi and
other teams with Hydra integration experience. Then work with developers from
the selected network, the x402 community, and the paid-service application.
[Layer 2 working group](https://github.com/cardano-scaling/wg-layer2).

| Period | Work | Target |
| --- | --- | --- |
| M1–2 | Interview application and wallet teams; select a recurring task; agree integration responsibilities | At least six focused conversations; a needs summary and a public partner-status record |
| M3–9 | Support the external paid-service application using the shared delegated client and payment path | One external application adopts the 2027 interface and runs the trial; a second application, preferably new to Hydra, is a stretch target |
| Across nine months | Practical teaching and support | Four office hours, one workshop, and one public technical presentation |
| Monthly | Report delivery, problems, usage, and costs | Nine short reports, with working demonstrations at quarterly reviews |

Make the entry path appropriate for an application developer: connect a client
to a partner's test endpoint, inspect funds, sign and submit a test payment,
verify confirmation, receive a receipt, reconnect, and withdraw. Use H3's
shared delegated client interface and keep client spending keys separate from
operator snapshot keys. Supply a packaged local test environment
when a shared endpoint is unavailable. Use existing Hydra client libraries and
publish a separate guide for operators.
[Existing clients](https://github.com/cardano-scaling/hydra/blob/168acbf347ab68138897a26c64be81a442e536ef/docs/docs/clients.md).

An endpoint used in a tutorial is temporary testing infrastructure. Its funding,
data policy, and end date must be clear. The programme does not create a permanent
hosting service.

Reuse the public delivery tracker and existing standards discussions. Turn
repeated questions into working examples, documentation fixes, and prioritised
issues.
[Delivery tracker](https://cardano-scaling.github.io/hydra-updates/).

### Partner responsibilities

No partner agreement is assumed. Seek the following commitments during proposal
preparation and the first two funded months.

| Partner role | Contribution sought | Dependency |
| --- | --- | --- |
| Paid-service application | Existing user task, service API, pricing, integration owner, and trial operation | H2 use-case validation and real-value trial |
| Browser-wallet maintainer | Shared client and proof-interface feedback, contribution review, and release route | H3 wallet release and delegated-access journey |
| Target-chain collaborator | Settlement and wallet review; prospective application or liquidity interest | H1 design quality and credible path beyond testnet |
| Second application team, if capacity permits | Independent use of the payment interface and feedback on documentation | Stretch evidence of reuse; outside the base acceptance target |

Masumi's existing Hydra integration makes it the lead candidate for the
paid-service role. One organisation may fill more than one role; report that
clearly. A technical reviewer is not automatically an application customer or
liquidity provider.

If a required partner is absent by month 2, publish what can still be delivered
by the funded team, what remains dependent on recruitment, and the effect on
dates. Development tools can remain useful, but they do not fulfil a missing
external adoption target.

### Adoption evidence

Baseline existing use and the main integration problems in month 1. Obtain
consent for user research and keep individual data out of public reports.

An **external application integration** has an owner outside the funded team,
adopts the 2027 payment interface in its own client code, and completes the
payment and recovery workflow. Existing deployments establish the baseline;
they count toward delivery only after adopting the new work. One external
application is the funded acceptance target. Prefer a team new to Hydra for any
second integration. A copied demo without an application owner is insufficient.

A **repeat user** completes a paid task in at least four separate weeks during
the six-week application trial. The trial target is at least ten such users,
with completed paid tasks in every week. Distinguish independent paid use from
team testing, grants, and subsidised activity.

Report setup time, failed tasks, returns after initial onboarding, support hours,
and why a team continues or stops. Include the service's operating costs and
whether it can continue once intensive integration support ends. Workshops and
repository activity describe outreach; they do not establish adoption.

## Ownership after the programme

Estimate the recurring cost of the additional backend in month 2. By month 6,
publish a maintenance plan for the core, new backend, adapter, shared delegated
client and proof libraries, and examples. Identify proposed maintainers,
supported versions, release duties, review costs, and funding sources,
distinguishing commitments from proposals.

Show the extra annual cost of supporting the second chain separately from
Cardano maintenance. Seek contributions from its ecosystem where appropriate;
future support cannot depend on an unnamed partner or an assumed new grant.

Application partners own hosting, participant coordination, support, and trial
funds. By month 9, each trial must have funded continuation or completed
withdrawal and closure. The illustrative September finish requires explicit
coverage for any operation through the remainder of 2027 and into 2028.
Publish an end-of-support date for any component or deployment whose maintenance
remains unfunded.
