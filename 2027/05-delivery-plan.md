# Delivery plan, capacity, and acceptance

[Proposal](Hydra%20Proposal%202027.md) · [Research notes](06-research-notes.md)

The programme uses **three engineers for twelve months**. M1 is the first funded
month with the team available. The calendar below illustrates a January 2027
start; a later start shifts the whole programme.

## Timeline

| Period | H1: multi-chain | H2: agent applications | H3: wallets | H4/H5: continuing work |
| --- | --- | --- | --- | --- |
| M1–2 | Verification and escrow experiments; chain choice; recovery and wallet design | Select task, asset, and x402 transfer method; specify the Hydra option, authorisation, and pricing | Agree contribution with a wallet maintainer; define proof and signing interfaces | Compatibility and adoption baselines; partner work; book independent review |
| M3–6 | Restricted Head lifecycle on a development network, including contested closure | Repeated payments on Cardano testnet; budgets, receipts, restart recovery, and withdrawal | Early user tests; verification library and development integration | Releases, support, first workshop, and six-month report |
| M7–9 | Cross-chain swap and native wallet entry; independent review and fixes | External integration, security review, and mainnet preparation | Existing-wallet integration, maintainer review, and end-to-end user tests | Recovery drill; draft 2028 ownership and cost plan |
| M10–12 | Reviewed public-testnet route and eight weeks of observations | Capped Cardano mainnet trial and adapter release | Release support and trial fixes | Repeat-use evidence; final report; continuation or trial closure |

```mermaid
gantt
    title Illustrative twelve-month programme
    dateFormat YYYY-MM-DD
    axisFormat %b
    section H1 Multi-chain
    Chain choice and recovery design :h11, 2027-01-01, 2027-03-01
    Restricted Head implementation :h12, 2027-03-01, 2027-07-01
    Swap and wallet entry; review :h13, 2027-07-01, 2027-10-01
    Public testnet and recovery evidence :h14, 2027-10-01, 2028-01-01
    section H2 Agent applications
    Task and spending controls :h21, 2027-01-01, 2027-03-01
    Testnet payments and recovery :h22, 2027-03-01, 2027-07-01
    Integration and review :h23, 2027-07-01, 2027-10-01
    Capped mainnet trial :h24, 2027-10-01, 2028-01-01
    section H3 Wallets
    Interface and early user tests :h31, 2027-01-01, 2027-05-01
    Verifier and wallet integration :h32, 2027-05-01, 2027-10-01
    Release and trial support :h33, 2027-10-01, 2028-01-01
    section H4 and H5
    Maintenance and developer support :h4, 2027-01-01, 2028-01-01
    Community and public reporting :h5, 2027-01-01, 2028-01-01
    section Reviews
    Design and scope review :milestone, 2027-02-28, 0d
    Six-month acceptance :milestone, 2027-06-30, 0d
    Trial readiness :milestone, 2027-09-30, 0d
    Final acceptance :milestone, 2027-12-31, 0d
```

These are concurrent workstreams sharing the same team, with effort allocated
below. Trial readiness is assessed before deployment. Starting trials in M10
leaves time for eight weeks of evidence and an orderly closure if needed.

## Acceptance reviews

| Review | Required evidence | If the criteria are unmet |
| --- | --- | --- |
| **M2: design and scope** | Selected chain and native asset pair; executable cost experiments; restricted ledger and recovery design; x402 Hydra interface and authorisation design; partner status; revised effort estimates | Use the alternative chain if it fits; publish any unresolved commitment and propose a dated scope or funding revision |
| **M6: working foundations** | Real second-chain Head lifecycle and fault tests; x402 client/server compatibility tests and Cardano testnet task with budget enforcement and restart recovery; verified development-wallet journey | Record incomplete criteria and revise the second-half plan; retain maintenance capacity |
| **M9: trial readiness** | Review of the new chain and payment components; blocking findings resolved; cross-chain browser journey; wallet integration; operator responsibilities, funding caps, and withdrawal rehearsal for mainnet | Keep the affected work in development or testnet; use contingency for fixes and show the effect on the observation window |
| **M12: delivery and use** | Versioned releases; eight-week trial records; wallet release evidence; independent integrations and repeat use; recovery results and maintenance or closure plans | Report each shortfall and remaining cost separately from completed work |

