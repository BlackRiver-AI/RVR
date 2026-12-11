# Neural Compression

> **Status:** framed, not investigated. No results.

## Scope

How learned models can be used to compress and reconstruct information without becoming the definition
of the representation. This includes codecs, generative reconstruction, amortised inference, and the
economics of decode-time compute.

The area is explicitly **not** a commitment to neural methods. A representation that uses no learned
component is fully acceptable to the programme; what is unacceptable is a representation whose meaning
depends on an unspecified model.

## Why it matters here

Learned codecs currently achieve rates that hand-designed codecs struggle to match in several domains,
and generative models can reconstruct plausible detail from little data. Ignoring this would be
dishonest. But a codec whose output depends on a checkpoint is a service, not a format — and a format
that cannot be decoded without a specific model cannot be archived (P-10).

The interesting question is not "neural or not". It is **where the seam lies**: which part of the
pipeline is specification, which part is a replaceable implementation, and how the interface between
them is defined so that substitution is possible.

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
  same input. This is fatal for reproducibility unless the decode path is pinned or specified.

*References are provisional; see [`../references/README.md`](../references/README.md).*

## What is open or contested

- Whether "model-independent at the format level" is achievable while retaining most of the learned
  codec's advantage. H-03 asserts localisation is possible; this is the area's central bet.
- Whether declared bounds on generative output (H-08) can be checked without the original content. This
  is the difference between "approximate" as a promise and as a guarantee.
- Whether a representation can be *defined* in terms of a decoder class rather than a decoder instance —
  an approach with precedent in audio codec families, but not yet demonstrated for open-domain
  reconstruction.
- What the right unit of substitution is: weights, architecture, latent space, or the semantic
  constraints a decoder must satisfy.

## Tensions with other areas

| With | Tension |
|---|---|
| [Model independence](../model-independence/README.md) | Every learned advantage is a dependence to be bounded; the two areas pull in opposite directions. |
| [Fidelity and reconstruction](../fidelity-and-reconstruction/README.md) | Generative decoding makes "exact" and "deterministic" modes harder to define. |
| [Human readability](../human-readability/README.md) | Learned latents are the least legible representations available. |
| [Interoperability](../interoperability/README.md) | A learned codec has no natural mapping to legacy formats; translation requires a renderer. |

## Minimal experiments

1. **Substitution test.** Build or adapt a small learned codec, then replace the decoder with (a) an
   independently trained decoder of the same architecture, (b) a different architecture, (c) a
   non-learned fallback. Measure output quality and conformance to declared constraints. This is the
   operational test for H-03.
2. **Bound verification.** Take a reconstruction task with declared invariants (e.g. "the specified
   objects must be present and in the specified spatial relations"). Ask independent decoders to check
   conformance without the original. Measure agreement. This tests H-08 directly.
3. **Decode budget survey.** Measure decode cost of representative learned codecs on a defined
   consumer device class, and derive the complexity ceiling that a universal representation could
   plausibly assume (RQ-303). Published numbers exist for some codecs; the survey's contribution would
   be the *ceiling*, not the measurements.

## What a negative result would mean

If substitution consistently breaks output, then learned components are load-bearing, and the honest
conclusion is that RVR can specify *interfaces to* learned reconstruction but not a model-independent
representation that uses one. The programme would then need to choose between a weaker representation
(pure structure, no learned reconstruction) and an explicit dependence that violates P-06.

If declared bounds cannot be verified cheaply, then "approximate fidelity" is not a mode the programme
can offer, and generative reconstruction must be treated as an external, non-normative operation.

## Reading

See [`../references/README.md`](../references/README.md), section *Learned compression*.
