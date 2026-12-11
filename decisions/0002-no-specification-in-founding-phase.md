# ADR-0002 — No syntax, format, or codec during the founding research phase

- **Status:** accepted — founding constraint
- **Date:** 2026-12-11
- **Decision class:** 3 — fundamental architectural constraint (founder authority)
- **Supersedes:** —

## Context

RVR was established by the founder with an explicit constraint: the founding work must not invent a
final syntax, choose an acronym expansion, adopt an existing representation as the default substrate,
ship a codec, or publish a file specification.

The reason is not caution for its own sake. The design space is unexplored, and a concrete syntax is
the most persuasive artefact in any repository — once it exists, it attracts implementation, tooling,
and advocacy, and the space of alternatives contracts before the evidence exists. A syntax written too
early becomes an architecture by default.

## Decision

During the founding research phase:

1. No RVR syntax, grammar, byte layout, or data model is defined.
2. The `.rvr` extension is reserved as a **naming convention only** and implies no content contract.
3. No codec, parser, compiler, runtime, or reference implementation is written.
4. No acronym expansion is selected for RVR.
5. No existing format is adopted as RVR's basis by default. Existing formats may be studied, compared,
   and criticised, but they do not dictate the architecture.
6. No neural architecture is assumed necessary, sufficient, or excluded.
7. No benchmarks, compression ratios, or performance figures are stated except as measured in
   registered experiments.

This constraint is lifted only by an explicit founder decision, expected no earlier than review point D in
[`../ROADMAP.md`](../ROADMAP.md).

## Consequences

**Easier.** The programme can change direction without rewriting a specification. Contributions are
forced to argue rather than to build a demo and let the demo decide.

**Harder.** There is nothing to run, which makes the project harder to evaluate and harder to attract
contributors who want to write code. The repository must earn attention with the quality of its
questions.

**Impossible.** Publishing a format, shipping a tool, or making a capability claim about `.rvr` files.

## Evidence

The constraint originates in the founder's founding brief. Its consequences are documented in
[`../specification/README.md`](../specification/README.md), and its review points in
[`../ROADMAP.md`](../ROADMAP.md).

## Reversibility

Deliberately low, and that is the point: reversing it requires a founder decision and a documented
evidentiary basis. The decision is recorded so that any future reversal is visible rather than gradual.

## Addendum — 2026-12-11

This decision constrains *syntax*, not *substance*. It does not exclude neural components from RVR, and it
must not be read as a prohibition on proposing, specifying, or analysing them. A standardised, openly
licensed, reproducible neural component is part of the design space this decision preserves. See
[ADR-0004](0004-post-ai-research-stance.md).
