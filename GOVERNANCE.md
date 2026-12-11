# Governance

> **Status: interim.** This document describes how the repository is currently run, not how it will be
> run if RVR becomes a standard. Several fundamental questions are **unresolved and reserved for the
> founder**. They are listed explicitly at the end, and nothing in this document should be read as
> settling them.

## 1. Current stewardship

RVR is an initiative of **BlackRiver AI Ltd**, founded and currently led by its founder. During the
founding research phase the repository operates under **founder stewardship**:

- The founder holds final authority over the founding principles, the research direction, naming,
  licensing, and any change that constrains future architecture.
- Day-to-day editorial work — merging questions, hypotheses, proposals, experiments, corrections — is
  delegated to maintainers, who may be human or, for mechanical tasks, automated.
- Maintainers act within the rules in this document and in
  [`CONTRIBUTING.md`](CONTRIBUTING.md). They do not hold authority over architecture.

This is an interim arrangement. It exists because a research programme needs a decision-maker while its
premises are still being formed, and because pretending otherwise would be a fiction.

## 2. The intended direction

Subject to founder approval, the programme's stated intent is:

1. **Open specification.** Any future RVR specification should be publicly available, implementable
   without permission or payment, and free of per-implementation royalties.
2. **Neutral stewardship.** As the programme matures, stewardship should move to a structure that no
   single company — including BlackRiver AI — can unilaterally control. Candidate structures include a
   recognised standards body, an independent foundation, or a community trust. The choice is
   unresolved.
3. **Implementation-neutral governance.** No implementation, vendor, or model provider should be able
   to define the standard by fiat.

These are intentions, not commitments that have been made. They are recorded so that the programme can
be held to them.

## 3. Decision classes

Every substantive decision falls into one of three classes. The class determines who may decide and
what evidence is required.

### Class 1 — Editorial and reversible

Examples: adding a question, correcting a reference, clarifying wording, renaming a file, adding an
issue template, merging a completed experiment record.

**Who:** maintainers.
**Evidence:** ordinary review.
**Log:** pull request history. Not recorded as an ADR unless it changes a convention.

### Class 2 — Institutional and structural

Examples: adopting a code of conduct revision, adopting a citation policy, introducing a review
process, creating a new research area, changing the decision-class definitions.

**Who:** founder, after public discussion, or maintainers with explicit founder delegation.
**Evidence:** a proposal, a discussion period, and a written rationale.
**Log:** an ADR in [`decisions/`](decisions/README.md), plus a governance note where relevant.

### Class 3 — Fundamental

Examples: changing a founding principle; selecting a license; adopting a governance model; naming or
expanding the RVR acronym; defining a syntax, format, or data model; committing to a technical
architecture; transferring stewardship.

**Who:** **the founder alone.** Community input is invited and recorded, but the decision is the
founder's.
**Evidence:** the founder's written rationale, the advice received, and the reasons for departing from
it if applicable.
**Log:** an ADR, marked as a Class 3 decision, and a note in this document if it changes governance.

No maintainer, contributor, agent, or automated process may make a Class 3 decision. A Class 3 change
made without founder approval is invalid and will be reverted.

## 4. How decisions are made in practice

1. **Proposal or issue.** The change is stated, with its motivation.
2. **Discussion.** A minimum comment period applies for Class 2 and 3 matters. There is no fixed
   duration during the founding phase; the founder may close discussion when the arguments have been
   heard.
3. **Advice.** Maintainers and contributors give a recommendation, with reasons. Dissent is recorded.
4. **Decision.** The appropriate authority decides and records the rationale.
5. **Record.** The decision is written down before it is acted on. Undocumented decisions do not exist.

**Consensus is sought, not required.** This is stated plainly because the alternative — claiming
consensus that does not exist — is worse than admitting a decision was made by one person.

## 5. Contribution and review

Review is by technical merit, reproducibility, and evidence. Human and AI contributions are held to the
same standard. See [`CONTRIBUTING.md`](CONTRIBUTING.md) and [`AGENTS.md`](AGENTS.md).

Reviewers must disclose conflicts of interest: employment by a competing standards effort, financial
interest in a format or codec, or authorship of a proposal under review. A disclosed conflict does not
disqualify a reviewer; an undisclosed one does.

## 6. Artificial intelligence in governance

AI systems may contribute research, review, draft documents, and run experiments. They may not:

- hold decision authority in any class;
- vote, sign off, or act as a required approver;
- be the sole accountable party for a contribution.

Every AI-assisted contribution requires an accountable human. The reason is not distrust of machine
judgement; it is that accountability must attach to someone who can be held responsible, and that
requirement is a condition of the programme's credibility.

AI systems may, however, be cited as contributors where their contribution is disclosed — for example,
as the author of an analysis that a human has verified and accepted responsibility for.

## 7. Amendments to this document

This document may be amended by a Class 2 decision, except for the sections on Class 3 authority, which
require a Class 3 decision.

## 8. Unresolved questions — reserved for the founder

The following are **open** and must not be assumed resolved by anything in this repository. They are
tracked here so that they cannot quietly acquire an answer.

| # | Question | Why it matters | Status |
|---|---|---|---|
| G-1 | Which license will govern the repository and any future specification? | Without a license, no rights are granted and contributions cannot be redistributed; with the wrong one, the open-standard intent is compromised. | **Unresolved** — see [`LICENSE-STATUS.md`](LICENSE-STATUS.md) |
| G-2 | What governance model will replace founder stewardship, and when? | Determines whether RVR can credibly claim neutrality (P-01). | **Unresolved** |
| G-3 | Which body, if any, should eventually hold stewardship? | Affects participation by standards bodies, vendors, and researchers. | **Unresolved** |
| G-4 | What does "RVR" stand for, if anything? | Naming is an architectural act; a premature expansion constrains the design. | **Deliberately undefined** |
| G-5 | What is the trademark and naming policy? | Necessary before any conformance programme can exist. | **Unresolved** |
| G-6 | What is the policy on patents and contributions that may be encumbered? | Determines whether the standard can be implemented freely. | **Unresolved** |
| G-7 | Who funds the programme, and under what conditions? | Affects independence and the credibility of neutrality claims. | **Unresolved** |
| G-8 | What is the policy on contributions from parties subject to export controls or sanctions? | Legal exposure for all participants. | **Unresolved** |

Until G-1 and G-2 are resolved, the repository is **not ready for public launch** and must not be
presented as an open standard.

## 9. Dissolution and continuity

If the initiative is discontinued, the repository and any specification artefacts should be transferred
to a neutral archival body rather than deleted, so that the questions and negative results remain
available. This is an intention, not a legal commitment; see G-1 and G-3.
