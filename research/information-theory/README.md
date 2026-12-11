# Information Theory

> **Status:** framed, not investigated. No results.

## Scope

The fundamental costs of representing information in a single, unified form: how many symbols are
required, what fidelity is achievable at a given cost, and how those quantities change when the
representation must also be human-inspectable and structurally explicit.

This area does **not** propose a coding scheme. It establishes what any scheme is up against.

## Why it matters here

Every claim that a universal representation can be "efficient" is a claim about a rate–distortion
region. If unification imposes an irreducible overhead, the programme's premise is in trouble, and it
is better to know that in Phase 1 than after building a specification.

There is a second, less obvious role. RVR wants to represent *structure* explicitly. Classical
compression theory says redundant structure costs nothing to encode only when it is predictable — but
our structure is meant to be unpredictable enough to be informative. Whether explicit structure can be
made "nearly free" is therefore an information-theoretic question with a design consequence.

## Questions

- [RQ-101](../QUESTIONS.md#rq-101) — lower bounds under a stated distortion criterion, and the cost of
  legibility.
- [RQ-102](../QUESTIONS.md#rq-102) — can one formalism cover discrete, continuous, and symbolic sources?
- [RQ-103](../QUESTIONS.md#rq-103) — marginal cost of explicit structure in bits and tokens.
- [RQ-104](../QUESTIONS.md#rq-104) — is legibility opposed to machine optimality, or Pareto-related?
- [RQ-105](../QUESTIONS.md#rq-105) — the frontier when twelve objectives are optimised together.
- [RQ-106](../QUESTIONS.md#rq-106) — can "total work" be a single quantity, or only a vector?

## What is established

These results belong to the field, not to us. They are stated here because the programme must not
pretend to have escaped them.

- **Source coding limits.** For a source and a distortion measure, the rate–distortion function bounds
  achievable compression. No representation beats that bound for the same measure; a claimed
  improvement is always a change of measure, of source model, or of side information.
- **Kolmogorov complexity.** The shortest description of an object is well defined and generally
  uncomputable. Practical codecs approximate it; none attains it.
- **No universal optimality.** No single code is optimal across all source distributions. Any universal
  design is a compromise over a class of sources, and the class must be stated.
- **Side information changes the problem.** If a decoder has access to correlated information, the
  achievable rate falls. This is directly relevant to RVR, because a decoder that "knows" about images
  in general is a form of side information — and that is precisely where model dependence enters.

*References for this section are provisional; see [`../references/README.md`](../references/README.md).*

## What is open or contested

- Whether the notion of distortion can be made uniform across modalities, or whether "semantic
  distortion" is a useful abstraction at all. (Our view: it is currently a placeholder, not a metric.)
- Whether the cost of explicit structure can be amortised by predictability — H-01 asserts it can, but
  the assertion has no evidence.
- How to account for token cost, which is neither a bit cost nor a semantic cost, and which depends on
  a tokenizer that is itself a model artefact.
- Whether "human-inspectable" can be expressed as a constraint on the achievable region rather than as a
  post-hoc filter.
- Whether the twelve-objective vector in [`../../RESEARCH.md`](../../RESEARCH.md#4-the-objective-vector)
  has a non-degenerate Pareto frontier, or whether every objective trades monotonically against every
  other (RQ-105). A degenerate frontier would still be a result: it would mean that "work compression"
  (H-10) is not possible in general, only locally.
- Whether work — joules, FLOPs, tokens, human minutes — can be aggregated at all without smuggling in
  exchange rates that vary by context (RQ-106).

## An accounting note on energy and compute

Two objectives are usually omitted from format discussions and should not be:

- **Decode energy.** A format that is materially smaller and substantially more expensive to decode may
  be a net loss on battery-powered devices, and a net loss for the grid at scale. No claim of efficiency
  is complete without it.
- **Amortised encode cost.** Generative and learned encoders can be expensive at write time. A format
  used by millions of consumers must account for the cost of *creation*, not only of consumption.

Neither quantity is easy to measure honestly — device class, utilisation, and measurement boundaries all
matter — and the programme treats both as open measurement problems rather than as settled metrics.

## Tensions with other areas

| With | Tension |
|---|---|
| [Human readability](../human-readability/README.md) | Explicit structure may be the only legible form, and the most expensive one. |
| [Model independence](../model-independence/README.md) | Side information (a model) is exactly what makes low rates achievable; independence removes it. |
| [Semantic representation](../semantic-representation/README.md) | A semantic distortion measure is required for RQ-101/102 to be well posed, and does not yet exist. |
| [Multimodal unification](../multimodal-unification/README.md) | If modalities have incompatible source models, a unified rate–distortion statement may be impossible. |

## Minimal experiments

Each is deliberately small, and each can be run without committing to an architecture.

1. **Structure overhead curve.** Take a fixed corpus (e.g. a set of richly annotated documents with
   images). Encode it with (a) no explicit structure, (b) minimal structure, (c) full structure.
   Measure bits at matched reconstruction quality. Question: does the marginal cost of structure fall?
2. **Token vs bit cost divergence.** For the same three encodings, measure token counts under two
   tokenizers. Report the correlation. If token cost is largely independent of bit cost, that is a
   finding with immediate design consequences.
3. **Side-information accounting.** Measure how much of a learned codec's advantage disappears when the
   decoder is denied access to a model trained on the same distribution, and how much returns when the
   model is replaced by a second, independently trained model. The first number is the dependence tax;
   the second is what standardisation can recover (RQ-301, H-09).
4. **Objective-vector sweep.** For one corpus and one task, measure four objectives simultaneously — size,
   decode time, decode energy, and a legibility score — across three or four encodings. Plot the resulting
   points. The experiment's value is not the numbers but whether a non-degenerate frontier appears at all
   (RQ-105).

## What a negative result would mean

If the marginal cost of explicit structure stays proportional to its size across scales, H-01 fails,
and legibility becomes a *priced* property rather than a free one. The programme would not end, but its
claims would have to change: RVR would have to argue that legibility is worth a measured cost, rather
than that it is costless. That is a weaker and more honest position, and it must be stated as such.

If RQ-102 shows no unified formalism is possible, unification remains an engineering ambition rather
than a theoretical one — which raises, not lowers, the burden of proof.

If the objective frontier is degenerate — every objective trading monotonically against every other with
no region of mutual improvement — then work compression (H-10) is not achievable in general, and the
programme must restrict its efficiency claims to specific, measured contexts.

## Reading

See [`../references/README.md`](../references/README.md), sections *Information theory and complexity*
and *Learned compression*.
