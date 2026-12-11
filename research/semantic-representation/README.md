# Semantic Representation

> **Status:** framed, not investigated. No results.

## Scope

How meaning can be represented explicitly enough to be edited, queried, and reconstructed, without
depending on a particular model, a particular ontology, or a particular language.

This area covers the representation of relations, events, constraints, references, and ambiguity. It
does **not** attempt to define meaning, and it treats any claim to have captured meaning as a claim
requiring evidence.

## Why it matters here

"AI-native" is often used to mean "a model produces it". That is not a representation; it is an output.
For RVR to be a language rather than a channel, its structure must be inspectable by something other
than the system that produced it.

The hard part is not storing labels. It is that structure implies categories, categories imply an
ontology, and ontologies are contested — culturally, disciplinarily, and politically. A universal
representation that smuggles in a worldview will fail for reasons that have nothing to do with
compression.

## Questions

- [RQ-201](../QUESTIONS.md#rq-201) — is there a modality-independent unit of meaning?
- [RQ-202](../QUESTIONS.md#rq-202) — which invariants must survive editing?
- [RQ-203](../QUESTIONS.md#rq-203) — explicit structure without a contested ontology?
- [RQ-204](../QUESTIONS.md#rq-204) — representing ambiguity instead of resolving it.

## What is established

- **Formal semantics exists for restricted domains.** Logic, programming-language semantics, and
  database theory provide precise notions of meaning for well-defined languages. None of them extends
  trivially to open-domain content.
- **Ontology engineering has a long record of partial success and expensive failure.** Shared
  vocabularies work when a community has incentives to converge, and fragment when it does not.
- **Underspecification is normal.** Natural language, images, and audio are routinely ambiguous; any
  representation that forces a single resolution discards information that may matter later.

*References are provisional; see [`../references/README.md`](../references/README.md).*

## What is open or contested

- Whether semantic structure can be represented *without* committing to a single interpretation — for
  example by representing a set of constraints rather than a resolved reading. H-05 treats this as
  testable in restricted settings.
- Whether semantic structure should be symbolic at all. A specified, openly licensed, versioned embedding
  could carry semantic structure that no ontology can express — at the cost of legibility and of the
  ability to edit it locally (RQ-404). The programme holds both possibilities open.
- Whether "meaning" is the right abstraction at all, or whether the useful notion is closer to
  *affordance*: what the information allows a reader to do.
- How provenance and interpretation interact. A representation that records who asserted what may be
  more robust than one that records only what is asserted.
- Whether the relational structure of content can be separated from the payload that carries its
  physics. H-04 bets that it can; this is the programme's central structural wager.

## Tensions with other areas

| With | Tension |
|---|---|
| [Information theory](../information-theory/README.md) | Semantic structure is expensive precisely because it is not predictable. |
| [Human readability](../human-readability/README.md) | Legible structure tends toward explicit labelling, which tends toward ontology. |
| [Multimodal unification](../multimodal-unification/README.md) | A relation model that works for text may not survive contact with continuous media. |
| [Fidelity and reconstruction](../fidelity-and-reconstruction/README.md) | Semantic invariants are natural candidates for declared fidelity bounds (RQ-703). |

## Minimal experiments

1. **Invariant survival.** Take a small corpus of structured content, apply a set of edits (insertion,
   deletion, reordering, replacement), and measure which relations survive under three candidate
   structural encodings. Question: are any invariants stable across encodings?
2. **Ontology commitment ladder.** Encode the same content at increasing levels of categorical
   commitment (free text → typed relations → full ontology) and measure (a) cost, (b) agreement between
   independent annotators, (c) usefulness for a downstream query task. The interesting result is where
   agreement collapses.
3. **Ambiguity preservation.** Construct a task where legitimate interpretations differ (e.g. pronoun
   resolution in a caption). Test whether a representation can carry both and whether a decoder can
   resolve differently while remaining conformant.

## What a negative result would mean

If semantic structure cannot be separated from a private model or an uncontestable ontology, then P-06 fails
for the semantic layer specifically: RVR could still represent *content*, but its claim to represent
*meaning* would have to be withdrawn. That would leave a useful interchange format and an honest
admission — and the programme would say so. If it can be separated only by adopting an ontology that
independent parties will not accept, the failure is social rather than technical, and no less fatal.

If invariants cannot be stabilised across encodings, then "structure survives editing" (P-08) becomes a
property of tooling rather than of representation, which changes where the engineering effort belongs.

## Reading

See [`../references/README.md`](../references/README.md), section *Semantics and knowledge
representation*.
