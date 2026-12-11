# Model Independence

> **Status:** framed, not investigated. No results.

## Scope

What it means for a representation to be independent of any *particular* model, and how that independence
can be defined, tested, and preserved over time — including when the representation deliberately contains
standardised neural components.

This area is the programme's most important commitment and its most misunderstood constraint. It is not
opposed to neural computation. It is opposed to **private, unavailable, or irreproducible** computation
determining what a file means.

## Why it matters here

If the meaning of a representation depends on a checkpoint that only one organisation holds, then the
representation is not a format but an interface to a service. That interface may be valuable, but it
cannot satisfy P-06 (no private dependency), P-10 (archival integrity), or P-01 (no single owner of the
future).

Independence is also what makes long-term preservation possible: a specification that a competent
engineer can implement from the document and deposited artefacts, decades later, without access to a
vendor or a hosted endpoint.

But independence is not the same as *absence*. A symbol table is a dependency too, as is a colour profile,
a font, a reference decoder binary, or a table of trained probabilities. What distinguishes a legitimate
component from an illegitimate one is not whether it was learned; it is whether it can be obtained,
inspected, versioned, and reproduced by anyone.

## Questions

- [RQ-601](../QUESTIONS.md#rq-601) — a formal definition of model independence.
- [RQ-602](../QUESTIONS.md#rq-602) — decodability when preferred components are unavailable.
- [RQ-603](../QUESTIONS.md#rq-603) — independent decoding without collapsing to raw samples.
- [RQ-604](../QUESTIONS.md#rq-604) — what makes a neural component normative rather than a dependency.
- [RQ-605](../QUESTIONS.md#rq-605) — predicting decode cost before decoding.

## What is established

- **Formats have historically outlived implementations.** Text encodings, image formats, and container
  specifications have remained decodable long after their original tooling disappeared, because the
  specification was sufficient. Digital preservation practice treats the specification, plus obtainable
  supporting artefacts, as the durable thing — not the software.
- **Formats have also failed to outlive their dependencies.** Documents that require a specific
  application version, or media that require a specific codec binary, become unreadable when that
  dependency is lost.
- **Model behaviour is not stable.** Retraining, fine-tuning, quantisation, and version changes alter
  outputs. A decode path defined by "the model" is therefore not reproducible.
- **Standards can specify computational components without specifying an implementation.** Audio and video
  codecs have long been written in terms of decoder conformance rather than bit-identical decoder
  internals, and standards work on compressed neural representations exists. This is evidence that the
  technical problem is tractable in principle, not evidence that it has been solved for open-domain content.

*References are provisional; see [`../references/README.md`](../references/README.md).*

## What is open or contested

- **Four notions, which are not equivalent:**
  1. *definition independence* — the specification does not name a private artefact;
  2. *availability independence* — decoding does not require a component that cannot be obtained;
  3. *reproducibility independence* — an independent party can rebuild or reproduce the component's
     behaviour from public artefacts;
  4. *quality independence* — decoded quality does not depend materially on which conforming component is
     used.

  The programme currently treats (1) and (2) as hard requirements, (3) as the central technical question
  ([RQ-604](../QUESTIONS.md#rq-604)), and (4) as an empirical question that may have a negative answer.
  A claim of "model independence" without saying which sense is incomplete.
- Whether a neural component can be specified with sufficient numerical determinism for conformance
  testing, or whether tolerance-based conformance is the only honest option. A tolerance-based standard is
  weaker but may be sufficient; the choice belongs to the specification, not to a slogan.
- Whether *quality* independence is achievable at all, or whether conforming decoders will always differ
  perceptibly. If they do, fidelity declarations must absorb the difference.
- How to test independence without an exhaustive set of alternatives — "we tried two models" is weak
  evidence, and a conformance suite is the only serious alternative.

## Tensions with other areas

| With | Tension |
|---|---|
| [Neural compression](../neural-compression/README.md) | The stronger the reproducibility requirement, the more engineering the learned advantage costs. |
| [Information theory](../information-theory/README.md) | A model is side information; removing it raises the achievable rate. Keeping it and standardising it is a third option that neither area currently models well. |
| [Fidelity and reconstruction](../fidelity-and-reconstruction/README.md) | A reproducible generative component is only meaningful if its bounds are declared and checkable. |
| [Interoperability](../interoperability/README.md) | Independence is what makes long-term translation possible, and what makes short-term translation expensive. |
| [Human readability](../human-readability/README.md) | Latent components are the least inspectable; a specification may need a human-auditable projection. |

## Minimal experiments

1. **Conformance reimplementation.** Specify a component in enough detail for an independent team to
   rebuild it, then have that team do so without sharing code. Measure output agreement. This is the
   operational test of H-09, and the only convincing evidence for RQ-604.
2. **Substitution matrix.** For a candidate design, substitute each component with an alternative and
   record what is preserved, degraded, or lost. Publish the matrix rather than a summary judgement (H-03).
3. **Cold-decoder test.** Give an implementer the specification and deposited artefacts — no reference
   code, no shared tooling — and ask for a decodable result for a simple case. Time-to-first-output and
   quality are the measurements. This is the operational meaning of P-10 and H-06.
4. **Cost prediction.** Ask two independent decoders to predict decode time and memory from the
   representation alone, then measure the error (H-11, RQ-605).

## What a negative result would mean

If a neural component cannot be reimplemented to conformance even with full disclosure, then the honest
position is that such components can be *normative only at a declared tolerance*, and the programme must
say so — adjusting P-05 and P-04 rather than pretending otherwise.

If quality independence fails badly, the claim narrows to definition, availability, and reproducibility
independence, and the quality claim is withdrawn. That is still a meaningful position, but it must never
be described as "works with any AI".

## Reading

See [`../references/README.md`](../references/README.md), sections *Systems and standards design*,
*Learned compression*, and *Standardised neural components*.
