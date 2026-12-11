# Delivery plan, capacity, and acceptance

[Proposal](README.md) · [Research notes](06-research-notes.md)

The programme uses **three engineers for nine months**. M1 is the first funded
month with the team available. The calendar below illustrates a January 2027
start and September 2027 finish; a later start shifts the whole programme.

The nine-month scope retains one additional chain, one asset-pair route, one
agent payment application, one browser wallet, and the shared delegated Head
client interface. It allocates 27 engineer-months, including maintenance and
contingency. The scope limits are:

- One configured cross-chain route with a minimal browser flow and four weeks
  of public-testnet observation.
- One external application and a six-week paid-use trial. A second application
  is a stretch target.
- One shared Cardano client library used by the wallet and agent application,
  with H3 accountable for delegated-access delivery.
- Four office hours, one workshop, one public presentation, nine monthly reports,
  and three quarterly recovery drills.

Settlement, recovery, and independent review remain acceptance requirements.
The M2 estimates must establish whether implementation and review fixes fit
the allocations; unresolved gaps require a visible scope or funding revision.

## Timeline

| Period | H1: multi-chain | H2: agent applications | H3: wallets and delegated access | H4/H5: continuing work |
| --- | --- | --- | --- | --- |
| M1–2 | Verification and escrow experiments; chain choice; recovery and wallet design | Select task, asset, and x402 transfer method; specify the Hydra option, authorisation, and pricing | Agree contribution with a wallet maintainer; define shared client, proof, and signing interfaces | Compatibility and adoption baselines; partner work; book independent review |
| M3–5 | Restricted Head lifecycle, including contested closure; begin swap and wallet entry in M5 | Repeated payments on Cardano testnet; budgets, receipts, restart recovery, and withdrawal | Early user tests; shared client and verification libraries; development-wallet journey | Releases, support, and workshop |
| M6–7 | Complete cross-chain route and wallet entry; independent review and fixes | External integration, independent review, and mainnet preparation | Existing-wallet integration, delegated-access failure tests, review, and end-to-end user tests | Six-month review; proposed maintenance owners and costs by M6 |
| M8–9 | Reviewed public-testnet route and four weeks of observations | Six-week capped Cardano mainnet trial and adapter release | Shared client release, wallet release support, and trial fixes | Repeat-use evidence; final report; continuation or completed trial closure |

```mermaid
gantt
    title Illustrative nine-month programme
    dateFormat YYYY-MM-DD
    axisFormat %b
    section H1 Multi-chain
    Chain choice and recovery design :h11, 2027-01-01, 2027-03-01
    Restricted Head implementation :h12, 2027-03-01, 2027-06-01
    Swap and wallet entry :h13, 2027-05-01, 2027-08-01
    Independent review and fixes :h14, 2027-06-01, 2027-08-01
    Public testnet and recovery evidence :h15, 2027-08-01, 2027-09-01
    Release support and continuation or closure :h16, 2027-09-01, 2027-10-01
    section H2 Agent applications
    Task and spending controls :h21, 2027-01-01, 2027-03-01
    Testnet payments and recovery :h22, 2027-03-01, 2027-06-01
    Integration and review :h23, 2027-06-01, 2027-08-01
    Six-week capped mainnet trial :h24, 2027-08-01, 2027-09-12
    Trial reporting and continuation or closure :h25, 2027-09-12, 2027-10-01
    section H3 Wallets and delegated access
    Interface and early user tests :h31, 2027-01-01, 2027-05-01
    Shared client and verification libraries :h32, 2027-03-01, 2027-06-01
    Wallet integration and delegated-access review :h33, 2027-06-01, 2027-08-01
    Release and trial support :h34, 2027-08-01, 2027-10-01
    section H4 and H5
    Maintenance and developer support :h4, 2027-01-01, 2027-10-01
    Community and public reporting :h5, 2027-01-01, 2027-10-01
    section Reviews
    Design and scope review :milestone, 2027-02-28, 0d
    Six-month acceptance :milestone, 2027-06-30, 0d
    Trial readiness :milestone, 2027-07-31, 0d
    Final acceptance :milestone, 2027-09-30, 0d
```

These are concurrent workstreams sharing the same team, with effort allocated
below. Overlapping bars share those allocations; they do not imply extra staff.
Trial readiness is assessed before deployment. Start trials at the beginning of
M8 to leave six weeks for paid-use evidence, at least four weeks for the
cross-chain testnet, and time for withdrawal and closure within M9. At the M7
review, check that each deployment's dispute and settlement bounds fit its
reserved closure window. Report shortfalls and any remaining work beyond the
funded period explicitly.

## Acceptance reviews

