# Roadmap

RVR is a research programme, so this roadmap is organised by **evidence gates**, not by delivery dates.
A phase ends when its gate is passed — or when the programme concludes the gate cannot be passed and
says so. No phase has a promised duration, and no gate has a promised outcome.

**Current phase: 0 — Founding.**

---

## Phase 0 · Founding the question

**Objective.** Establish a research foundation honest enough to be trusted and clear enough to be
argued with.

**Deliverables (this phase).**

- Founding principles, stated with their internal conflicts ([`PRINCIPLES.md`](PRINCIPLES.md)).
- A research question register with falsification criteria ([`research/QUESTIONS.md`](research/QUESTIONS.md)).
- A hypothesis register, all untested ([`research/HYPOTHESES.md`](research/HYPOTHESES.md)).
- A method: pre-registration, baselines, negative results ([`research/METHODOLOGY.md`](research/METHODOLOGY.md)).
- Proposal, experiment, and decision processes ([`proposals/`](proposals/README.md),
  [`experiments/`](experiments/README.md), [`decisions/`](decisions/README.md)).
- An explicit statement that no specification exists ([`specification/`](specification/README.md)).
- A public statement of unresolved legal and governance questions
  ([`LICENSE-STATUS.md`](LICENSE-STATUS.md), [`GOVERNANCE.md`](GOVERNANCE.md)).

**Explicitly not deliverables.** A syntax, a file format, a codec, a parser, a runtime, a benchmark
suite, a product, or a name expansion for RVR.

### Gate A — Foundational review

Passed when:

1. The principles, questions, and methods are internally consistent enough that a competent researcher
   could begin work without asking what the project means.
2. The founder has reviewed and approved the founding materials, including the licence and governance
   direction.
3. At least one external researcher and one external AI agent have attempted a contribution and found
   the process usable.

*If the founder does not approve the foundational framing, the programme does not proceed to Phase 1.*

---

## Phase 1 · Mapping the design space

**Objective.** Replace intuition about universal representation with a defensible map of what is
possible, what is expensive, and what is already known.

**Work.**

- Systematic prior-art review per area, with verified citations
  ([`research/references/`](research/references/README.md)).
- Formal problem statements: what exactly is being optimised, under which constraints, for which class
  of information.
- Comparative study of existing families (textual markup, binary containers, sample-domain codecs,
  learned codecs, semantic/ontology-based systems) **as evidence**, not as templates.
- Explicit enumeration of design axes — determinism, explicitness, layering, model dependence,
  granularity, provenance — and of the positions a candidate design might take on each.
- Adversarial review of at least three candidate *approaches* (not syntaxes).

**Gate B — Design space mapped.**

Passed when:

1. Two independent teams, given the documents, would frame the same core questions and the same
   principal trade-offs.
2. At least three distinct approaches to universal representation are articulated well enough to be
   compared experimentally, and none has been eliminated by argument alone.
3. Every area's key question has either a proposed experiment or a documented reason why no experiment
   is currently possible.

*If Gate B shows that no approach survives without assuming a specific model, the programme enters a
formal reassessment rather than proceeding.*

---

## Phase 2 · Feasibility experiments

**Objective.** Produce the first evidence. Small, pre-registered, adversarial, reproducible.

**Work.**

Experiments must be registered before execution ([`experiments/README.md`](experiments/README.md)) and
must include a stated baseline. Candidate experiment families, none yet approved:

- **Structural overhead** — measure the cost of explicit cross-modal relations against sidecar
  metadata at matched semantic query accuracy.
- **Legibility versus tokens** — measure human editing time and token cost for structurally explicit
  versus implicit encodings of the same content.
- **Declared fidelity** — test whether an approximate-fidelity declaration can be verified cheaply
  against a reference decoder, and what it costs.
- **Model substitution** — measure how far decoding quality degrades when a learned component is
  replaced, as a probe of model dependence.
- **Consumer decode budget** — establish an empirical bound on decoder complexity for a stated class of
  devices.

**Gate C — Feasibility established.**

Passed when at least one of the following is demonstrated, reproducibly, by two independent
contributors, against a strong baseline:

