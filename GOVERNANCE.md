# Governance

> **Status: interim.** This document describes how the repository is run today, while the research is
> being framed. It is deliberately light. Rigour comes from the evidence standards, not from the
> paperwork. Several questions remain reserved for the founder and are listed at the end.
>
> BlackRiver RVR was founded on **11 December 2026** by **Romain Chanas**, founder of BlackRiver AI and
> creator of the RVR research initiative.

## 1. Stewardship

RVR is an initiative of **BlackRiver AI Ltd**, founded and currently led by **Romain Chanas**. During the
founding research phase the repository operates under **founder stewardship**:

- The founder holds final authority over naming, licensing, governance, and any commitment that would
  constrain the future architecture.
- Everyone else — maintainers, contributors, invited researchers, AI agents — may propose, write, test,
  review, and argue without seeking approval in advance.
- Maintainers handle merges and housekeeping. They do not hold architectural authority.

The arrangement exists because a research programme needs a decision-maker while its premises are still
being formed. It is interim: the intent, subject to founder approval, is that a mature RVR would be held
by a neutral body that no single company — including BlackRiver AI — can unilaterally control.

## 2. Decisions, in three classes

### Everyday decisions (Class 1) — no approval needed

Questions, hypotheses, area notes, proposals, experiment registrations and results, corrections, new
tooling, documentation, templates, issue triage.

**Who decides:** anyone may write; maintainers merge. Disagreement is resolved by argument in the pull
request, not by permission.
**Record:** the pull request and its discussion.

### Institutional decisions (Class 2) — maintainers, with the founder informed

Changes to shared process, new research areas, changes to the contribution or review model, additions to
the register conventions, adoption of a citation standard.

**Who decides:** maintainers, after a public discussion in an issue or discussion thread. If the founder
objects, the change waits.
**Record:** an entry in [`decisions/`](decisions/README.md), marked `Class 2`.

### Foundational decisions (Class 3) — founder only

Choosing or changing the licence; naming or expanding the RVR acronym; adopting a governance model or a
stewardship body; committing to an architecture, syntax, data model, or specification; transferring
stewardship.

**Who decides:** the founder, after whatever advice they choose to take.
**Record:** an entry in [`decisions/`](decisions/README.md), marked `Class 3`, with the rationale and the
advice received.

No maintainer, contributor, or automated process may make a foundational decision. A foundational change
made without founder approval is invalid and will be reverted.

## 3. How disagreement is handled

- Argue in the open, on the artefact, with evidence where evidence exists.
- A rejected proposal stays in the repository with the reasons. Deletion destroys the record of what was
  considered.
- Dissent is recorded in the decision entry. A decision that hides its opposition is a weaker decision.
- Consensus is welcome and is not required. Claiming a consensus that does not exist is worse than
  admitting that one person decided.

## 4. Artificial intelligence in governance

AI systems may research, draft, review, run experiments, and argue. They may not:

- hold decision authority in any class;
- vote, sign off, or act as a required approver;
- be the sole accountable party for a contribution.

Every AI-assisted contribution needs an accountable human. That is a credibility requirement, not a
statement about machine capability. AI contributions may be credited where their role is disclosed and a
human accepts responsibility for the result.

## 5. Conflicts of interest

Reviewers and decision-makers disclose employment by a competing standards effort, financial interest in
a format or codec, or authorship of the proposal under review. A disclosed conflict does not disqualify
anyone; an undisclosed one does.

## 6. Amendments

Everyday practice changes as needed. This document changes by an institutional decision, except for the
section on foundational authority, which requires a foundational decision.

## 7. Unresolved — reserved for the founder

These are open and must not be assumed settled by anything in this repository.

| # | Question | Status |
|---|---|---|
| G-1 | Approve the three-license structure in [`LICENSING.md`](LICENSING.md) (Apache 2.0 / CC BY 4.0 / CC0 1.0) | **Approved 2026-12-11** |
| G-2 | What governance model replaces founder stewardship, and when? | Unresolved |
| G-3 | Which body, if any, should eventually hold stewardship? | Unresolved |
| G-4 | What does "RVR" stand for, if anything? | Deliberately undefined |
| G-5 | Trademark registration and naming policy | Unresolved |
| G-6 | Patent policy for the standard and for contributions | Unresolved |
| G-7 | Funding model, and the independence conditions attached to it | Unresolved |
| G-8 | Policy on contributions from parties subject to export controls or sanctions | Unresolved |

The licensing position is settled for the published repository. Until **G-2** and **G-3** are resolved,
the project cannot claim to be governed by anyone other than its founder.

## 8. Continuity

If the initiative is discontinued, the repository and any specification artefacts should be transferred to
a neutral archival body rather than deleted, so that the questions and negative results remain available.
This is an intention, not a legal commitment; see G-1 and G-3.
