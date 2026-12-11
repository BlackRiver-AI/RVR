# Hypothesis Register

A hypothesis is a **falsifiable claim** about the world, stated precisely enough that an experiment
could contradict it. Hypotheses are not proposals, not principles, and not findings. This register is
the only sanctioned home for claims of this kind.

**Status vocabulary:** `untested` · `under test` · `supported` (with scope) · `refuted` · `retired`.

**Rules.**

- No hypothesis may be cited as support for a proposal until at least one experiment record exists in
  [`../experiments/`](../experiments/README.md).
- A hypothesis that has been refuted is never deleted. It stays, with the contradicting evidence.
- A "supported" hypothesis is supported only within its stated scope. Generalisation beyond that scope
  requires a new hypothesis.

---

## H-01 · Explicit structure is nearly free when it is predictable

**Claim.** In a representation of multimodal information, explicit structural annotation costs
substantially less than its nominal size, because structural relations are largely predictable from
content and can be coded at sub-linear marginal cost.

**Rationale.** Structure that can be inferred is redundant; a well-designed representation should pay
only for the unpredictable part of its own organisation.

**Prediction.** Marginal cost of adding structure falls as structure grows, and total cost of an
explicitly structured corpus approaches that of an implicitly structured corpus at matched fidelity.

**Disconfirmed by.** Measurements in which the marginal cost of structure remains proportional to its
nominal size across scales and modalities.

**Related.** RQ-101, RQ-103 · **Status:** untested

---

## H-02 · Legibility and efficiency are Pareto-related, not opposed

**Claim.** Human legibility and machine token efficiency are not in fundamental conflict; they are
related through a Pareto frontier that a single canonical structure can approach, provided the human
and machine views are projections of the same underlying model.

**Rationale.** Most of the apparent conflict comes from formats that duplicate content for two readers
rather than projecting one model twice.

**Prediction.** A projection scheme can be built such that human editing times and token costs are both
improved relative to a naive dual-format baseline, with no content duplication.

**Disconfirmed by.** Evidence that any legibility improvement requires a proportional token-cost
increase, across all tested projection schemes.

**Related.** RQ-104, RQ-502, RQ-501 · **Status:** untested

---

## H-03 · Model dependence can be localised to declared, replaceable components

**Claim.** A representation can be independent of any *particular* model while using learned components
for reconstruction, if every learned component is specified by role, interface, and reproducible
artefacts rather than by identity, and if the degradation path when a component is absent is declared.

**Rationale.** The failure mode is not "uses a model" but "is defined by a model that nobody else can
obtain or rebuild". Localisation and reproducibility are the difference.

**Prediction.** Substituting every learned component in a candidate design with an alternative
preserving only the declared interface yields decodable output whose degradation is measurable and
bounded.

**Disconfirmed by.** A substitution that produces output outside the declared interface, or a candidate
design whose core representation becomes meaningless without a specific checkpoint.

**Related.** RQ-301, RQ-601, RQ-603, RQ-303 · **Status:** untested

---

## H-04 · Unification is possible at a deeper level than relational structure

**Claim.** Modalities do not share a sample space, but they may share a representational substrate whose
units are neither raw samples nor conventional media objects. Several levels are plausible, and the
programme treats them as competing candidates rather than as a settled hierarchy:

1. **Relational** — modality-specific payloads, with first-class structure expressing what relates to what.
2. **Latent** — a joint representational space, learned or constructed, in which content from different
   modalities is expressed by comparable structure.
3. **Hybrid** — a shared substrate for structure and a modality-specific layer for physics, with a defined
   interface between them.

**Rationale.** Multimodal models demonstrate that a joint space can be *learned*. What is unknown is
whether such a space can be *specified, edited, standardised, and decoded reproducibly* — the difference
between a demonstration and a format. The relational approach is the easiest to specify and may be the
least powerful; the latent approach is the most powerful and may be the least specifiable.

**Prediction.** At least one substrate-level representation supports edit, query, relation, and
reconstruction uniformly across three modalities without wrapping native formats, at a cost competitive
with a relations-only design.

**Disconfirmed by.** Evidence that every substrate-level design either collapses to an envelope in
practice, forfeits the per-modality guarantees that make each domain tractable, or cannot be edited
locally without full re-encoding.

**Related.** RQ-401, RQ-402, RQ-404, RQ-201, RQ-203 · **Status:** untested

---

## H-05 · Semantic fidelity can be evaluated reproducibly in restricted settings

**Claim.** For a restricted class of content and edits, semantic fidelity can be measured with
protocols whose results are stable across raters and across models, even though no general definition of
semantic fidelity exists.

**Rationale.** Restricted, task-defined fidelity is standard practice in evaluation research; the
question is whether it survives the modality gap.

**Prediction.** Inter-rater and cross-model agreement exceeds a pre-registered threshold on a defined
task set, and results replicate in an independent run.

**Disconfirmed by.** Agreement indistinguishable from chance, or results that change substantially when
the evaluating model changes.

**Related.** RQ-202, RQ-703, RQ-204 · **Status:** untested

---

## H-06 · Archival integrity requires reproducibility, not the absence of learned components

**Claim.** A representation can remain archival with neural components, provided every required component
is fully specified, openly licensed, versioned, and reproducible from deposited artefacts, and provided a
documented degradation path exists. The binding constraint is **reproducibility**, not the absence of
models.