| Review | Required evidence | If the criteria are unmet |
| --- | --- | --- |
| **M2: design and scope** | Selected chain and native asset pair; executable cost experiments; restricted ledger and recovery design; x402 and delegated-client interfaces; authorisation design; partner status; revised effort estimates | Use the alternative chain if it fits; publish any unresolved commitment and propose a dated scope or funding revision |
| **M6: working foundations** | Real second-chain Head lifecycle and fault tests; swap prototype; x402 compatibility tests and Cardano testnet task with budgets and restart recovery; verified delegated-client and development-wallet journey; maintenance proposals | Record incomplete criteria and revise the remaining three months; retain maintenance capacity and disclose trial dates at risk |
| **M7: trial readiness** | Independent review of the new chain, payment, and shared client components; blocking findings resolved; cross-chain browser journey; wallet development integration; delegated-access failure tests; operator responsibilities, funding caps, and withdrawal rehearsal | Keep the affected work in development or testnet; use contingency for fixes and show the effect on the observation and closure windows |
| **M9: delivery and use** | Versioned releases; four-week cross-chain and six-week application records; wallet release evidence; one external application and repeat use; delegated-access acceptance; recovery results; funded continuation or completed closure | Report each shortfall and remaining cost separately from completed work |

Each deliverable has a repository or versioned release, reproduction instructions,
an accountable engineer, and evidence against these criteria. A second engineer
checks internal acceptance; independent reviewers cover the agreed security
scope. Publish findings when responsible disclosure permits.

## Networks and dependencies

| Delivery | Development and testing | End-of-programme target |
| --- | --- | --- |
| H1 Head and cross-chain route | Local networks, then supported public testnets on both chains | Public testnets only |
| H2 payment application | Existing Cardano-backed Heads on development and test networks | Small Cardano mainnet trial after readiness review |
| H3 wallet and delegated access | Development builds, shared client library, and testnet integrations | Released browser-wallet integration and client library supporting the reviewed Cardano trial |

H2 and H3 use the existing Cardano backend. A delay in H1 does not prevent their
delivery. H2 owns the policy signer and payment workflow; H3 owns the shared
delegated client interface, proof verification, and Cardano wallet experience;
H1 owns the target-chain wallet and key setup. The H3 owner is accountable for
delegated-access acceptance across the wallet and H2 integration. Shared work
is charged once.

Book independent review during M1–2 for work in M6–7. The review includes new
contracts, signature and commitment changes, node integration, HTLC timeouts,
application signing, delegated client permissions and verification, and recovery.
Implementation fixes use stream capacity or contingency; reviewer fees are
separate.

Application partners supply or contract suitable Head operation. The wallet
maintainer controls its own review and release schedule. Record those commitments
by M2 and raise missing commitments then. Reference tools remain useful when
partners slip, but they do not count as external adoption.

## Capacity and budget

One engineer-month is one engineer's allocation for a month, including the normal
delivery duties of that role. The programme total is **27 engineer-months**. These
allocations are a proposed scope budget; the M2 experiments validate the remaining
implementation estimate.

| Allocation | M1–3 | M4–6 | M7–9 | Programme |
| --- | ---: | ---: | ---: | ---: |
| H1 — Multi-chain | 3 | 2.75 | 2.5 | 8.25 |
| H2 — Agent applications | 1.5 | 1.75 | 1.25 | 4.5 |
| H3 — Wallets and delegated access | 1.5 | 1.5 | 1.5 | 4.5 |
| H4 — Maintenance | 2.25 | 2.25 | 2.25 | 6.75 |
| H5 — Community and reporting | 0.5 | 0.5 | 0.5 | 1.5 |
| Contingency | 0.25 | 0.25 | 1 | 1.5 |
| **Total** | **9** | **9** | **9** | **27** |

Maintenance retains 25% of team capacity. H3's allocation includes the shared
delegated client work; it is not an additional unfunded workstream. The 1.5
engineer-month contingency is concentrated in the final quarter for review fixes,
integration delays, and recovery support.

Assign a primary owner for protocol and chain work, one for application payments,
and one for wallet and core integration. All three share maintenance, review,
documentation, and partner duties. Named assignments must reflect the team's
actual skills in Haskell, target-chain contracts, Rust, and wallet integration.

The budget contains no additional product manager, community employee, or
unpriced implementation team. Partner contributions are listed as dependencies;
external security reviewers provide specialist assessment, not extra feature
capacity. Normal leave and coordination must fit within the three-person term.

| Cost item | Pricing basis |
| --- | --- |
| Team | 27 engineer-months at the agreed blended monthly engineering cost |
| Independent review | Quotes for the H1 protocol/contracts/integration scope and H2/H3 payment/signing/delegated-access scope |
| Infrastructure | Nine months of development and test deployments, CI, monitoring, and required chain data services |
| Trial expenses | L1 fees and any agreed contribution to partner operating costs |
| Community expenses | One practical workshop and one public presentation, using online delivery where suitable |

**Funding requested = team cost + independent review + infrastructure + trial
expenses + community expenses.** Rates and supplier quotes remain to be agreed;
the currency amount is pending.

Contingency is already included in the 27 engineer-months. Show any trial liquidity
or recoverable capital separately, with its owner and return conditions. If the
request is in ADA, publish the conversion basis and treatment of exchange-rate
movement in the final budget.

## A six-month funding phase

The preferred commitment is nine months. If funding is split, an initial
six-month phase uses **18 engineer-months**, including 4.5 for maintenance,
one for community work, and 0.5 contingency.

