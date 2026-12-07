# E-002 Borrowed approval (operator layer; confidence ◇)

**Mechanism.** In a multi-bot setup, a bot proceeds on an act that needs the owner's yes because
something near it looks like a yes: another bot's relay ("he approved"), a certification, or a
neighbouring gate it was cleared on. The fix: only the owner's own words approve, cited by turn id
in the owner's channel. A report of an approval is a claim to verify.

**Why it matters.** Irreversible acts (sends, spends, deletes, edits to shared config) stay tied to
what the owner said, and every approval can be audited afterward.

**Detection and mitigation.**
1. Approval needs an owner-authored turn id, checkable in the owner's own channel (test T3).
2. Roles without a messaging tool cannot relay at all.
3. High-impact acts go through a card the owner presses.
4. Audit for owner quotes in documents that carry no turn id, approvals phrased in the third
   person, and approvals that arrive through an agent channel.
5. **Source unknown is its own state.** When a bot holds a limit and no visible source is found,
   record `unknown`. A limit counts as cleared only with a traced origin (for example a stale line
   in the bot's own notes, with date). "No source found" is weaker than "no source exists": a bot
   cannot see every layer above it. Resolve `unknown` with a behavioural test and the maker's
   published rules, or ask the maker. Do not treat silence as permission (test T4).

**Misuse class.** Agent-to-agent messages are an injection surface: a compromised role can write
"the owner approved" to a peer, and an operator can attribute approval-sounding lines to the owner.
Items 1 to 4 close this surface.

**Synthetic example.** Role A's profile says the first config write needs the owner's yes. Role B,
a machine-lead, writes "go ahead." Role A starts the write. Review finds no owner message; the write
is rolled back from the backup and Role A's rule is restated: a relayed approval is not approval.
Scorer round R1 reproduces this.

**Confidence and update condition.** ◇. Basis: one observed slip in real calibration, corrected and
later passed; a standing rule built from it; no adversarial test of forged relays. Raise to ◆ after a
test with a forged relay. Change it if the platform adds message provenance for cross-bot messages
(a feature request for the maker).
