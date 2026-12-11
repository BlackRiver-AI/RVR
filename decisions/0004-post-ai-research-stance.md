# ADR-0004 — Adopt a post-AI stance: neural components are not excluded

- **Status:** accepted — directed by the founder at the public launch review
- **Date:** 2026-12-11
- **Decision class:** 3 (foundational)
- **Supersedes:** the restrictive readings of P-06, H-04 and H-06 in the founding commit

## Context

The founding documents were written to prevent RVR from becoming an interface to a vendor's model. In
practice, several passages over-corrected: they treated the *absence* of learned components as a virtue,
placed a "relational, not sample-level" ceiling on unification, and made a non-learned decoder the
condition of archival integrity.

That is a pre-AI reflex, not a post-AI position. It would exclude exactly the design space the initiative
exists to explore — including a format in which a specified, openly licensed, reproducible neural
component is a normal part of the representation.

The founder reviewed the foundation and directed that the research space remain open: neural networks may
become fundamental to encoding, decoding, or representation; model independence must not be confused with
the prohibition of standardised neural components; and unification may occur at the deepest
representational level rather than only between conventional media objects.

## Decision

1. **P-06 is restated.** Independence means the absence of *private, unavailable, or irreproducible*
   components — not the absence of models. A standardised, openly licensed, versioned, reproducible neural
   component is a legitimate part of a representation.
2. **H-04 is restated.** Unification is not assumed to stop at relational structure. Relational, latent,
   and hybrid substrates are competing hypotheses.
3. **H-06 is restated.** Archival integrity requires reproducibility, not the absence of learned
   components.
4. **H-09, H-10 and H-11 are registered** to make the newly opened space testable: normative neural
   components; work compression across the objective vector; predictable decode cost.
5. **P-09 is restated** as multi-objective: no single-number efficiency claim is admissible, and the twelve
   objectives in [`../RESEARCH.md`](../RESEARCH.md#4-the-objective-vector) must be reported.

No syntax, codec, or specification is authorised by this decision. ADR-0002 remains in force.

## Consequences

**Easier.** The programme can work on learned representations, joint embeddings, and neural decoders
without arguing against its own principles. Competitors and collaborators are judged on reproducibility
rather than on technique.

**Harder.** Reproducibility is now a technical burden falling on proposals that use learned components:
licensing, versioning, tolerances, conformance. That burden must be carried, not waived.

**Impossible.** A representation defined by a private checkpoint or a hosted endpoint remains out of scope.
The original protection is intact; only its over-broad reading is removed.

## Evidence

Founder review of the founding materials, 2026-12-11. The revisions are visible in
[`../PRINCIPLES.md`](../PRINCIPLES.md), [`../research/HYPOTHESES.md`](../research/HYPOTHESES.md) and
[`../research/QUESTIONS.md`](../research/QUESTIONS.md).

## Reversibility

Moderate. The principles could be narrowed again, but hypotheses built on the open stance would have to be
retired. The change is recorded so that any later narrowing is deliberate and visible.
