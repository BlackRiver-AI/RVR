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

**Claim.** A representation can be model-independent in its definition while using learned components
for reconstruction, if every learned component is specified by *role* and *interface* rather than by
identity, and if a documented non-learned decode path exists.

**Rationale.** The failure mode is not "uses a model" but "is defined by a model". Localisation is the
difference.

**Prediction.** Substituting every learned component in a candidate design with an alternative
preserving only the declared interface yields decodable output whose degradation is measurable and
bounded.

**Disconfirmed by.** A substitution that produces output outside the declared interface, or a candidate
design whose core representation becomes meaningless without a specific checkpoint.

**Related.** RQ-301, RQ-601, RQ-603, RQ-303 · **Status:** untested

---

## H-04 · A shared substrate exists at the level of relations, not samples

**Claim.** Modalities do not share a common sample space, but they may share a common *relational*
structure: entities, events, constraints, and their compositions. Unification is achievable
structurally even where coding cannot be unified.

**Rationale.** Images, audio, and text all support segmentation into parts and relations among parts;
what differs is the physics of the parts, not necessarily the topology of their organisation.

**Prediction.** A relation-first representation can express edits and queries uniformly across at least
three modalities, with per-modality payloads carrying the physics.

**Disconfirmed by.** A demonstrated task in which relation-first structure provides no uniform
capability beyond wrapping native formats.

**Related.** RQ-401, RQ-402, RQ-201, RQ-203 · **Status:** untested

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

## H-06 · Archival integrity imposes a hard floor on representation design

**Claim.** Any representation intended for multi-decade preservation must admit a minimal, fully
documented decoder that uses no learned components; therefore learned components can only be
*enhancements*, never prerequisites.

**Rationale.** Model checkpoints, frameworks, and hardware are not archival artefacts. A format that
depends on them inherits their lifespan.

**Prediction.** Candidates with a documented non-learned decode path can be decoded from the
specification alone after all original tooling is removed; candidates without one cannot.

**Disconfirmed by.** A documented, minimal, non-learned procedure that recovers a learned-component
representation's content without the component — which would be equivalent to saying the component was
never necessary.

**Related.** RQ-602, RQ-702 · **Status:** untested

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

## Adding a hypothesis

Use a pull request that adds an entry with all fields above. A hypothesis without a disconfirming
observation is not a hypothesis; it will be returned for revision. Cite related questions by ID and
link the area notes where the reasoning is developed.
