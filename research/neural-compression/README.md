# Neural Compression

> **Status:** framed, not investigated. No results.

## Scope

How learned models can be used to compress, represent, and reconstruct information — including as
normative parts of a representation — without becoming private dependencies. This includes codecs,
generative reconstruction, amortised inference, latent structure, and the economics of decode-time
compute.

The area is not a commitment to neural methods. A representation that uses no learned component is fully
acceptable to the programme. What is unacceptable is a representation whose meaning depends on a
component that nobody else can obtain, inspect, or rebuild.

## Why it matters here

Learned codecs currently achieve rates that hand-designed codecs struggle to match in several domains,
and generative models can reconstruct plausible detail from little data. Ignoring this would be
dishonest. But a codec whose output depends on one organisation's checkpoint is a service, not a format —
and a format that cannot be decoded when that organisation disappears cannot be archived (P-10).

The interesting question is not "neural or not". It is **where the seam lies and how it is specified**:
which part is normative, which part is a replaceable implementation, how conformance is defined when
numerics vary, and what a consumer sees when a component is absent or substituted.

## Questions

- [RQ-301](../QUESTIONS.md#rq-301) — which components may be model-dependent?
- [RQ-302](../QUESTIONS.md#rq-302) — bounded, verifiable generative reconstruction.
- [RQ-303](../QUESTIONS.md#rq-303) — minimum decoder capability and its representational consequences.

## What is established

- **Learned compression is competitive.** End-to-end trained image codecs have matched or exceeded
  classical transform codecs on standard rate–distortion metrics in published work since 2017, at
  substantially higher decode cost.
- **Generative reconstruction trades rate for plausibility.** Perceptual and distributional metrics can
  improve while distortion against the original worsens; the two objectives are not the same objective.
- **Decode cost is a real constraint.** Learned decoders have been, historically, far more expensive
  than classical ones — often by orders of magnitude on CPU — which directly bounds consumer viability.
- **Model drift changes meaning.** A decoder whose weights change may produce different output from the
  same input. This is fatal for reproducibility unless the decode path is specified, versioned, or
  tolerance-bounded.
- **Standards can specify computational components.** Audio and video codecs have long been defined by
  decoder conformance rather than by bit-identical internals, and standards work exists on compressed
  neural representations. This shows the *shape* of a solution, not that it has been achieved for
  open-domain content.

*References are provisional; see [`../references/README.md`](../references/README.md).*

## What is open or contested

- Whether a neural component can be specified, licensed, versioned, and reproduced closely enough to be
  normative rather than merely recommended (H-09, RQ-604). This is the area's central bet, and it is
  shared with [model independence](../model-independence/README.md).
- Whether declared bounds on generative output (H-08) can be checked without the original content. This
  is the difference between "approximate" as a promise and as a guarantee.
- Whether a representation can be *defined* in terms of a decoder class rather than a decoder instance —
  an approach with precedent in audio codec families, but not yet demonstrated for open-domain
  reconstruction.
- What the right unit of substitution is: weights, architecture, latent space, tolerance specification, or
  the semantic constraints a decoder must satisfy.
- Whether the energy and compute cost of generative reconstruction can be predicted and bounded well
  enough to serve consumers on constrained devices (RQ-605, H-11).

## Tensions with other areas

| With | Tension |
|---|---|
| [Model independence](../model-independence/README.md) | Every learned advantage is a dependence to be bounded; the two areas pull in opposite directions. |
| [Fidelity and reconstruction](../fidelity-and-reconstruction/README.md) | Generative decoding makes "exact" and "deterministic" modes harder to define. |
| [Human readability](../human-readability/README.md) | Learned latents are the least legible representations available. |
| [Interoperability](../interoperability/README.md) | A learned codec has no natural mapping to legacy formats; translation requires a renderer. |

## Minimal experiments

1. **Substitution test.** Build or adapt a small learned codec, then replace the decoder with (a) an
   independently trained decoder of the same architecture, (b) a different architecture, (c) an
   independently implemented decoder built only from the specification. Measure output quality and
   conformance to declared constraints. This is the operational test for H-03 and H-09.
2. **Bound verification.** Take a reconstruction task with declared invariants (e.g. "the specified
   objects must be present and in the specified spatial relations"). Ask independent decoders to check
   conformance without the original. Measure agreement. This tests H-08 directly.
3. **Decode budget survey.** Measure decode cost of representative learned codecs on a defined
   consumer device class, and derive the complexity ceiling that a universal representation could
   plausibly assume (RQ-303). Published numbers exist for some codecs; the survey's contribution would
   be the *ceiling*, not the measurements.
4. **Tolerance study.** Take one component, specify it twice — once with bit-exact intent and once with a
   declared numerical tolerance — and measure how conformance testing behaves in each case. The result
   would constrain RQ-604 and the fidelity model at the same time.

## What a negative result would mean

If a fully specified component cannot be reimplemented to conformance by an independent party, then
normative neural components can exist only under tolerance-based conformance, and the programme must
declare that limit rather than claim determinism it cannot deliver. The representation would still be
possible; its guarantees would be weaker, and P-05 would have to say so.

If declared bounds cannot be verified cheaply, then "approximate fidelity" is not a mode the programme
can offer, and generative reconstruction must be treated as an external, non-normative operation.

If neither holds, neural components are legitimate format elements — and the engineering burden moves to
specification and maintenance, which is a different problem, not a lesser one.

## Reading

See [`../references/README.md`](../references/README.md), sections *Learned compression* and
*Standardised neural components*.
