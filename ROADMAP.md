# Roadmap

RVR is a research programme, so this roadmap is organised by **evidence**, not by dates. A phase ends
when its review point is passed — or when the programme concludes it cannot be passed and says so.

Two rules keep this from becoming a bureaucracy:

- **Exploratory research needs no permission.** You can run an experiment today. The review points
  constrain what the project may *claim* and what it may *commit to*, not what anyone may study.
- **Only foundational commitments require the founder.** Naming, licensing, governance, and any
  specification are founder decisions. Everything else is decided by argument and merged.

**Current phase: 1 — mapping the design space.** The foundation exists; no experiments have been run.

---

## Phase 0 · Founding the question

**Objective.** Establish a research foundation honest enough to be trusted and clear enough to be argued
with.

**Delivered.**

- Founding principles, with their internal conflicts ([`PRINCIPLES.md`](PRINCIPLES.md)).
- A question register with falsification criteria ([`research/QUESTIONS.md`](research/QUESTIONS.md)).
- A hypothesis register, all untested ([`research/HYPOTHESES.md`](research/HYPOTHESES.md)).
- A method: registration, baselines, negative results ([`research/METHODOLOGY.md`](research/METHODOLOGY.md)).
- Proposal, experiment, and decision processes ([`proposals/`](proposals/README.md),
  [`experiments/`](experiments/README.md), [`decisions/`](decisions/README.md)).
- An explicit statement that no specification exists ([`specification/`](specification/README.md)).
- A three-license structure ([`LICENSING.md`](LICENSING.md)).
- A preliminary monochrome identity ([`assets/branding/`](assets/branding/README.md)).

**Review point A — framing approved.** Required before public launch: founder approval of the founding
materials and of the licensing structure. This is a decision about *what the project says it is*, not a
permission for others to work.

---

## Phase 1 · Mapping the design space

**Objective.** Replace intuition about universal representation with a defensible map of what is possible,
what is expensive, and what is already known.

**Work, open to anyone now.**

- Prior-art review per area, with verified citations
  ([`research/references/`](research/references/README.md)).
- Formal problem statements: what is being optimised, under which constraints, for which class of
  information, across which of the twelve objectives.
- Comparative study of existing families — textual markup, binary containers, sample-domain codecs,
  learned codecs, ontology-based systems — **as evidence, not as templates**.
- Enumeration of design axes (determinism, explicitness, layering, model dependence, granularity,
  provenance, depth of unification) and the positions a candidate might take.
- Adversarial review of at least three candidate *approaches*, including at least one that depends on
  standardised neural components and one that does not.

**Review point B — design space mapped.** Two independent teams, given the documents, would frame the same
core questions and the same trade-offs; at least three approaches are articulated well enough to be
compared; every area's key question has either a proposed experiment or a documented reason why none is
possible yet.

*This point does not gate experiments.* Experiments may begin during Phase 1 and are expected to.

---

## Phase 2 · Feasibility experiments

**Objective.** Produce the first evidence. Small, registered, adversarial, reproducible.

Experiments are registered as a public record before they run ([`experiments/README.md`](experiments/README.md)).
Candidate families, none yet approved:

- **Structure overhead** — cost of explicit cross-modal structure against sidecar metadata at matched
  quality (RQ-103).
- **Objective frontier** — four objectives measured at once, to see whether a non-degenerate frontier
  exists (RQ-105, H-10).
- **Legibility versus tokens** — human editing time and token cost for structurally explicit versus
  implicit encodings (RQ-502).
- **Declared fidelity** — whether an approximate-fidelity declaration can be verified cheaply against a
  reference decoder, and what it costs (RQ-701, H-08).
- **Component reproducibility** — can an independently implemented neural component meet conformance
  (RQ-604, H-09).
- **Cross-modal relations** — first-class relations versus sidecar metadata under editing (H-07).
- **Consumer decode budget** — an empirical bound on decoder complexity for a stated device class
  (RQ-303).

**Review point C — feasibility established.** At least one of the following, reproduced by two independent
contributors against a strong baseline:

1. a representational property the legacy landscape cannot provide at equivalent cost;
2. a measured improvement in the objective vector that survives honest accounting of encode, decode,
   and reconstruction cost;
3. a formal result that constrains the space enough to make the rest tractable.

At this point the programme must also record what it failed to demonstrate. A review point passed by
cherry-picking is a review point failed.

---

## Phase 3 · Candidate family

**Objective.** Converge on a *family* of representations — not a syntax — and test it under realistic
conditions.

**Work.**

- A technical report describing the candidate family, its invariants, and its explicit non-goals.
- A reference experiment suite with published artefacts and reproduction instructions.
- Interoperability probes against at least three legacy format families, including lossless wrapping and
  lossy translation, with measured losses.
- Security analysis ([`SECURITY.md`](SECURITY.md)).
- Archival analysis: what a minimal interpreter would have to do, and what happens when an optional or
  required component is absent.
- If the candidate uses neural components: their specification, licensing, versioning, and conformance
  story, tested by an independent reimplementation.

**Review point D — candidate justified.** The family has survived independent replication, adversarial
security review, and a documented attempt to falsify its central claims. **Founder approval is required
before specification work begins** — this is the one gate the founder owns, because a specification is
the point of no return.

---

## Phase 4 · Specification and conformance

**Objective.** Turn a justified family into a normative document — only now.

- A formal specification with normative and informative sections, conformance levels, and a conformance
  suite.
- Reference implementations in at least two independent languages.
- Translation profiles for legacy formats, with declared losses.
- Accessibility conformance criteria and consumer-device validation.

**Review point E — ready for external review.** Independent implementations interoperate on the
conformance suite, and the extension rules have survived a deliberately hostile extension proposal.

---

## Phase 5 · Stewardship

Transfer of stewardship to a neutral body, or establishment of one; long-term deposit of the specification
and reference artefacts; published change control.

This phase cannot begin until the governance questions in
[`GOVERNANCE.md`](GOVERNANCE.md#7-unresolved--reserved-for-the-founder) are resolved by the founder.

---

## Stop conditions

A research programme that cannot stop is not a research programme. The following outcomes would end or
redirect RVR, and would be published as results rather than buried:

| Condition | Consequence |
|---|---|
| Unification overhead exceeds its benefit across all tested fidelity regimes | Publish the measurement; reframe RVR as a study of where unification does and does not pay. |
| Reproducible neural components cannot meet conformance | Publish; restrict normative claims to tolerance-bounded conformance, and say so. |
| No shared substrate exists across modalities, only a shared envelope | Publish; reposition honestly as a container/interchange study. |
| The objective frontier is degenerate | Publish; restrict efficiency claims to specific measured contexts. |
| Semantic fidelity cannot be evaluated reproducibly even in restricted settings | Publish; suspend claims about semantic preservation until the evaluation problem is solved. |
| Security or archival analysis shows the design is unsafe or unarchivable | Publish; withdraw the candidate family. |

## Deliberately not on this roadmap

- Dates, release numbers, or version milestones for a format.
- A public beta, a product, or a converter tool.
- Commitments to partners, vendors, or platforms.
- A `.rvr` file that does anything. The extension is a naming convention only.

## Risks

| Risk | Early signal | Mitigation |
|---|---|---|
| The premise is false | Phase 1 shows only an envelope is possible | Say so early; publish the negative result |
| Scope collapse into "a container of files" | Proposals describe wrapping rather than representing | Reject at review; require structural claims |
| Neural dependence smuggled in through convenience | Decoding examples require a named private checkpoint | Require independent reimplementation (RQ-604) |
| Overclaiming damages credibility | Marketing language in documents | Epistemic labels ([`docs/epistemic-model.md`](docs/epistemic-model.md)) |
| Process outgrows the research | Contributors spend more time on templates than questions | Keep gates on claims, not on exploration |
| Community fragmentation before standardisation | Competing private drafts appear | Extension governance (P-12), one proposal register |