Each deliverable has a repository or versioned release, reproduction instructions,
an accountable engineer, and evidence against these criteria. A second engineer
checks internal acceptance; independent reviewers cover the agreed security
scope. Publish findings when responsible disclosure permits.

## Networks and dependencies

| Delivery | Development and testing | End-of-programme target |
| --- | --- | --- |
| H1 Head and cross-chain route | Local networks, then supported public testnets on both chains | Public testnets only |
| H2 payment application | Existing Cardano-backed Heads on development and test networks | Small Cardano mainnet trial after readiness review |
| H3 Cardano wallet | Development builds and testnet integrations | Released wallet integration and support for the reviewed Cardano trial |

H2 and H3 use the existing Cardano backend. A delay in H1 does not prevent their
delivery. H2 owns the signer and payment workflow; H3 owns proof verification and
the Cardano wallet experience; H1 owns the target-chain wallet and key setup.

Book independent review during M1–2 for work in M7–9. The review includes new
contracts, signature and commitment changes, node integration, HTLC timeouts,
and application signing and recovery. Implementation fixes use stream capacity
or contingency; reviewer fees are separate.

Application partners supply or contract suitable Head operation. The wallet
maintainer controls its own review and release schedule. Record those commitments
by M2 and raise missing commitments then. Reference tools remain useful when
partners slip, but they do not count as external adoption.

## Capacity and budget

One engineer-month is one engineer's allocation for a month, including the normal
delivery duties of that role. The annual total is **36 engineer-months**. These
allocations are a proposed scope budget; the M2 experiments validate the remaining
implementation estimate.

| Allocation | M1–3 | M4–6 | M7–9 | M10–12 | Year |
| --- | ---: | ---: | ---: | ---: | ---: |
| H1 — Multi-chain | 3 | 3 | 3 | 3 | 12 |
| H2 — Agent applications | 2 | 2 | 1 | 1 | 6 |
| H3 — Wallets | 1 | 1 | 1 | 1 | 4 |
| H4 — Maintenance | 2.25 | 2.25 | 2.25 | 2.25 | 9 |
| H5 — Community and reporting | 0.5 | 0.5 | 0.5 | 0.5 | 2 |
| Contingency | 0.25 | 0.25 | 1.25 | 1.25 | 3 |
| **Total** | **9** | **9** | **9** | **9** | **36** |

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
| Team | 36 months at the agreed blended monthly engineering cost |
| Independent review | Quotes for the H1 protocol/contracts/integration scope and H2/H3 payment/signing scope |
| Infrastructure | Development and test deployments, CI, monitoring, and required chain data services |
| Trial expenses | L1 fees and any agreed contribution to partner operating costs |
| Community expenses | Two practical workshops and one public presentation, using online delivery where suitable |

**Funding requested = team cost + independent review + infrastructure + trial
expenses + community expenses.** Rates and supplier quotes remain to be agreed;
the currency amount is pending.

Contingency is already included in the 36 engineer-months. Show any trial liquidity
or recoverable capital separately, with its owner and return conditions. If the
request is in ADA, publish the conversion basis and treatment of exchange-rate
movement in the final budget.

## A six-month funding phase

The preferred commitment is twelve months. An initial six-month phase uses
**18 engineer-months**, including 4.5 for maintenance, one for community work,
and 0.5 contingency.