1. A representational property that the legacy landscape cannot provide at equivalent cost; **or**
2. A measured unification benefit that survives honest accounting of encoding, decoding, and
   reconstruction cost; **or**
3. A formal result that constrains the design space in a way that makes the remaining programme
   tractable.

*At Gate C the programme must also record what it has failed to demonstrate. A gate passed by
cherry-picking is a gate failed.*

---

## Phase 3 · Candidate architecture and reference experiments

**Objective.** Converge on a *family* of representations — not a syntax — and test it under realistic
conditions.

**Work.**

- A technical report describing the candidate family, its invariants, and its explicit non-goals.
- Reference experiment suite with published artefacts and reproduction instructions.
- Interoperability probes against at least three legacy format families, including lossless wrapping
  and lossy translation, with measured losses.
- Security analysis of the candidate design ([`SECURITY.md`](SECURITY.md)).
- Archival analysis: what a minimal decoder would have to do, and what happens when optional components
  are absent.

**Gate D — Candidate justified.**

Passed when the candidate family has survived independent replication, adversarial security review,
and a documented attempt to falsify its central claims.

*No specification work begins before Gate D.*

---

## Phase 4 · Specification and conformance

**Objective.** Turn a justified family into a normative document — only now.

**Work.**

- A formal specification with normative and informative sections, conformance levels, and a
  conformance test suite.
- Reference implementations in at least two independent languages.
- Translation profiles for legacy formats, with declared losses.
- Accessibility conformance criteria and consumer-device validation.

**Gate E — Specification ready for external review.**

Passed when independent implementations interoperate on the conformance suite, and the specification's
extension rules have been tested against a deliberately hostile extension proposal.

---

## Phase 5 · Stewardship

**Objective.** Move the standard out of any single organisation's control.

**Work.**

- Transfer of stewardship to a neutral body, or establishment of one.
- Long-term archival deposit of the specification and reference artefacts.
- Ongoing maintenance with published change control.

This phase cannot begin until the legal and governance questions in
[`LICENSE-STATUS.md`](LICENSE-STATUS.md) and [`GOVERNANCE.md`](GOVERNANCE.md) are resolved by the
founder.

---

## Stop conditions

A research programme that cannot stop is not a research programme. The following outcomes would end or
redirect RVR, and would be published as results rather than buried:

| Condition | Consequence |
|---|---|
| Unification overhead exceeds its benefit across all tested fidelity regimes | Publish the measurement; reframe RVR as a study of where unification does and does not pay. |
| Model independence cannot be reconciled with competitive decode quality | Publish the bound; restrict the programme to a narrower class of information. |
| No shared substrate exists across modalities, only a shared envelope | Publish; reposition honestly as a container/interchange study, not a universal language. |
| Semantic fidelity cannot be evaluated reproducibly even in restricted settings | Publish; suspend claims about semantic preservation until the evaluation problem is solved. |
| Security or archival analysis shows the design is unsafe or unarchivable | Publish; withdraw the candidate family. |

## What is deliberately not on this roadmap

- Dates, release numbers, or version milestones for a format.
- A public beta, a product, or a converter tool.
- Commitments to partners, vendors, or platforms.
- A `.rvr` file that does anything. The extension is reserved as a naming convention only.

## Risks

| Risk | Early signal | Mitigation |
|---|---|---|
| The premise is false | Phase 1 shows only an envelope is possible | Say so early; publish the negative result |
| Scope collapse into "a container of files" | Proposals describe wrapping rather than representing | Reject at review; require structural claims |
| Model dependence smuggled in through convenience | Decoding examples require a named checkpoint | Require substitution tests (RQ-602) |
| Community fragmentation before standardisation | Competing private drafts appear | Extension governance (P-12), single proposal register |
| Overclaiming damages credibility | Marketing language in documents | Epistemic labels required by [`docs/epistemic-model.md`](docs/epistemic-model.md) |
| Founder bandwidth | Review bottlenecks | Decision classes in [`GOVERNANCE.md`](GOVERNANCE.md) |
