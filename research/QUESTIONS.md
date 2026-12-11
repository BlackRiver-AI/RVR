# Research Question Register

Every substantive question the programme is pursuing. A question may be added by pull request; it may
be **answered**, **narrowed**, **split**, or **retired** — never silently deleted. Retirement requires a
recorded reason, because the history of a question is itself evidence.

**Status vocabulary:** `open` · `narrowed` · `answered` · `retired` · `blocked` (no experiment currently
possible).

Numbering is by area: `1xx` information theory, `2xx` semantic representation, `3xx` neural compression,
`4xx` multimodal unification, `5xx` human readability, `6xx` model independence, `7xx` fidelity and
reconstruction, `8xx` interoperability. Numbers are never reused.

---

## Index

| ID | Question | Area | Status |
|---|---|---|---|
| [RQ-101](#rq-101) | What are the information-theoretic lower bounds on representing a corpus of mixed-modality information under a stated distortion criterion, and how much of that bound is reachable by representations that remain human-inspectable? | Information theory | open |
| [RQ-102](#rq-102) | Can a single rate–distortion formalism cover text, images, audio, and structured data, or does modality-specific structure forbid unification at the level of coding theorems? | Information theory | open |
| [RQ-103](#rq-103) | What is the marginal cost, in bits and in tokens, of explicit semantic structure compared with implicit statistical redundancy, and in which regimes is explicitness nearly free? | Information theory | open |
| [RQ-104](#rq-104) | Is machine-optimal encoding necessarily in conflict with human legibility, or can the two objectives be Pareto-improved by a different structural decomposition? | Information theory | open |
| [RQ-105](#rq-105) | What is the achievable frontier when storage, semantic preservation, comprehension cost, generation cost, token count, compute, energy, edit cost, fidelity, and interoperability are optimised together — and does the frontier collapse? | Information theory | open |
| [RQ-106](#rq-106) | Can the total work required to understand, transform, transmit, and reconstruct information be defined and measured as a single quantity, or only as a vector? | Information theory | open |
| [RQ-201](#rq-201) | Is there a modality-independent unit of meaning that can be represented, edited, and reconstructed without appealing to a particular model? | Semantic representation | open |
| [RQ-202](#rq-202) | Which invariants must survive representation in order for semantic structure to be preserved across edits? | Semantic representation | open |
| [RQ-203](#rq-203) | Can semantic structure be made explicit without adopting a contested ontology — and if not, what is the minimum commitment consistent with interoperability? | Semantic representation | open |
| [RQ-204](#rq-204) | How should ambiguity, context dependence, and underspecification be *represented* rather than silently resolved? | Semantic representation | open |
| [RQ-301](#rq-301) | Which components of a representation may depend on learned models without violating model independence at the format level? | Neural compression | open |
| [RQ-302](#rq-302) | How can generative reconstruction be bounded so that approximation error is measurable, declared, and verifiable? | Neural compression | open |
| [RQ-303](#rq-303) | What is the minimum decoder capability required for consumer-device decoding, and what does that imply for representational complexity? | Neural compression | open |
| [RQ-401](#rq-401) | Is there a common structural substrate across modalities, or only a common container for modality-specific payloads? | Multimodal unification | open |
| [RQ-402](#rq-402) | How should cross-modal relations be represented so that they are first-class rather than attached metadata? | Multimodal unification | open |
| [RQ-403](#rq-403) | Does unification reduce total system complexity relative to specialised formats, and under what conditions does it increase it? | Multimodal unification | open |
| [RQ-404](#rq-404) | Can a joint latent or otherwise non-relational substrate be specified, edited, and standardised — or does standardisation inevitably force a return to explicit symbolic structure? | Multimodal unification | open |
| [RQ-501](#rq-501) | What makes a representation inspectable and editable by a non-engineer, and can that property be measured rather than asserted? | Human readability | open |
| [RQ-502](#rq-502) | Can a human-readable view and a token-efficient view be projections of one canonical structure without duplicating content? | Human readability | open |
| [RQ-503](#rq-503) | How should a representation degrade when edited by hand, partially, or incorrectly? | Human readability | open |
| [RQ-601](#rq-601) | What does it mean, formally, for a representation to be independent of a model, given that decoding may use learned components? | Model independence | open |
| [RQ-602](#rq-602) | How can a representation remain decodable when its preferred models are unavailable, deprecated, or lost? | Model independence | open |
| [RQ-603](#rq-603) | Can model-agnostic decoding be achieved without collapsing to raw samples and forfeiting structural information? | Model independence | open |
| [RQ-604](#rq-604) | What must be true of a neural component for it to be a normative part of a format — specification, licensing, versioning, numerical determinism, conformance, substitution? | Model independence | open |
| [RQ-605](#rq-605) | Can a representation expose enough structure for a consumer device to predict decode cost — time, memory, energy — before decoding? | Model independence | open |
| [RQ-701](#rq-701) | How should exact, bounded, and generative fidelity be declared, negotiated, and verified within one representation? | Fidelity and reconstruction | open |
| [RQ-702](#rq-702) | What is the correct notion of deterministic reproduction when reconstruction is generative? | Fidelity and reconstruction | open |
| [RQ-703](#rq-703) | Can reconstruction error be characterised semantically rather than only numerically? | Fidelity and reconstruction | open |
| [RQ-704](#rq-704) | How should a representation record its own provenance and transformation history without becoming unmanageable? | Fidelity and reconstruction | open |
| [RQ-801](#rq-801) | What is the minimum interoperable surface that avoids creating yet another fragmented ecosystem? | Interoperability | open |
| [RQ-802](#rq-802) | Can existing formats be subsumed by lossless wrapping, or is translation inherently lossy for identifiable classes of information? | Interoperability | open |
| [RQ-803](#rq-803) | How should extensibility be governed so that it does not reproduce the fragmentation it aims to replace? | Interoperability | open |

---

## Detail

### RQ-101

**Question.** What are the information-theoretic lower bounds on representing a corpus of
mixed-modality information under a stated distortion criterion, and how much of that bound is
reachable by representations that remain human-inspectable?

**Why it is hard.** Rate–distortion theory gives bounds for a fixed source and distortion measure; a
mixed-modality corpus has no single natural measure, and "human-inspectable" is not a coding
constraint. The question is therefore about a feasible region, not a single number.

**What would answer it.** A formulation of the joint source and a family of distortion measures for
which bounds can be computed, together with an argument (or counterexample) about the achievable
region under a legibility constraint.

**Related.** H-01, H-02 · [Area notes](information-theory/README.md)

### RQ-102

**Question.** Can a single rate–distortion formalism cover text, images, audio, and structured data, or
does modality-specific structure forbid unification at the level of coding theorems?

**Why it is hard.** The formalisms differ in kind: discrete sources with fidelity criteria, Gaussian
sources with perceptual metrics, and symbolic structures whose "distortion" is not a metric at all.

**What would answer it.** Either a unified formalisation with proven bounds, or a proof that any unified
formalisation must lose the modality-specific guarantees that make each domain tractable.

**Related.** H-04 · [Area notes](information-theory/README.md)

### RQ-103

**Question.** What is the marginal cost, in bits and in tokens, of explicit semantic structure compared
with implicit statistical redundancy, and in which regimes is explicitness nearly free?

**Why it is hard.** The two costs are measured in incompatible units, and tokenizers impose a third cost
model that is an artefact of training rather than of information.

**What would answer it.** Controlled measurements on matched content at matched fidelity, with
structure added incrementally, reported in bits and in tokens against a stated tokenizer.

**Related.** H-01, H-02 · [Area notes](information-theory/README.md)

### RQ-104

**Question.** Is machine-optimal encoding necessarily in conflict with human legibility, or can the two
objectives be Pareto-improved by a different structural decomposition?

**Why it is hard.** "Legibility" is not a single quantity, and machine optimality is relative to a
decoder class. The question can be posed precisely only after both are operationalised.

**What would answer it.** A Pareto frontier under explicit operationalisations of both axes, or a
theorem showing the frontier is degenerate.

**Related.** H-02 · [Area notes](information-theory/README.md)

### RQ-105

**Question.** What is the achievable frontier when storage, semantic preservation, comprehension cost,
generation cost, token count, compute, energy, edit cost, fidelity, and interoperability are optimised
together — and does the frontier collapse?

**Why it is hard.** The objectives are measured in incompatible units (bytes, joules, seconds, tokens,
human minutes, distortion), several are only defined relative to a task, and some are in direct conflict.
A frontier requires an ordering or a weighting, and any weighting is a value judgement smuggled into a
measurement.

**What would answer it.** A measured Pareto set for at least two content classes and two device classes,
with the weighting scheme stated and its sensitivity reported; and a demonstration that at least one
region of the frontier is not dominated.

**Related.** H-10 · [Area notes](information-theory/README.md)

### RQ-106

**Question.** Can the total work required to understand, transform, transmit, and reconstruct information
be defined and measured as a single quantity, or only as a vector?

**Why it is hard.** "Work" spans physical work (joules, FLOPs, bytes moved), machine work (tokens, decode
time), and human work (minutes, errors, cognitive load). Aggregating them requires exchange rates that
are contextual, and any single number will hide the trade it made.

**What would answer it.** Either a defensible aggregation with stated exchange rates and sensitivity
analysis, or a demonstration that no aggregation is stable across contexts — which would itself be a
useful result, and would force the programme to report vectors rather than scores.

**Related.** H-10, RQ-105 · [Area notes](information-theory/README.md)

### RQ-201

**Question.** Is there a modality-independent unit of meaning that can be represented, edited, and
reconstructed without appealing to a particular model?

**Why it is hard.** Candidate units (propositions, entities, relations, regions, segments, events) are
all modality- or task-specific in practice, and all depend on a background ontology or model.

**What would answer it.** A candidate unit with a formal definition, a demonstration of
model-independence (RQ-601), and evidence that it survives editing without semantic drift.

**Related.** H-04 · [Area notes](semantic-representation/README.md)

### RQ-202

**Question.** Which invariants must survive representation in order for semantic structure to be
preserved across edits?

**Why it is hard.** Invariants depend on what counts as "the same meaning", which is exactly what is at
issue. A purely syntactic invariant is easy to state and too weak; a semantic one risks circularity.

**What would answer it.** A set of invariants with stated scope, plus adversarial edits that violate
them and a demonstration that the violations are detectable.

**Related.** H-05 · [Area notes](semantic-representation/README.md)

### RQ-203

**Question.** Can semantic structure be made explicit without adopting a contested ontology — and if
not, what is the minimum commitment consistent with interoperability?

**Why it is hard.** Explicit structure requires categories; categories are cultural, disciplinary, and
political artefacts. Universal ontologies have a long history of failure.

**What would answer it.** A representation of structure that is ontology-agnostic but interpretable —
for example, structure that names relations without fixing their metaphysics — together with evidence
that independent parties can agree on it.

**Related.** H-04, H-05 · [Area notes](semantic-representation/README.md)

### RQ-204

**Question.** How should ambiguity, context dependence, and underspecification be *represented* rather
than silently resolved?

**Why it is hard.** Most representational systems force a choice: a model must commit to an
interpretation. Representing the space of interpretations is an unusual requirement with little prior
art outside logic and probabilistic semantics.

**What would answer it.** A concrete encoding of alternatives, with declared resolution rules, and a
demonstration that different decoders can legitimately resolve differently while remaining conformant.

**Related.** H-05 · [Area notes](semantic-representation/README.md)

### RQ-301

**Question.** Which components of a representation may depend on learned models without violating model
independence at the format level?

**Why it is hard.** "The format" and "the decoder" are not cleanly separable once decoding is a learned
process. A layered account is needed in which dependence is localised and declared — and in which a
standardised, reproducible component counts as part of the format rather than as an external dependency.

**What would answer it.** A formal definition of dependence (RQ-601) plus a design in which every learned
component is either optional with a declared degradation path, or normative and reproducible per
RQ-604.

**Related.** H-03 · [Area notes](neural-compression/README.md)

### RQ-302

**Question.** How can generative reconstruction be bounded so that approximation error is measurable,
declared, and verifiable?

**Why it is hard.** Generative decoders sample from a distribution; "error" against a single reference
is not well defined, and perceptual metrics are themselves learned and contested.

**What would answer it.** A declared bound expressed in a verifiable form (for example, a set of
constraints the output must satisfy) plus a protocol for checking it without access to the original.

**Related.** H-08 · [Area notes](neural-compression/README.md)

### RQ-303

**Question.** What is the minimum decoder capability required for consumer-device decoding, and what
does that imply for representational complexity?

**Why it is hard.** "Consumer device" spans four orders of magnitude of compute. The answer is
necessarily a family of targets, and each target becomes a constraint on the representation.

**What would answer it.** Measured decode budgets for a defined device class, and a demonstration that a
proposed representation has a viable path at that budget.

**Related.** H-03 · [Area notes](neural-compression/README.md)

### RQ-401

**Question.** Is there a common structural substrate across modalities, or only a common container for
modality-specific payloads?

**Why it is hard.** The honest prior is that a container is achievable and a deep substrate is not.
The programme must be able to distinguish the two, and must be willing to accept the weaker answer. A
middle position is also possible: a substrate that unifies *some* modalities at a deep level and treats
others as first-class payloads.

**What would answer it.** A structural property (editing, querying, relating, composing, reconstructing)
that holds uniformly across at least three modalities and cannot be obtained by wrapping their native
formats — or a demonstration that no such property exists.

**Related.** H-04, H-07 · [Area notes](multimodal-unification/README.md)

### RQ-402

**Question.** How should cross-modal relations be represented so that they are first-class rather than
attached metadata?

**Why it is hard.** Relations are where modalities meet, and the cost of representing them grows
combinatorially with the number of modalities and granularity levels.

**What would answer it.** A relation model with a cost analysis, tested against sidecar metadata on
matched tasks.

**Related.** H-07 · [Area notes](multimodal-unification/README.md)

### RQ-403

**Question.** Does unification reduce total system complexity relative to specialised formats, and
under what conditions does it increase it?

**Why it is hard.** Total complexity includes tooling, expertise, conformance, and failure modes —
quantities that are hard to measure and easy to under-count.

**What would answer it.** A complexity accounting framework with explicit units, applied to a realistic
scenario in which unification replaces several specialised pipelines.

**Related.** H-07 · [Area notes](multimodal-unification/README.md)

### RQ-404

**Question.** Can a joint latent or otherwise non-relational substrate be specified, edited, and
standardised — or does standardisation inevitably force a return to explicit symbolic structure?

**Why it is hard.** A learned latent space is not self-describing: its axes have no names, its regions
have no documented meaning, and an edit in latent space has no predictable semantic effect. Standardisation
requires agreement on meaning, and meaning is what a latent space does not expose. The counter-argument is
that a latent space plus a specified mapping to interpretable structure is exactly such a specification.

**What would answer it.** A design in which the same latent substrate supports (a) locally editable
structure, (b) decoding by an independent implementation, and (c) a documented account of what an edit
does — or evidence that latent editing cannot be made predictable without collapsing into symbols.

**Related.** H-04, RQ-401, RQ-402 · [Area notes](multimodal-unification/README.md)

### RQ-501

**Question.** What makes a representation inspectable and editable by a non-engineer, and can that
property be measured rather than asserted?

**Why it is hard.** Human factors research offers methods but no canonical metric; and inspectability
depends on tooling as much as on the representation.

**What would answer it.** A small set of validated tasks (locate, correct, extend, verify) with
measured completion times and error rates across representations.

**Related.** H-02 · [Area notes](human-readability/README.md)

### RQ-502

**Question.** Can a human-readable view and a token-efficient view be projections of one canonical
structure without duplicating content?

**Why it is hard.** Projections must be lossless in both directions for editing to work, and the
token-efficient view is optimised for a tokenizer that changes over time.

**What would answer it.** A projection scheme with a formal statement of what each view preserves, and a
measurement of round-trip fidelity under editing.

**Related.** H-02 · [Area notes](human-readability/README.md)

### RQ-503

**Question.** How should a representation degrade when edited by hand, partially, or incorrectly?

**Why it is hard.** Graceful degradation requires the representation to distinguish between "incomplete"
and "corrupt", which most encodings do not.

**What would answer it.** A conformance model with explicit partial-validity states and a demonstration
that damaged content remains interpretable and repairable.

**Related.** H-05 · [Area notes](human-readability/README.md)

### RQ-601

**Question.** What does it mean, formally, for a representation to be independent of a model, given that
decoding may use learned components?

**Why it is hard.** There are at least three distinct notions — independence of *definition*,
independence of *availability*, and independence of *quality* — and they have different consequences.
A fourth question sits underneath: whether a standardised component counts as part of the definition
(and it should) or as a dependency (and it should not). Conflating these is the most common error in the
field.

**What would answer it.** A definition with substitutability tests: replace every learned component with
an alternative and state what is preserved, degraded, or lost — and a test of whether an independent party
can obtain or rebuild the required component from public artefacts alone.

**Related.** H-03 · [Area notes](model-independence/README.md)

### RQ-602

**Question.** How can a representation remain decodable when its preferred models are unavailable,
deprecated, or lost?

**Why it is hard.** A minimal decoder must be defined in advance, and every required component must be
documented such that its absence is a declared degradation rather than a silent failure. If a component
is required and irreplaceable, the representation inherits that component's lifespan, whatever its
license says.

**What would answer it.** A demonstrated decode path using only documented, obtainable artefacts — with
the measured quality loss, if any, against the preferred path, and a stated plan for the component's
long-term availability.

**Related.** H-06 · [Area notes](model-independence/README.md)

### RQ-603

**Question.** Can decoding avoid any single irreplaceable model while preserving structure — rather than
collapsing either to raw samples or to one required checkpoint?

**Why it is hard.** Two easy answers exist and neither is acceptable: keep the original model (not
independent), or fall back to plain samples (which discards exactly the structure the programme wants to
preserve). The interesting middle is a standardised, reproducible component plus a structural layer that
remains meaningful without it.

**What would answer it.** A design in which an alternative conformant decoder — a different
implementation, or a documented fallback path — preserves measurable structure, compared against a
sample-only baseline.

**Related.** H-03 · [Area notes](model-independence/README.md)

### RQ-701

**Question.** How should exact, bounded, and generative fidelity be declared, negotiated, and verified
within one representation?

**Why it is hard.** Verification requires a reference; generation has none by construction. The three
modes also interact: a bounded mode may be verified only approximately.

**What would answer it.** A fidelity declaration language with a defined verification procedure per
mode, and evidence that declarations are cheap relative to content.

**Related.** H-08 · [Area notes](fidelity-and-reconstruction/README.md)

### RQ-702

**Question.** What is the correct notion of deterministic reproduction when reconstruction is
generative?

**Why it is hard.** Bit-exactness and generative reconstruction are not the same kind of guarantee, and
users reasonably expect both in different contexts.

**What would answer it.** A distinction between *reproducible* (same declared constraints), *deterministic*
(same bytes), and *equivalent* (same semantics under a stated relation), with a demonstration that each
is achievable where required.

**Related.** H-08, H-06 · [Area notes](fidelity-and-reconstruction/README.md)

### RQ-703

**Question.** Can reconstruction error be characterised semantically rather than only numerically?

**Why it is hard.** Semantic error requires a semantic reference, which brings back the ontology
problem (RQ-203) and the evaluation problem.

**What would answer it.** A task-specific semantic distortion measure with demonstrated stability across
raters and models, and a statement of its limits.

**Related.** H-05 · [Area notes](fidelity-and-reconstruction/README.md)

### RQ-704

**Question.** How should a representation record its own provenance and transformation history without
becoming unmanageable?

**Why it is hard.** Provenance grows without bound under iterative editing and re-encoding, and its
privacy implications are severe.

**What would answer it.** A history model with bounded growth, defined pruning semantics, and a privacy
analysis.

**Related.** H-08 · [Area notes](fidelity-and-reconstruction/README.md)

### RQ-801

**Question.** What is the minimum interoperable surface that avoids creating yet another fragmented
ecosystem?

**Why it is hard.** Too small and RVR is a wrapper; too large and it becomes a platform that everything
must adopt, which is how fragmentation is produced.

**What would answer it.** A minimal core with explicit non-goals, tested against a set of interoperability
scenarios drawn from real pipelines.

**Related.** H-07 · [Area notes](interoperability/README.md)

### RQ-802

**Question.** Can existing formats be subsumed by lossless wrapping, or is translation inherently lossy
for identifiable classes of information?

**Why it is hard.** Wrapping is trivially lossless and uninteresting; translation into a common structure
is where the value and the loss both live. The classes of unavoidable loss are unknown.

**What would answer it.** A taxonomy of translation losses, with examples and measured magnitude, and a
clear statement of what wrapping does and does not buy.

**Related.** H-07 · [Area notes](interoperability/README.md)

### RQ-803

**Question.** How should extensibility be governed so that it does not reproduce the fragmentation it
aims to replace?

**Why it is hard.** Every governance rule for extensions is either too strict to permit innovation or
too loose to prevent divergence.

**What would answer it.** An extension model with required semantics for unknown constructs (forward
compatibility), a registry policy, and evidence from a hostile-extension test.

**Related.** H-07 · [Area notes](interoperability/README.md)

### RQ-604

**Question.** What must be true of a neural component for it to be a normative part of a format —
specification, licensing, versioning, numerical determinism, conformance, substitution?

**Why it is hard.** Each requirement is individually plausible and collectively expensive. Full numerical
determinism across hardware is not generally achievable for floating-point inference; conformance must
therefore be defined in terms of tolerances or reference outputs, and the choice of tolerance becomes part
of the format's meaning.

**What would answer it.** A requirements checklist derived from at least two independent reimplementations,
with the failure modes recorded — and a demonstration that conformance can be tested without the original
authors or their hardware.

**Related.** H-09, H-06, RQ-601, RQ-602 · [Area notes](model-independence/README.md)

### RQ-605

**Question.** Can a representation expose enough structure for a consumer device to predict decode cost —
time, memory, energy — before decoding?

**Why it is hard.** Cost depends on the decoder as much as on the content, and decoders vary. A prediction
that holds for one implementation may be wrong for another, which puts the requirement back on
conformance.

**What would answer it.** A declared cost model with measured accuracy across a device class and at least
two independent decoders, and a demonstration that the prediction is cheap relative to decoding.

**Related.** H-11, RQ-303 · [Area notes](model-independence/README.md)

---

## Adding or changing a question

Open a pull request that adds a row and a detail entry. Include:

1. the question, phrased so that an answer could be recognised;
2. why it is not already answered by an existing question;
3. what kind of evidence would settle it;
4. the area it belongs to, and any cross-area dependencies.

Questions that cannot in principle be answered are still admissible, but must be labelled `blocked`
with an explanation.
