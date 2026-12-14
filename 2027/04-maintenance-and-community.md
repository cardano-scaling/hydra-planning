# H4 and H5 - Maintenance and community

[Proposal](README.md) ; [Delivery plan](05-delivery-plan.md) ; [Operating detail](detail/operations-and-delivery.md) ; [Wallet detail](detail/wallet-integration.md)

## Summary

H4 keeps Hydra reliable and compatible with Cardano as both evolve. It covers
releases, security and bug fixes, recovery testing, and keeping the
implementation, specification, and formal model aligned. It also covers
a tentative wallet specification and a working proof of concept (PoC), so
users can see where their funds are, understand signing requests, and track
movements between L1 and Heads. Another team may implement the PoC; the core
team will deliver it if needed.

H5 supports adoption through developer assistance, examples, events, and
public progress reports. It includes seeking application, wallet, and
target-chain collaborators, helping agreed integrations reach release or
evaluation, and identifying maintainers and operating responsibilities for
continued use after the programme. Wallet engineering sits in H4; maintainer
coordination and user feedback sit in H5.

## H4 Maintenance

- Maintain releases, Cardano compatibility, and upgrade guidance.

- Fix priority bugs and support developers.

- Keep the protocol specification, Agda model, and implementation tests aligned.

- Run three quarterly recovery drills. Investigate performance regressions.

- Deliver the wallet engineering described below using H3's shared client.

- Account separately for core maintenance and the wallet specification and PoC
  within H4.

  Charge H1-H3 feature work to its respective workstream.

## Wallet specification and PoC

- Publish a tentative specification for recognising Head-held funds and
  presenting and signing Head transactions in a Cardano wallet. Show L1 funds,
  funds in each Head, pending deposits, and withdrawals without counting
  movements twice.

- Update the existing Head-fund recognition proposal. Reuse H3's Head identity,
  operator information, and verification code. Define the division between
  wallet functions and application functions, and seek feedback from wallet teams.

- By M2, publish the initial draft and define the PoC environment, interfaces,
  implementation responsibilities, and evaluation plan. Budget engineering
  within H4 and coordination within H5 alongside their other commitments.

- Implement the specification as a working testnet PoC in a development wallet,
  reference extension, or prototype integration. The core team owns delivery;
  another team may implement it, with the core team completing the work if needed.

- Publish runnable code, setup instructions, and evaluation results. Revise
  the specification from implementation experience and feedback. Accept the
  specification, working PoC, and usability results separately; adoption in a
  production wallet is an additional outcome.

- Include wallet designs in the five early usability sessions by M4. By M7,
  eight of ten users should identify their funds and complete funding, spending,
  and withdrawal without developer help using the PoC. Share sessions
  with H3 where useful, but report results for each interface separately.

## H5 Community building

- Seek feedback and optional provider collaboration for H2's PoC. Invite wallet
  teams to review the draft specification and help implement the PoC. Establish
  target-chain arrangements in M1-2 alongside H1's feasibility decision.

- Support H2's PoC evaluation, any agreed provider integration, and the wallet
  PoC. Support target-chain work that passes H1's feasibility conditions.

- Publish client examples, a local test setup, and operator guidance.

- Help operators publish Head listings and give feedback on discovery and trust
  explanations. Support H3's research on where users want to spend and deposit,
  its evaluation, and the wallet usability sessions.

- Hold four office hours, one workshop, and one public presentation.

- Publish nine monthly progress reports.

- Record developer feedback and integration effort.
