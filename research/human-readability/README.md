# Human Readability

> **Status:** framed, not investigated. No results.

## Scope

What makes a representation inspectable, comprehensible, and editable by people — including people
without engineering training — and how that property can be measured rather than asserted.

This area covers perception, editing, error recovery, accessibility, and the human factors of
long-lived formats. It does not prescribe a surface syntax.

## Why it matters here

RVR is intended for ordinary people, not only for engineers and research labs. That intention has a
technical consequence: a representation whose content can only be recovered through an opaque
decoder cannot be inspected, corrected, or trusted, and will not be adopted by anyone who is not
already committed.

Legibility is also a *safety* property. A format that nobody can inspect is a format in which mistakes
and manipulation are undetectable.

Legibility is one of twelve objectives, not a veto over the others. The programme's claim is that it can
be improved at a measurable price — not that it must be maximised at any cost. A representation that is
opaque to a user but auditable by a trusted procedure is a failure of P-11; one that is legible but
unusable on a low-end device is a failure of P-07. Both count.

## Questions

- [RQ-501](../QUESTIONS.md#rq-501) — what makes a representation editable by a non-engineer, measurably?
- [RQ-502](../QUESTIONS.md#rq-502) — one canonical structure, two projections?
- [RQ-503](../QUESTIONS.md#rq-503) — graceful degradation under imperfect editing.

## What is established

- **Legibility is not binary.** Readability depends on the reader's model of the structure, on tooling,
  and on the task. Studies of end-user programming and document editing consistently find that
  comprehension is driven by visible structure and immediate feedback, not by lexical simplicity alone.
- **Text is not automatically legible.** A large JSON file, a deeply nested XML document, and a
  minified source file are all text and all opaque to most readers.
- **Binary is not automatically opaque.** Well-designed binary structures with documented layouts are
  inspected routinely in systems work; the obstacle is tooling and documentation, not the encoding per se.
- **Editing locality matters more than appearance.** The practical test is whether a person can change
  one thing without breaking another.

*References are provisional; see [`../references/README.md`](../references/README.md).*

## What is open or contested

- Whether a dual-view model (H-02) is viable: one canonical structure with a human-oriented projection
  and a machine-oriented projection. The risk is that the projections diverge until they are two
  formats.
- Whether legibility can be measured with tasks rather than opinions. Candidate tasks: locate a
  specified element, correct a deliberate error, extend a structure, verify that an edit did what was
  intended, and predict the effect of a change.
- Whether accessibility constraints (screen readers, low vision, motor constraints, cognitive load)
  can drive representation design rather than being retrofitted by tools.
- How a representation should behave when a human edits it into an invalid or ambiguous state. Most
  formats fail catastrophically; RQ-503 asks whether partial validity can be first-class.

## Tensions with other areas

| With | Tension |
|---|---|
| [Information theory](../information-theory/README.md) | Explicit structure aids legibility and costs bits; the trade-off is unpriced. |
| [Neural compression](../neural-compression/README.md) | Learned latents are maximally efficient and minimally legible. |
| [Semantic representation](../semantic-representation/README.md) | Human-legible semantics tends toward labelled categories, i.e. ontology. |
| [Interoperability](../interoperability/README.md) | Tools that render structure legibly must exist for every platform, or legibility is class-dependent. |

## Minimal experiments

1. **Task-based legibility.** Recruit participants without a technical background (and, separately,
   developers). Give them the same content in three encodings and five tasks (locate, correct, extend,
   verify, predict). Measure time and error rate. This operationalises RQ-501 and is the only credible
   way to say "readable".
2. **Projection round-trip.** Implement a minimal two-view scheme over one canonical structure. Measure
   round-trip fidelity after human edits made in the human view, and after machine edits made in the
   machine view. Divergence is the failure mode to quantify (H-02).
3. **Damaged-document probe.** Corrupt a representation at controlled positions and ask participants
   and tools to recover what they can. Compare with a conventional format. This tests RQ-503.

## What a negative result would mean

If no encoding improves legibility without a proportional cost in tokens or bits, then P-02 and P-11
hold only as aspirations, and RVR must choose which users it is for. The programme would then have to
say plainly that it optimises for machine comprehension with a human-audit path, rather than claiming
equal service to both.

If dual views cannot be kept in sync, the honest design is a single view that is legible to *some*
people and tooling for the rest — which is what existing formats do, and the differentiation weakens.

## Reading

See [`../references/README.md`](../references/README.md). Human factors and accessibility literature is
under-represented in the current list and is a known gap.
