# Research Areas

This directory holds the working notes of the programme. Each area has a fixed home, a question set,
prior-art notes, and a list of minimal experiments that could be run **without committing to an
architecture**.

| Area | ID range | Central question |
|---|---|---|
| [Information theory](information-theory/README.md) | 1xx | What are the fundamental costs of unified representation? |
| [Semantic representation](semantic-representation/README.md) | 2xx | Can meaning be represented without a particular model or ontology? |
| [Neural compression](neural-compression/README.md) | 3xx | How may learned models be used without becoming private dependencies? |
| [Multimodal unification](multimodal-unification/README.md) | 4xx | Is there a shared substrate across modalities, and at what depth? |
| [Human readability](human-readability/README.md) | 5xx | Can legibility survive efficiency? |
| [Model independence](model-independence/README.md) | 6xx | What does model independence mean, formally? |
| [Fidelity and reconstruction](fidelity-and-reconstruction/README.md) | 7xx | How are exactness and generation declared and verified? |
| [Interoperability](interoperability/README.md) | 8xx | How does a new substrate avoid reproducing fragmentation? |

Two commitments run through every area:

1. **Post-AI framing.** Intelligence is assumed to be part of computing infrastructure, not an add-on to
   formats designed without it. Neural components are neither excluded nor privileged; they are judged by
   whether they can be specified, licensed, versioned, and reproduced.
2. **Multi-objective accounting.** No area may claim "efficiency" without naming which objectives improved
   and which worsened. The twelve objectives are defined in
   [`../RESEARCH.md#4-the-objective-vector`](../RESEARCH.md#4-the-objective-vector).

## Exploratory foundations

[`foundations/`](foundations/README.md) is not a ninth area. It holds speculative material that sits
*upstream* of the registers: questions not yet precise enough to answer, framings that may be wrong, and a
provenance record of the discussions that produced them. Nothing there is a finding, a registered
hypothesis, or a decision — and surviving discussion does not make it one.

## Registers

- [`QUESTIONS.md`](QUESTIONS.md) — all research questions, numbered by area.
- [`HYPOTHESES.md`](HYPOTHESES.md) — falsifiable claims, all currently untested.
- [`METHODOLOGY.md`](METHODOLOGY.md) — the standard any empirical claim must meet.
- [`references/`](references/README.md) — prior art and reading, with verification status.

## What an area note contains

Each area's `README.md` follows the same structure, so that areas can be compared:

1. **Scope** — what the area does and does not cover.
2. **Why it matters here** — the specific way it constrains a universal representation.
3. **Questions** — links to the register.
4. **What is established** — results from the literature, attributed and verifiable.
5. **What is open or contested** — our reading of the gaps, clearly marked as interpretation.
6. **Tensions with other areas** — where a choice in one area forces a choice in another.
7. **Minimal experiments** — the smallest study that would move the area forward.
8. **What a negative result would mean** — how the programme would change if the area's hope fails.

## Conventions

- Question IDs (`RQ-201`) and hypothesis IDs (`H-04`) are global and never reused.
- Prior art is cited with a link or a full reference; unverified references are marked
  `verification pending`. See [`references/README.md`](references/README.md).
- Area notes describe **problems**, not solutions. A proposed solution belongs in
  [`../proposals/`](../proposals/README.md).
- Wording that asserts a capability ("RVR supports…", "RVR achieves…") is prohibited until the
  corresponding decision is accepted. See [`../CONTRIBUTING.md`](../CONTRIBUTING.md).

## Maturity

All eight areas are at the same stage: **framed, not investigated**. None has a literature review
complete enough to be cited, none has a registered experiment, and none has produced a finding. Any
impression of completeness is an artefact of good structure, not of good evidence.
