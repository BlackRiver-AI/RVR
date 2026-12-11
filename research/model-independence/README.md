# Model Independence

> **Status:** framed, not investigated. No results.

## Scope

What it means for a representation to be independent of any particular model, and how that independence
can be defined, tested, and preserved over time.

This area is the programme's most important philosophical commitment and its most awkward engineering
constraint. It is also the area where the vocabulary is least settled: "open", "model-agnostic", and
"vendor-neutral" are used interchangeably in the field and mean different things.

## Why it matters here

If RVR's meaning depends on a model, then RVR is not a format but an interface to a service. Such an
interface can be valuable, but it is not what this programme claims to be building, and it cannot
satisfy P-10 (archival integrity) or P-01 (no single owner of the future).

Independence is also what makes long-term preservation possible: a specification that a competent
engineer can implement from the document, decades later, without access to a checkpoint or a vendor.

## Questions

- [RQ-601](../QUESTIONS.md#rq-601) — a formal definition of model independence.
- [RQ-602](../QUESTIONS.md#rq-602) — decodability when preferred models are gone.
- [RQ-603](../QUESTIONS.md#rq-603) — model-agnostic decoding without collapsing to raw samples.

## What is established

- **Formats have historically outlived implementations.** Text encodings, image formats, and container
  specifications have remained decodable long after their original tooling disappeared, because the
  specification was sufficient.
- **Formats have also failed to outlive their dependencies.** Documents that require a specific
  application version, or media that requires a specific codec binary, become unreadable when that
  dependency is lost. Digital preservation practice treats format specification, not software, as the
  durable artefact.
- **Model behaviour is not stable.** Retraining, fine-tuning, quantisation, and version changes alter
  outputs. A decode path defined by "the model" is therefore not reproducible.

*References are provisional; see [`../references/README.md`](../references/README.md).*

## What is open or contested

- **Three notions of independence, which are not equivalent:**
  1. *Definition independence* — the specification does not name a model.
  2. *Availability independence* — decoding does not require a model to be present.
  3. *Quality independence* — decoded quality does not depend materially on which model is used.
  The programme currently requires (1) and (2), and treats (3) as an empirical question. This
  distinction should be made explicit in any proposal.
- Whether a decoder *class* can substitute for a decoder *instance*: "any decoder satisfying these
  constraints" is a specifiable notion, and if it works it changes the problem from identity to
  conformance.
- How degradation is declared: if a learned enhancement is absent, what does the consumer see, and how
  do they know?
- Whether independence can be tested without an exhaustive set of alternatives — a practical problem,
  since "we tried two models" is weak evidence.

## Tensions with other areas

| With | Tension |
|---|---|
| [Neural compression](../neural-compression/README.md) | The stronger the independence requirement, the less of the learned advantage is available. |
| [Information theory](../information-theory/README.md) | A model is side information; removing it raises the achievable rate. |
| [Fidelity and reconstruction](../fidelity-and-reconstruction/README.md) | A model-independent generative mode is a contradiction unless bounds are the definition of fidelity. |
| [Interoperability](../interoperability/README.md) | Independence is what makes long-term translation possible, and what makes short-term translation expensive. |

## Minimal experiments

1. **Definition audit.** Take three existing "open" formats that involve learned components or hosted
   services and classify them under the three notions above. The result is a vocabulary contribution:
   a checklist that any RVR proposal must pass.
2. **Substitution matrix.** For a candidate design, systematically substitute each component with an
   alternative and record what is preserved, degraded, or lost. Publish the matrix rather than a
   summary judgement (H-03).
3. **Cold-decoder test.** Give an implementer the specification only — no reference code, no weights —
   and ask them to produce a decodable result for a simple case. Time-to-first-output and quality are
   the measurements. This is the operational meaning of P-10 (H-06).

## What a negative result would mean

If quality independence fails badly — i.e. output quality collapses under substitution — then the
programme's claim to a model-independent representation must be narrowed to *definition and
availability* independence, and the quality claim withdrawn. That is still a meaningful position, but
it is a much weaker one, and must not be described as "works with any AI".

If a cold decoder cannot be built from the specification in reasonable time, the representation is not
archival in practice, whatever its formal properties.

## Reading

See [`../references/README.md`](../references/README.md), sections *Systems and standards design* and
*Learned compression*.