| Stream | Acceptance at six months | Requires the second phase |
| --- | --- | --- |
| H1 | Chain decision, cost and recovery evidence, and restricted second-chain Head lifecycle | Cross-chain swap, completed wallet entry, independent implementation review, public-testnet release, and observation period |
| H2 | Cardano testnet paid-service workflow, x402 Hydra interface and compatibility tests, controlled spending, receipts, and recovery | Reviewed mainnet trial, sustained use, and wider release support |
| H3 | Recognition proposal update, verification library, and development-wallet journey | Maintainer release, trial support, and adoption evidence |
| H4/H5 | Supported core, recovery exercises, partner work, three office hours, one workshop, and six reports | Continuing support, the remaining events, and final adoption and maintenance reports |

If continuation is not secured, finish documentation, withdrawal, and closure
within M6. The first phase provides a reproducible foundation and evidence for
a funding decision; it does not deliver the full twelve-month outcome.

## Scorecard

Baseline usage and performance in M1. These are programme targets, not claims
about current adoption.

| Measure | Target | Acceptance evidence |
| --- | --- | --- |
| Additional settlement chain | One restricted Head implementation with two participants | Shared release, real lifecycle, contested closure, and fault tests |
| Cross-chain route | One native-asset/ADA pair and one-hop swaps, observed for eight weeks on public testnets | Browser entry, confirmed swaps, refunds, recovery records, and full cost report |
| Agent payment application | One externally operated Cardano mainnet application using the 2027 integration | Versioned x402 Hydra specification and client/server tests submitted upstream; readiness record, controlled budgets, receipts, withdrawal, and trial findings |
| Repeated paid use | Completed paid tasks every week for eight consecutive weeks; at least ten users active in four separate weeks | Consenting cohort; team, test, and subsidised activity identified separately |
| Reusable integration | Two external applications adopt the 2027 interface; at least one team is new to Hydra | Independent owners and client code completing the payment and recovery workflow; earlier deployments reported as the baseline |
| Wallet adoption | One released integration in an existing Cardano browser wallet | Public release, maintainer acceptance, verified balances, signing, and withdrawal |
| Usability | Five early sessions by M4; at least eight of ten users complete the journey without developer help by M9 | Observed results, failures, and fixes; the later journey includes stopping agent spending |
| Maintenance | Monthly support and compatibility reporting; four recovery drills | Supported versions, response times, priority backlog, and drill results |
| Community | Six office hours, two workshops, one public presentation, twelve reports | Materials, participation, and integration follow-up |
| Continued operation | Maintenance ownership and costs proposed by M9; continuation or closure decided by M12 | Component owners, support dates, trial expenses, and closure evidence where needed |

Transaction volume and testnet balances describe activity, not demand. Report
fees, locked funds, operator effort, and time to complete a user task alongside
usage. Avoid counting multiple wallets as multiple people.

## Risks and scope control

| Risk | Early evidence | Response |
| --- | --- | --- |
| New-chain verification or recovery exceeds the budget | M2 experiments or estimates fail the selected bounds | Assess the alternative candidate; seek an explicit revision if neither fits |
| Port or payment code has a security flaw | Fault tests or independent review find a blocker | Fix and review before the affected trial; report schedule impact |
| No suitable wallet or application partner | No named owner or agreed contribution by M2 | Recruit alternatives and disclose the adoption milestones at risk |
| Core maintenance exceeds nine engineer-months | Incidents or compatibility changes consume the allowance | Use contingency, then revise feature dates while preserving support |
| Users prefer existing payment methods | Early interviews or trial data show little benefit | Address the measured friction; publish the result before funding more features |
| The payment standard changes, or the partner needs another protocol | x402 or partner requirements change during M1–2 | Pin the version and keep settlement separate from the HTTP interface; any protocol substitution requires an explicit scope revision |
| Trial operation or liquidity is too costly | Cost comparison and partner discussions | Restrict exposure and state what would be required for continued operation |
| Review or release is late | No confirmed review slot or partner release date | Move the affected milestone and report a shorter observation period honestly |

The committed scope already excludes extra chains, a hosting business, multiple
payment applications built by the team, and a new wallet product. A combined
agent-driven cross-chain demo and additional standards integrations are optional.
A missing core deliverable requires a visible revision, rather than substitution
with a smaller demonstration under the same name.
