# H4 and H5 - Maintenance and community

[Proposal](README.md) · [Delivery plan](05-delivery-plan.md) · [Operating detail](detail/operations-and-delivery.md) · [Wallet detail](detail/wallet-integration.md)

## Summary

H4 keeps Hydra reliable and compatible with Cardano as both evolve. It covers
releases, security and bug fixes, recovery testing, and keeping the implementation,
specification, and formal model aligned. It also covers integration in an existing
Cardano browser wallet, so users can see where their funds are, understand signing
requests, and track movements between L1 and Heads.

H5 supports adoption through developer assistance, examples, events, and public
progress reports. It includes seeking application, wallet, and target-chain
collaborators, helping agreed integrations reach release or evaluation, and identifying
maintainers and operating responsibilities for continued use after the programme.
Wallet engineering sits in H4; maintainer coordination and user feedback sit in H5.

## H4 Maintenance

- Maintain releases, Cardano compatibility, and upgrade guidance.
- Fix priority bugs and support developers.
- Keep the protocol specification, Agda model, and implementation tests aligned.
- Test deposits, withdrawals, rollbacks, restarts, and settlement.
- Run three quarterly recovery drills. Investigate performance regressions.
- Deliver the wallet engineering described below using H3's shared client.
- Account separately for core maintenance and wallet integration within H4.
  Charge H1-H3 feature work to its respective workstream.

## Wallet integration

- Target one released integration in an existing Cardano browser wallet.
  Show L1 funds, funds in each Head, pending deposits, and withdrawals without
  counting movements twice. Explain Head transactions before users sign.
- Update the existing Head-fund recognition proposal. Reuse H3's Head identity,
  operator information, and verification code; agree the division between
  wallet functions and application functions with the maintainer.
- By M2, agree the interface, supported browser, review process, release route,
  and responsibilities. Confirm that engineering and evaluation fit within H4,
  and coordination within H5, alongside their other commitments.
- If these [conditions](05-delivery-plan.md#m2-decisions) are unmet, hold
  wallet-specific implementation and report the release as unmet. H3's explorer
  and delegated-access work proceeds independently.
- Accept wallet release and usability separately. A pull request or reference
  extension records partial progress toward release.
- Include wallet designs in the five early usability sessions by M4. By M7,
  eight of ten users should identify their funds and complete funding, spending,
  and withdrawal without developer help using the integration. Share sessions
  with H3 where useful, but report results for each interface separately.

## H5 Community building

- Seek feedback and optional provider collaboration for H2's PoC. Establish
  wallet and target-chain delivery arrangements in M1–2 and report which
  [conditions](05-delivery-plan.md#m2-decisions) are met.
- Support H2's PoC evaluation and any agreed provider integration, alongside
  wallet and target-chain work that passes its conditions.
- Publish client examples, a local test setup, and operator guidance.
- Help operators publish Head listings and give feedback on discovery and trust
  explanations. Support H3's research on where users want to spend and deposit,
  its evaluation, and the wallet usability sessions.
- Hold four office hours, one workshop, and one public presentation.
- Publish nine monthly progress reports.
- Record developer feedback and integration effort.

## Continued operation

- Name maintainers and estimate ongoing costs for each component.
- The team owns H2's PoC hosting, reference service, Head operation, and evaluation.
  An external collaborator may take on an agreed role.
- Fund continued operation or complete withdrawal and closure before support ends.
