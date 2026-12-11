# Foundations — Question Register

Questions raised by the founding exploration, each marked by whether it is **new**, **already covered**
by the main register, or **ill-posed as stated**. The last category is deliberate: a question that cannot
be answered is still useful if the reason is named.

These are not yet precise enough to enter [`../QUESTIONS.md`](../QUESTIONS.md). Promotion happens when a
question acquires a recognisable answer.

| ID | Question | Relation to the main register |
|---|---|---|
| [FQ-001](#fq-001) | Is there a unit of information independent of representation, observer and substrate? | New; adjacent to RQ-201 |
| [FQ-002](#fq-002) | Are modalities properties of sources, observers, or the pair? | New; presupposed by RQ-401 |
| [FQ-003](#fq-003) | Can seven kinds of redundancy be exploited jointly, and are they independent? | New; refines RQ-103 and RQ-105 |
| [FQ-004](#fq-004) | Can epistemic status be represented *and verified*? | New; distinct from RQ-704 |
| [FQ-005](#fq-005) | Is "native training on RVR" well-posed? | New; exposes a bootstrap problem |
| [FQ-006](#fq-006) | Is the file a historical artefact, and what must a successor preserve? | New |
| [FQ-007](#fq-007) | What does meaning-preservation mean across radical interpreter change? | New; distinct from RQ-602 |
| [FQ-008](#fq-008) | What is the total cost of shared generative knowledge? | New; completes RQ-301 and RQ-601 |
| [FQ-009](#fq-009) | Can a representation be an algebra of transformations rather than a structure? | New framing |
| [FQ-010](#fq-010) | Does compression foreclose future interpretation? | New; reframes RQ-105 and RQ-703 |
| [FQ-011](#fq-011) | What does "universal" mean operationally? | New; the tagline assumes it |
| [FQ-012](#fq-012) | What should a universal representation forbid? | New; complementary to SECURITY |
| [FQ-013](#fq-013) | Can intent be represented without enabling manipulation? | New |
| [FQ-014](#fq-014) | Does a shared representation necessarily concentrate power? | New; turns P-01 into a research question |

---

## The six founding questions, re-examined

Classifying the briefing's own questions is part of the exercise. "Ill-posed" does not mean worthless; it
means an answer could not be recognised until the question is reframed.

| # | As posed | Status | Why | Pursued in |
|---|---|---|---|---|
| 1 | If no formats existed, what would we invent? | **Reframed** | The counterfactual has no answer, because the designers would be different people with different history. Its operational core — what would we design given a stated task distribution and cost model — is answerable. | FQ-009, FQ-011, FH-08 |
| 2 | What would be naturally optimal for AI while accessible to humans? | **Ill-posed as stated** | "Optimal" and "AI" are both undefined, and the two constraints may be in direct conflict rather than jointly satisfiable. | FQ-011, RQ-104, RQ-502 |
| 3 | Which operations become unnecessary if information is represented differently from birth? | **Tractable, and underrated** | This is the most operational of the six: it asks where work disappears, which is measurable. | FQ-003, FQ-010 |
| 4 | How can we anticipate intelligences vastly more capable than 2026? | **Partly unknowable; reframeable** | Capability cannot be predicted in detail, but robustness to interpreter change can be designed and tested. | FQ-007 |
| 5 | How do we avoid bequeathing our decisions as burdens? | **Tractable in part** | Requires deciding what must be preserved for reinterpretation, which is a measurable design choice. | FQ-010, FH-01 |
| 6 | What would AI invent without human computing history? | **Not answerable as stated** | It is a counterfactual about a system whose every prior is drawn from human data. The useful version asks what is optimal under a stated prior and cost model. | FQ-005, FQ-011 |

Question 3 deserves particular attention. It is the only one of the six that is both operational and
uncontaminated by counterfactual reasoning, and it may be the most productive way into the whole problem:
not "what should information look like", but "which work should disappear".

---

## FQ-001

**Question.** Is there a unit of information whose identity is independent of its representation, of the
observer, and of the physical substrate?

**Nearest existing question.** [RQ-201](../QUESTIONS.md#rq-201) asks whether a modality-independent unit
of *meaning* exists. This is broader: it asks whether *any* unit — including the bit — has an
observer-independent identity.

**Why it is new.** RQ-201 assumes a semantic unit is the thing to look for. FQ-001 asks whether the
search is well founded, and whether "observer-independent" is even coherent.

**What would answer it.** A formal theory in which the unit is defined by an invariance group rather than
by a chosen formalism; or a proof that every candidate unit is relative to a formalism, an observer, or a
substrate.

**Status.** Open, and arguably ill-posed without a theory of observation.

**Epistemic note.** Established: Shannon entropy is relative to a distribution, Kolmogorov complexity to a
description method (up to an additive constant), and no observer-independent unit of *semantic*
information is known. "Not known" is not "proved impossible", and this register does not claim the latter.

---

## FQ-002

**Question.** Are modalities intrinsic properties of information, properties of perception, or properties
of the pair (source and observer)?

**Nearest existing question.** [RQ-401](../QUESTIONS.md#rq-401) asks whether a shared substrate exists,
which presupposes an answer to what a modality *is*. [RQ-404](../QUESTIONS.md#rq-404) asks whether a
non-relational substrate is specifiable.

**Why it is new.** The programme currently treats modality as a starting category — image, audio, text —
without examining whether that category is fundamental or merely the shape of human transducers.

**What would answer it.** A definition with predictive power: for instance, a modality as a triple of
signal space, invariance group, and distortion family. The test is whether the definition predicts which
unifications succeed and which fail, better than the conventional taxonomy.

**Status.** Open. A specific version is proposed as
[FH-03](OPEN-HYPOTHESES.md#fh-03--modality-is-an-invariance-class) — modality as invariance class — and is untested.

**Epistemic note.** Hypothesis. The observation that a spectrogram is an image, or that an image can be
sonified, is a fact about transducers, not evidence about informational structure.

---

## FQ-003

**Question.** Can semantic, temporal, numerical, intermodal, cognitive, causal and procedural redundancy
be exploited jointly — and are they independent, sub-additive, or the same redundancy seen seven ways?

**Nearest existing question.** [RQ-103](../QUESTIONS.md#rq-103) measures the cost of explicit structure;
[RQ-105](../QUESTIONS.md#rq-105) asks about the objective frontier. Neither decomposes redundancy into
types or asks about their joint structure.

**Why it is new.** The decomposition is the interesting part. If the seven types are independent, their
savings add and the design goal is to capture all seven. If they are correlated — and causal structure
plausibly subsumes temporal, numerical plausibly subsumes some procedural — then the savings overlap, and
a representation that captures one may already capture most of another.

**What would answer it.** Measured gain curves per redundancy type on a common corpus, plus a joint model.
A sub-additivity result would be a genuine contribution and would change how the twelve objectives are
weighted.

**Status.** Open, and the most immediately experimental question in this set.

**Epistemic note.** Minimum description length provides the framework; the decomposition and the
correlation question are hypotheses.

---

## FQ-004

**Question.** Can a representation carry the epistemic status of its content — observed, inferred,
reconstructed, newly generated — in a way that is *verifiable* rather than merely declared?

**Nearest existing question.** [RQ-704](../QUESTIONS.md#rq-704) concerns provenance. Provenance is a
history; epistemic status is a type. They are related but not the same, and the second is what the
brief's question actually needs.

**Why it is new.** No current format distinguishes, at the level of the artifact, between what was
recorded and what was produced by a model. Formats record *that* something was generated; they do not
type the claim.

**What would answer it.** A type discipline with an adversary model, a cost measurement per claim, and a
demonstration that a forged status is detectable — or a proof that it is not, without a trust root.

**Status.** Open.

**Epistemic note.** Established: attestation requires a trust anchor; cryptography can bind a claim to a
key, not to the world. Representing epistemic status is cheap; guaranteeing it is expensive and, in the
general case, impossible without an authority. The two must not be conflated.

---

## FQ-005

**Question.** Is "a representation natively optimal for future artificial intelligence" well-posed, given
that no corpus of such a representation can exist before the representation is designed?

**Nearest existing question.** None. [RQ-601](../QUESTIONS.md#rq-601) concerns independence, not
bootstrapping.

**Why it is new.** The briefing proposes training future systems natively on RVR. That presumes a corpus.
A corpus requires either conversion from existing material — which imports the structure of the legacy
formats — or synthesis, which requires a generator that presupposes the format.

**What would answer it.** A demonstrated bootstrap path with measured inheritance; or an argument that
"native" is definable relative to a model class rather than to a corpus, together with a test of that
definition.

**Status.** Ill-posed as stated; tractable when reframed as a question about bootstrapping and
inheritance.

**Epistemic note.** This is a logical constraint on the ambition, not an empirical finding. It does not
make the ambition wrong; it makes one route to it circular.

---

## FQ-006

**Question.** Is the file — a bounded, ownable, transferable unit — a historical artefact of storage
devices, and what must any successor preserve?

**Nearest existing question.** None in the register.

**Why it is new.** The briefing raises the file as a possible limitation, but the repository has no
treatment of what the file actually provides beyond bytes: atomicity, identity over time, ownership,
deletion, offline transfer, legal standing, and a mental model that non-specialists can hold.

**What would answer it.** An enumeration of the guarantees the file provides, an analysis of which are
technically necessary and which are social, and either a successor design that preserves them or a
counterexample showing one cannot be preserved.

**Status.** Open.

**Epistemic note.** The file is a socio-technical institution. Treating it as a storage convention
underestimates what would have to be replaced.

---

## FQ-007

**Question.** What does it mean for a representation to remain *meaningful* as the interpreter changes
radically, and can that property be measured?

**Nearest existing question.** [RQ-602](../QUESTIONS.md#rq-602) asks whether content remains decodable
when components are unavailable. Decodability is binary; meaningfulness is graded and interpreter-relative.

**Why it is new.** The briefing asks whether a representation can survive more capable intelligences. The
repository has no definition of "survive" beyond decodability.

**What would answer it.** A definition of meaning-preservation as an invariant family, plus an operational
proxy: can an independent interpreter, given only the bytes and the specification, reconstruct the
content's distinctions without the original model? A "cold interpreter" test would make the claim
measurable.

**Status.** Open; a proxy is available now.

**Epistemic note.** Hypothesis. The proxy tests reproducibility of distinctions, not identity of meaning,
and should be described as such.

---

## FQ-008

**Question.** What is the *total* cost of shared generative knowledge — acquisition, alignment, drift,
failure — and when does it exceed the transmission it saves?

**Nearest existing question.** [RQ-301](../QUESTIONS.md#rq-301) and [RQ-601](../QUESTIONS.md#rq-601)
address dependence; neither prices it.

**Why it is new.** The briefing treats shared knowledge as a compression gain. The gain is real and
bounded; the cost is real and unbounded in principle. Without both, the comparison is not a comparison.

**What would answer it.** A cost model with measured parameters — training or acquisition cost, alignment
cost per interaction, drift repair cost, and the cost of a failed alignment — and a crossover point
against explicit transmission at matched fidelity.

**Status.** Open; testable in restricted settings.

**Epistemic note.** Established: with decoder side information, the achievable rate is the conditional
entropy, so the gain is bounded by mutual information. Nothing in information theory bounds the cost of
acquiring the side information; that is an engineering and economic question.

---

## FQ-009

**Question.** Can a representation be specified as an *algebra of permitted transformations and
invariants*, rather than as a data structure with a syntax?

**Nearest existing question.** None. This is a framing proposal about what a representation *is*, not a
question about a particular design.

**Why it is new.** Every framing in the briefing assumes a representation is a structure — data, a graph,
a latent, a sequence. An alternative is that a representation is a set of operations with laws: identity,
composition, and invariants that must hold across surfaces and implementations.

**What would answer it.** A candidate algebra with its laws, two independently built surfaces that satisfy
it, and a demonstration that the laws are strong enough to constrain implementations without prescribing
a syntax.

**Status.** Speculative, but formalisable.

**Epistemic note.** This is the analyst's proposal. It is a research direction, not a result, and it may
collapse into existing category-theoretic accounts of data migration, which would itself be a useful
finding.

---

## FQ-010

**Question.** Does semantic compression foreclose future interpretation, and what quantity of residual
should be retained?

**Nearest existing question.** [RQ-105](../QUESTIONS.md#rq-105) prices objectives against each other;
[RQ-703](../QUESTIONS.md#rq-703) concerns semantic distortion. Neither treats compression as a bet on
which questions the future will ask.

**Why it is new.** Compression is always a prediction: it discards what it predicts will not be needed.
For a format intended to outlive its authors, that prediction is the most consequential decision in the
design, and it is currently invisible.

**What would answer it.** A held-out evaluation: compress for task set A, then measure how well the
encoding supports task set B, sampled from later or different uses. A "reinterpretation curve" as a
function of retained residual would be the result.

**Status.** Open; testable.

**Epistemic note.** Hypothesis, stated as [FH-01](OPEN-HYPOTHESES.md#fh-01--compression-forecloses-reinterpretation). If it holds, the optimal
compression rate for an archival format is lower than for a product — which inverts the usual objective.

---

## FQ-011

**Question.** What does "universal" mean operationally — Turing-universal, optimal across a distribution
of tasks, or a family with a minimal common core?

**Nearest existing question.** None. The tagline asserts universality without defining it.

**Why it is new.** The three readings have different costs and different impossibilities. The first is
cheap and nearly vacuous; the second is impossible in general; the third is an engineering commitment.

**What would answer it.** A definition, a test that distinguishes the readings, and a statement of which
one the programme is actually pursuing.

**Status.** Open; partly conceptual.

**Epistemic note.** No-free-lunch results are established for optimisation over finite domains; extending
them to representation design is an interpretation, not a theorem. The register says so deliberately.

---

## FQ-012

**Question.** What should a universal representation *forbid*?

**Nearest existing question.** [`../../SECURITY.md`](../../SECURITY.md) enumerates threats, but does not
treat exclusion as a design property.

**Why it is new.** Every format defines itself partly by what it refuses to carry: executable payloads
without consent, undeclared embedded data, unerasable personal information, content whose provenance
cannot be attested. A universal format that forbids nothing has no ethics and no security boundary.

**What would answer it.** A list of prohibited constructs with rationale, enforcement points, and a test
of whether a conforming reader can detect each violation.

**Status.** Open; partly a design decision reserved for the founder.

**Epistemic note.** Not answerable by experiment alone. It is a choice about what the project is willing
to become, and it belongs in the decision record when it is made.

---

## FQ-013

**Question.** Can a representation carry task- or intent-relative value — what the content is *for* —
without enabling manipulation?

**Nearest existing question.** [RQ-105](../QUESTIONS.md#rq-105) treats objectives as properties of the
encoding, not of the use.

**Why it is new.** Goal-oriented communication is an active field in telecommunications; the
representational question — should intent live in the artifact, and if so with what safeguards — is not
asked in this programme.

**What would answer it.** A scheme for declaring affordances or intended uses, an adversarial analysis of
how such declarations can be abused, and a measurement of whether declared intent improves downstream task
performance enough to justify the risk.

**Status.** Open; caution warranted.

**Epistemic note.** The field is established; the design question is new here. Intent declared by a
producer is a claim, not a fact, and can be wrong or hostile.

---

## FQ-014

**Question.** Does a shared representation necessarily concentrate power, and what efficiency penalty
buys decentralisation?

**Nearest existing question.** [P-01](../../PRINCIPLES.md) states the commitment; the governance
questions G-2 and G-3 address stewardship. Neither turns the commitment into a measurable trade-off.

**Why it is new.** The programme treats neutrality as a constraint that costs nothing. In practice the
cheapest channel is the one with the most shared prior, and the shared prior is owned by whoever trained
it. Neutrality therefore has a price, and the price should be named.

**What would answer it.** A model of the efficiency–centralisation frontier with measurable proxies
(compression gain versus number of independent parties able to reproduce the artifact), and at least one
design point that is measurably worse in efficiency and measurably better in independence.

**Status.** Open; hard to measure, and important precisely because it constrains the technical optimum.

**Epistemic note.** Political economy, not information theory. It is included because ignoring it would
make every efficiency result misleading.

---

## Adding a question

Open a pull request that adds a row and an entry, stating the nearest existing question and why this one
is not it. Questions may also be added as **ill-posed as stated**, with the reason — that classification
is more useful than a question that quietly cannot be answered.
