# Fidelity and Reconstruction

> **Status:** framed, not investigated. No results.

## Scope

How a representation declares what it guarantees, how those guarantees are negotiated between
producer and consumer, and how they are verified. Covers exact, lossless, bounded, perceptual, and
generative modes, together with provenance and transformation history.

## Why it matters here

Most formats answer "how faithful is this?" with a format name and a habit: a JPEG is "good enough",
a PNG is "lossless", a text file is "exact". Those answers are ambiguous — a PNG is lossless with
respect to its raster, not with respect to the photograph it encodes — and they break down entirely
once reconstruction is generative.

If RVR is to be trusted with information that matters, fidelity must be a declared, checkable property
of the representation, not an assumption inherited from a file extension.

## Questions

- [RQ-701](../QUESTIONS.md#rq-701) — declaring, negotiating, and verifying fidelity modes.
- [RQ-702](../QUESTIONS.md#rq-702) — determinism under generative reconstruction.
- [RQ-703](../QUESTIONS.md#rq-703) — semantic rather than numerical error.
- [RQ-704](../QUESTIONS.md#rq-704) — provenance without unbounded growth.

## What is established

- **Lossy and lossless are relative to a reference domain.** A compressed image is lossy with respect
  to pixels and may be lossless with respect to a perceptual metric's tolerance band.
- **Deterministic decoding is achievable when the decoder is specified.** Reproducibility across
  implementations requires bit-exact normative behaviour, which in turn requires a precise
  specification — a substantial engineering commitment.
- **Provenance systems exist** in document and media workflows, and they consistently struggle with
  growth, privacy, and verification. Their failure modes are instructive.
- **Verification requires a reference or a constraint.** Without one of these, "approximate fidelity"
  cannot be checked, and a claim that cannot be checked is not a guarantee.

*References are provisional; see [`../references/README.md`](../references/README.md).*

## What is open or contested

- Whether a single declaration language can express exactness, tolerance bands, invariants, and
  generative constraints without becoming a programming language of its own. This is a real risk: a
  rich enough declaration system is a specification language, and specification languages are hard.
- Whether *semantic* fidelity (RQ-703) is measurable at all beyond narrow task classes. Our position is
  that it is currently a research target, not a tool.
- How fidelity is defined when the decoder is a standardised neural component. Tolerance-based
  conformance may be the only honest answer, and if so, the fidelity declaration must carry the tolerance
  rather than promise exactness (RQ-604).
- What "deterministic" should mean for generative reconstruction (RQ-702). Three candidate notions:
  *reproducible* (same declared constraints satisfied), *deterministic* (same bytes), and *equivalent*
  (same semantics under a stated relation). They have different costs and different uses.
- How provenance can be bounded. Every edit adds history; unbounded history is a privacy and storage
  problem, and pruning changes the meaning of the artefact.

## Tensions with other areas

| With | Tension |
|---|---|
| [Neural compression](../neural-compression/README.md) | Generative modes make exactness unavailable by construction. |
| [Model independence](../model-independence/README.md) | Verification requires a decoder; a model-dependent decoder makes verification model-dependent. |
| [Semantic representation](../semantic-representation/README.md) | Semantic invariants are the natural content of a fidelity declaration, and they need a semantic model. |
| [SECURITY.md](../../SECURITY.md) | Declarations are attack surface: a forged fidelity claim is a security problem, not only a technical one. |

## Minimal experiments

1. **Declaration cost.** For a fixed corpus, add fidelity declarations at increasing precision
   (format label → global metric → per-region bounds → semantic invariants). Measure size overhead and
   verifier effort. The interesting quantity is marginal cost per unit of guarantee.
2. **Conformance agreement.** Implement two independent checkers for a declared bound and measure their
   agreement on whether outputs conform. If checkers disagree, the bound is under-specified, and that is
   the finding (H-08).
3. **Determinism taxonomy.** Take a generative reconstruction task and characterise the three notions
   of determinism empirically: what is preserved across seeds, across implementations, and across model
   versions. Report the taxonomy with measurements.

## What a negative result would mean

If declarations cannot be verified cheaply, then approximate fidelity is not a mode RVR can offer, and
the representation must be restricted to exact or bounded-by-construction content for any claim of
guarantee. Generative reconstruction could still exist, but as an explicitly non-normative operation
outside the format's guarantees.

If provenance cannot be bounded without losing meaning, the programme must choose between auditable
history and manageable artefacts, and say which it chose and why.

## Reading

See [`../references/README.md`](../references/README.md). Digital preservation literature is a known gap
in the current list.
