# Glossary

A controlled vocabulary, so that disagreement can be about substance rather than about words. Terms are
defined as **proposed vocabulary** for this programme: they are not standard usage, and they are not
normative.

Where a term has a well-established meaning elsewhere, the definition below states how this programme
uses it and notes the difference. Where a term is deliberately left undefined, it is listed as such —
that list is as important as the definitions.

---

## Representation and format

**Representation** — a way of encoding information such that it can be stored, transmitted, inspected,
and reconstructed. Used here at the level of *structure*, independent of any particular byte layout.

**Format** — a specified representation, with normative rules for encoding and decoding. RVR is not a
format today; it is a research programme investigating whether one should exist.

**Specification** — a normative document defining a format, its conformance levels, and the behaviour
required of implementations. No RVR specification exists.

**Container** — a structure that holds other formats without unifying their representation. Contrast
**substrate**.

**Substrate** — a structure that represents information uniformly enough that operations (edit,
relate, query, reconstruct) are defined across modalities. Whether one exists is [RQ-401](research/QUESTIONS.md#rq-401);
the programme does not assume the answer.

**Envelope** — a container presented with a shared outer structure. Useful, and not a universal
representation.

**Codec** — an algorithm that encodes and decodes a class of content. A codec may be an implementation
of a format; it is never a format by itself.

**Profile** — a constrained subset of a format intended for a particular use. Profiles are a known route
to fragmentation; see [RQ-803](research/QUESTIONS.md#rq-803).

**Extension** — an addition to a format beyond its specified core. The programme treats extension design
as a governance problem, not only a technical one.

## Content

**Modality** — a kind of content with distinct perceptual and physical properties: text, still image,
moving image, audio, music, three-dimensional geometry, animation, structured data, and so on. The list
is open; a universal representation must not privilege the modalities that exist today.

**Payload** — the part of a representation that carries modality-specific content, as opposed to
structure.

**Structure** — the organisation of content: parts, relations, constraints, references, granularity,
and permitted operations.

**Semantic structure** — structure that carries meaning rather than mere layout. Its representation is
[RQ-201](research/QUESTIONS.md#rq-201), and its definition is contested.

**Cross-modal relation** — a relation between content in different modalities, such as a caption
describing an image region or a soundtrack aligned to a scene. See
[RQ-402](research/QUESTIONS.md#rq-402).

## Fidelity

**Fidelity mode** — the kind of guarantee a representation offers: exact, lossless, bounded,
perceptual, or generative. See [RQ-701](research/QUESTIONS.md#rq-701).

**Exact** — reconstruction is bit-identical to the original representation of the content.

**Lossless** — reconstruction is identical with respect to a stated domain (for example, the raster),
which may be narrower than "the content".

**Bounded** — reconstruction satisfies declared constraints within declared tolerances, which are
checkable by a conforming decoder.

**Perceptual** — reconstruction is within a stated perceptual tolerance, where the tolerance is defined
by a named metric or protocol. Note that perceptual metrics are themselves learned and contested.

**Generative** — reconstruction is produced by a process that may vary between runs, and whose output
is characterised by constraints rather than by equality. Its honesty depends on
[H-08](research/HYPOTHESES.md#h-08--generative-reconstruction-can-carry-verifiable-declared-bounds) being true, which is untested.

**Deterministic** — the same input yields the same output bytes. Distinct from **reproducible** and
**equivalent**; see [RQ-702](research/QUESTIONS.md#rq-702).

**Reproducible** — the same input satisfies the same declared constraints, possibly with different
bytes.

**Semantic fidelity** — the degree to which the meaning of the reconstruction matches the original. No
general definition exists; see [RQ-703](research/QUESTIONS.md#rq-703).

**Reconstruction** — the process of producing experienceable content from a representation. The term is
used instead of "decoding" where the process may be generative.

## Independence

**Model independence** — used in this programme in three distinct senses, which must not be conflated:

1. *definition independence* — the specification does not name a model;
2. *availability independence* — decoding does not require a model to be present;
3. *quality independence* — decoded quality does not depend materially on which model is used.

The programme currently aims for (1) and (2), and treats (3) as an open empirical question
([RQ-601](research/QUESTIONS.md#rq-601)). A claim of "model independence" without stating which sense is
incomplete.

**Hardware independence** — decoding does not presuppose a particular accelerator, instruction set,
vendor, or cloud region. Bounded in practice by [RQ-303](research/QUESTIONS.md#rq-303).

**Vendor neutrality** — no single organisation can unilaterally define, change, or withdraw the format.
A governance property, not a technical one.

## Efficiency

**Token efficiency** — the cost of a representation measured in the tokens of a named tokenizer and
version. Not interchangeable with bit cost: tokenizers are training artefacts, and their segmentation
of structure is arbitrary.

**Semantic compression** — compression that preserves meaning rather than samples. Currently a research
goal without an agreed measure; treat any specific claim with suspicion.

**Rate–distortion** — the trade-off between encoding rate and reconstruction distortion for a stated
source and distortion measure. The governing formalism in
[information theory](research/information-theory/README.md).

## Process

**Claim ladder** — the ordered levels from principle to specification, defined in
[`docs/epistemic-model.md`](docs/epistemic-model.md).

**Epistemic status** — the label attached to a claim: `established`, `hypothesised`, `assumed`,
`speculative`, or `open`.

**Registered experiment** — an experiment whose procedure, baselines, metrics, and decision rule were
published before results existed.

**Finding** — a result from a registered experiment that has survived adversarial review. Not a
proposal, and not a decision.

**Proposal** — a design argument, with a falsifiable claim and an evidence plan. Not a specification.

**Decision** — a recorded commitment, with its evidence and its reversibility. See
[`decisions/`](decisions/README.md).

**Class 1 / 2 / 3 decision** — editorial, institutional, and fundamental, respectively. Only the founder
may make a Class 3 decision. See [`GOVERNANCE.md`](GOVERNANCE.md).

**Design axis** — a dimension along which candidate designs may differ (for example: degree of
explicitness, determinism, model dependence, granularity, layering). Enumerating axes is a research
activity; choosing positions on them is an architectural decision.

**Negative result** — a documented experiment outcome that eliminates a hypothesis or design option. A
first-class contribution.

## Deliberately undefined

These terms are used in this repository **without definition**, and must remain so during the founding
phase. Defining any of them would constitute an architectural decision that has not been made.

| Term | Why it is undefined |
|---|---|
| **RVR** (the acronym) | Naming is an architectural act. An expansion would constrain the design space before it is understood. |
| **`.rvr`** (the extension) | Reserved as a naming convention only. It carries no content contract. |
| **RVR syntax** | Not invented. See [`specification/README.md`](specification/README.md). |
| **RVR data model** | Not selected. The choice between graph, tree, sequence, tensor, or something else is open. |
| **RVR conformance** | Cannot be defined before the representation is. |
| **"AI-native"** | Used as a research direction, not a technical property. Anyone who uses it as a claim must define it in context. |
| **"Universal"** | Used to describe the ambition, not a demonstrated property. Scope is an open question. |

If you find yourself needing one of these definitions in order to make an argument, that is a signal
that you are making an architectural proposal — which belongs in [`proposals/`](proposals/README.md),
clearly labelled.