**Rationale.** Model checkpoints and frameworks are not archival artefacts — but neither is a codec
binary. What matters is whether a competent independent party, decades later, can reconstruct the required
behaviour from what was deposited. A fixed, documented, openly licensed component can meet that test; an
unversioned hosted service cannot.

**Prediction.** A minimal interpreter built from the specification plus deposited artefacts — after all
original tooling and model hosts are removed — reproduces output within the declared bound, while a design
that depends on an unversioned hosted model does not.

**Disconfirmed by.** A required component that cannot be reconstructed from its documentation and
deposited artefacts by an independent party, or whose substitution changes the declared meaning of the
content without a corresponding fidelity declaration.

**Related.** RQ-602, RQ-604, RQ-702 · **Status:** untested

---

## H-07 · First-class cross-modal relations are cheaper than sidecar metadata at scale

**Claim.** Representing cross-modal relations as first-class structure costs less, and preserves more,
than attaching equivalent information as sidecar metadata, and the advantage grows with the number of
modalities and granularity levels.

**Rationale.** Sidecar metadata duplicates addressing and loses referential integrity under edits.

**Prediction.** Measured cost and integrity of relations favour first-class representation at three or
more modalities, with the gap widening under editing.

**Disconfirmed by.** Equivalent integrity and lower cost for sidecar approaches across the tested range.

**Related.** RQ-402, RQ-403, RQ-801, RQ-802 · **Status:** untested

---

## H-08 · Generative reconstruction can carry verifiable declared bounds

**Claim.** A representation can declare bounds on generative reconstruction that are checkable by a
conforming decoder without access to the original content, making "approximate" a verifiable mode
rather than an excuse.

**Rationale.** Constraints on output (invariants, preserved relations, declared tolerances) can be
verified locally even when the original is unavailable.

**Prediction.** A declared-bound scheme exists for which independent decoders agree on conformance at a
rate materially above chance, and for which violating the bound is detectable.

**Disconfirmed by.** Bounds that are either vacuous (always satisfied) or unverifiable without the
original.

**Related.** RQ-302, RQ-701, RQ-702, RQ-704 · **Status:** untested

---

## H-09 · A standardised open neural component can be normative without reintroducing model dependence

**Claim.** A neural component becomes a legitimate part of a format — rather than a vendor dependency —
when it is specified (architecture, weights or reproducible training procedure, tokenisation or
preprocessing, numerical tolerances), openly licensed, versioned immutably, and accompanied by conformance
tests. Under those conditions, "requires a model" stops meaning "requires a particular company".

**Rationale.** The distinction that matters is not neural versus symbolic; it is *obtainable and
deterministic* versus *private and drifting*. Symbolic codecs have had reference implementations and
conformance suites for decades; there is no principled reason a neural component cannot have the same,
only an engineering cost.

**Prediction.** Two independent implementations of the same component specification, built without
sharing code, produce outputs that agree within the declared tolerance and pass the same conformance
tests.

**Disconfirmed by.** Implementations that agree on the specification but diverge on output beyond the
declared bound, or a component whose behaviour cannot be reproduced from deposited artefacts.

**Related.** RQ-604, RQ-601, RQ-602 · **Status:** untested

---

## H-10 · A representation can reduce total work, not only size

**Claim.** In at least some regimes, a representation can reduce the total work required across a
lifecycle — encode, transmit, decode, understand, edit, re-encode, reconstruct — even where it does not
reduce stored size. This is what the programme calls *work compression*, and it is a hypothesis, not a
result.

**Rationale.** Every legacy format pushes interpretation outward: into each consumer, each application,
each conversion pipeline, each model that must reconstruct context the file never recorded. Moving some
of that work inward, once, may be cheaper in aggregate even at a larger file size.

**Prediction.** At least one measured corpus and task set in which a candidate representation reduces
aggregate work — compute, energy, or human effort — against a strong baseline at matched fidelity, with
the trade-offs reported per objective.

**Disconfirmed by.** A Pareto frontier in which every objective moves monotonically against every other,
or an aggregate work increase across all tested conditions.

**Related.** RQ-105, RQ-106, RQ-403, RQ-502 · **Status:** untested

---

## H-11 · Decode cost can be bounded and predicted from the representation before decoding

**Claim.** A representation can expose enough structure that a consumer device can predict, within a
stated tolerance, the computational and energy cost of reconstructing a given piece of content — before
committing to the work.

**Rationale.** This is the practical condition for P-07 and P-11: a user on a constrained device must be
able to choose what to open, and an operating system must be able to refuse content that would exhaust
the device. Legacy formats make this nearly impossible; a format designed with declared structure could
make it routine.

**Prediction.** Predicted cost falls within the stated tolerance of measured cost across a defined device
class, and the prediction can be computed in negligible time relative to decode.

**Disconfirmed by.** Cost predictions that require decoding, or that vary by more than the tolerance
across conforming decoders.

**Related.** RQ-605, RQ-303, RQ-105 · **Status:** untested

---

## Adding a hypothesis

Use a pull request that adds an entry with all fields above. A hypothesis without a disconfirming
observation is not a hypothesis; it will be returned for revision. Cite related questions by ID and
link the area notes where the reasoning is developed.