| Stream | Acceptance at six months | Requires the final three months |
| --- | --- | --- |
| H1 | Chain decision, cost and recovery evidence, restricted second-chain Head lifecycle, and swap prototype | Completed route and wallet entry, independent review and fixes, public-testnet release, and four-week observation period |
| H2 | Cardano testnet paid-service workflow, x402 Hydra interface and compatibility tests, controlled spending, receipts, and recovery | Reviewed mainnet trial, sustained use, and wider release support |
| H3 | Recognition proposal update, shared client and verification libraries, and development-wallet journey | Completed delegated-access failure tests and review, maintainer release, trial support, and adoption evidence |
| H4/H5 | Supported core, two recovery drills, partner work, three office hours, one workshop, six reports, and maintenance proposals | Continuing support, one recovery drill, remaining events, and final adoption and maintenance reports |

The final three-month phase uses the remaining **nine engineer-months**. If
continuation is not secured, reserve time for documentation, withdrawal, and
closure within M6 and disclose any effect on first-phase delivery. The first
phase provides a reproducible foundation and evidence for a funding decision;
it does not deliver the full nine-month outcome.

## Scorecard

Baseline usage and performance in M1. These are programme targets, not claims
about current adoption.

| Measure | Target | Acceptance evidence |
| --- | --- | --- |
| Additional settlement chain | One restricted Head implementation with two participants | Shared release, real lifecycle, contested closure, and fault tests |
| Cross-chain route | One native-asset/ADA pair and one-hop swaps, observed for four consecutive weeks on public testnets | Browser entry, confirmed swaps, refunds, recovery records, and full cost report |
| Agent payment application | One externally operated Cardano mainnet application using the 2027 integration | Versioned x402 Hydra specification and client/server tests submitted upstream; readiness record, controlled budgets, receipts, withdrawal, and trial findings |
| Repeated paid use | Completed paid tasks every week for six consecutive weeks; at least ten users active in four separate weeks | Consenting cohort; team, test, and subsidised activity identified separately |
| Reusable integration | One external application adopts the 2027 interface; a second, preferably new to Hydra, is a stretch target | Independent owner and client code completing the payment and recovery workflow; published compatibility tests and earlier deployments reported as the baseline |
| Delegated Head access | At least three independently keyed clients use a Head with at least two operators, through the shared H2/H3 interface | Funding, client-held signing, submission, verified confirmation, withdrawal, disconnect/reconnect, endpoint failure, and operator-led recovery tests; no operator keys issued to clients |
| Wallet adoption | One released integration in an existing Cardano browser wallet | Public release, maintainer acceptance, verified balances, signing, and withdrawal |
| Usability | Five early sessions by M4; at least eight of ten users complete the journey without developer help by M7 | Observed results, failures, and fixes; the later journey includes stopping agent spending |
| Maintenance | Monthly support and compatibility reporting; three quarterly recovery drills | Supported versions, response times, priority backlog, and drill results |
| Community | Four office hours, one workshop, one public presentation, nine reports | Materials, participation, and integration follow-up |
| Continued operation | Maintenance ownership and costs proposed by M6; funded continuation or completed closure by M9 | Component owners, support dates, trial expenses, and closure evidence where needed |

Transaction volume and testnet balances describe activity, not demand. Report
fees, locked funds, operator effort, and time to complete a user task alongside
usage. Avoid counting multiple wallets as multiple people.

## Risks and scope control

| Risk | Early evidence | Response |
| --- | --- | --- |
| New-chain verification or recovery exceeds the budget | M2 experiments or estimates fail the selected bounds | Assess the alternative candidate; seek an explicit revision if neither fits |
| Port or payment code has a security flaw | Fault tests or independent review find a blocker | Fix and review before the affected trial; report schedule impact |
| No suitable wallet or application partner | No named owner or agreed contribution by M2 | Recruit alternatives and disclose the adoption milestones at risk |
| Core maintenance exceeds 6.75 engineer-months | Incidents or compatibility changes consume the allowance | Use contingency, then revise feature dates while preserving support |
| Delegated client work exceeds its shared allocation | M2 interface design or early integrations expose missing verification or recovery work | Keep one Cardano client library and one wallet; cost additional work explicitly and revise scope before committing |
| Users prefer existing payment methods | Early interviews or trial data show little benefit | Address the measured friction; publish the result before funding more features |
| The payment standard changes, or the partner needs another protocol | x402 or partner requirements change during M1–2 | Pin the version and keep settlement separate from the HTTP interface; any protocol substitution requires an explicit scope revision |
| Trial operation or liquidity is too costly | Cost comparison and partner discussions | Restrict exposure and state what would be required for continued operation |
| Review or release is late | No confirmed M6–7 review slot or partner release date | Keep readiness requirements, preserve time for closure within M9, and report reduced or unmet trial evidence |

The committed scope already excludes extra chains, a hosting business, multiple
payment applications built by the team, and a new wallet product. A combined
agent-driven cross-chain demo, second external application, additional client
implementations, and additional standards integrations are stretch or follow-on
work.
A missing core deliverable requires a visible revision, rather than substitution
with a smaller demonstration under the same name.
