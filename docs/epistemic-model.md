# The Epistemic Model

RVR's credibility depends less on the strength of its ideas than on the reliability of its distinctions.
This document defines what kinds of statement exist in the repository, where each lives, and what may
be inferred from one to another.

---

## 1. The eight layers

| # | Layer | Home | Answers the question | May contain | May not contain |
|---|---|---|---|---|---|
| 1 | **Founding principles** | [`PRINCIPLES.md`](../PRINCIPLES.md) | What are we committed to? | Values, constraints on acceptable designs, declared conflicts | Evidence claims, implementation choices |
| 2 | **Research questions** | [`research/QUESTIONS.md`](../research/QUESTIONS.md) | What do we not know? | Answerable questions, what would settle them | Answers |
| 3 | **Hypotheses** | [`research/HYPOTHESES.md`](../research/HYPOTHESES.md) | What do we conjecture? | Falsifiable claims, predictions, disconfirming observations | Results |
| 4 | **Experiments** | [`experiments/`](../experiments/README.md) | How would we find out? | Pre-registered procedures, results, threats to validity | Design recommendations |
| 5 | **Findings** | Experiment records; summarised in area notes | What did we learn? | Results within a stated scope, replication status | Generality beyond the measured scope |
| 6 | **Proposals** | [`proposals/`](../proposals/README.md) | What should we consider building? | Design arguments, claims with epistemic labels, evidence plans | Syntax, normative rules |
| 7 | **Decisions** | [`decisions/`](../decisions/README.md) | What have we committed to? | Commitments, consequences, evidence, reversibility | Claims that outrun their evidence |
| 8 | **Specification** | [`specification/`](../specification/README.md) | What is normatively required? | — **does not exist** — | — |

The ladder is ordered. A layer may cite layers below it; a layer may not assert conclusions from layers
above it. The specification layer is empty by design, and remains so until review point D.

## 2. Claim-strength vocabulary

Every substantive claim should be identifiable as one of the following, by location or by explicit
label:

| Label | Meaning | Test of use |
|---|---|---|
| `established` | A result from a verifiable external source that this programme has not produced. | Can a reader open the primary source and find the claim? |
| `hypothesised` | A claim registered as a hypothesis, with a disconfirming observation stated. | Is it in the register, with H-number? |
| `assumed` | A working assumption adopted so that work can proceed. | Is it stated as an assumption, and would the work collapse if it were false? |
| `speculative` | An idea not yet precise enough to test. | Is it labelled, and is it clearly not load-bearing? |
| `open` | A question without a current answer. | Is it in the question register, or explicitly labelled? |
| `measured` | A number produced by a registered experiment with published artefacts. | Is there an EXP record? |
| `decided` | A commitment recorded in a decision record. | Is there an ADR with a class and a rationale? |

`measured` and `decided` are the only labels that permit a capability statement. "RVR supports X" is
valid only with a decision record; "RVR achieves Y" requires a measured result.

### Exploratory work sits outside the ladder

Not everything is a claim. Prototypes, sketches, notebooks, arguments in a discussion, and half-formed
ideas are **exploratory work**, and they are welcome without registration, review, or approval.

The ladder constrains what the project *publishes as knowledge*, not what anyone is allowed to think. The
distinction is practical:

- Exploratory work may be wrong, unreplicated, and untidy. It must not be presented as a finding.
- Anyone may explore without asking. Nobody needs permission to be curious.
- When exploratory work produces a result you want others to rely on, register it and report it — that is
  the only step that requires anything of you.

## 3. Promotion rules

**Question → hypothesis.** A question becomes a hypothesis when a specific, falsifiable claim is
articulated, together with the observation that would contradict it, and the claim is registered.

**Hypothesis → finding.** Through a registered experiment with published artefacts, and independent
review where a reviewer is available. The finding carries the hypothesis's ID and states the scope within
which it holds. A finding reviewed only by its author is labelled `preliminary` and may not be cited as
more than preliminary.

**Finding → proposal.** A proposal may cite a finding, with its scope intact. Generalising from the
finding is a new hypothesis, not a proposal.

**Proposal → decision.** Requires evidence proportionate to the class of decision, and the approval of
whoever owns that class: maintainers for everyday and institutional matters, the founder for foundational
ones ([`../GOVERNANCE.md`](../GOVERNANCE.md)). A decision that would constrain future architecture may not
rest on a single unreplicated result.

**Decision → specification.** Requires review point D and founder approval. No specification text may be
written on the basis of a proposal alone.

**Anything → deletion.** Not permitted for questions, hypotheses, decisions, experiments, or rejected
proposals. Retirement is recorded with a reason.

## 4. Worked example

A claim moving up the ladder, to show what each step looks like:

> **Principle (P-02).** Representation must serve comprehension, not only storage.
>
> **Question (RQ-103).** What is the marginal cost of explicit semantic structure, in bits and in tokens,
> and in which regimes is explicitness nearly free?
>
> **Hypothesis (H-01).** Explicit structure costs less than its nominal size because structural relations
> are predictable from content.
>
> **Experiment (EXP-0001, hypothetical).** Three encodings of a fixed corpus — none, minimal, full
> structure — measured in bits at matched reconstruction quality, repeated across three modalities, with
> a pre-registered decision rule.
>
> **Finding.** Marginal cost of structure declines with corpus size in two of three modalities; in audio,
> it remains proportional. Scope: the tested corpus and encodings.
>
> **Proposal (RP-0001, hypothetical).** A representation that treats structure as a first-class, sparsely
> annotated layer, because annotation is cheap where content is predictable.
>
> **Decision (ADR-0003, hypothetical).** Adopt the annotated structure layer as a design direction for
> further study. Consequences: editing tools must preserve annotations; archival analysis must cover the
> annotation layer. Reversibility: moderate.

Note what did **not** happen: the finding did not become a specification, and the audio exception was
carried forward rather than averaged away.

## 5. Failure modes this model is designed to prevent

| Failure | How it looks | Which layer catches it |
|---|---|---|
| Vision stated as architecture | "RVR will unify all media" in a design document | Layer 2, where the question is still open |
| Speculation cited as evidence | A proposal that cites a blog post and a model's opinion | Layer 4, which requires a registered experiment |
| Evidence generalised beyond its scope | "The approach works" after one corpus | Layer 5, which requires stated scope |
| Premature standardisation | A syntax drafted in week two | Layer 8, which is empty until review point D |
| Silent reversal | A decision quietly changed | Layer 7, which is append-only |
| Authority over evidence | "The founder said so, therefore it is true" | Layer 1 vs Layer 5 — values do not establish facts |
| Metric shopping | A result reported on a metric chosen afterwards | Layer 4 pre-registration |

## 6. What the model cannot do

It cannot make a bad question good. It cannot detect a bias shared by every reviewer. It cannot prevent
a determined author from writing carefully hedged prose that still misleads.

It can, however, make overstatement *visible*: a reader can ask "which layer is this claim in?" and get
a definite answer. That is the whole of its ambition.
