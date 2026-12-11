<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/branding/rvr-banner-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="assets/branding/rvr-banner-light.svg">
  <img src="assets/branding/rvr-banner-dark.svg" alt="BlackRiver RVR — The lingua franca of the AI era" width="100%">
</picture>

<br>

> **Status — founding research phase.** This repository contains a research programme, not a product.
> There is **no RVR format, no `.rvr` syntax, no codec, no parser, no runtime, and no formal specification**.
> Nothing here has been benchmarked, implemented, or validated. Every technical statement marked as a
> hypothesis is untested. See [`specification/`](specification/README.md) for the explicit non-existence statement.

---

## What would digital information look like if humans and artificial intelligence had designed computing together from the beginning?

That is the question this repository exists to investigate.

RVR is an open research initiative to determine whether a single, AI-native representation of digital
information is possible — one representation for text, images, audio, video, animation, structured data,
and the semantic relations between them. Not a document format. Not a markup language. Not a container
of familiar files under a new extension.

A common language through which humans and artificial intelligence can understand, create, exchange,
edit, and experience information together.

<p align="center"><strong>One format. Every modality. Any intelligence.</strong></p>

---

## Why this question, and why now

The representations that carry most digital information today were designed for a world in which
artificial intelligence was not infrastructure. They are not defective — they are extraordinarily
successful artefacts of their time, and much of modern computing depends on them.

But they encode a division of labour that is no longer the only one available:

| Assumption of the legacy landscape | What becomes possible when intelligence is a participant |
|---|---|
| Content is authored once and consumed by a human or rendered by a fixed pipeline. | Content can be interpreted, re-expressed, and reconstructed by systems that understand it. |
| Structure is either machine-optimized or human-readable, rarely both. | A shared structure can carry both, if the representation is designed for translation rather than for a single reader. |
| Every modality is a separate specification, toolchain, and failure mode. | Modalities could share a substrate for structure, provenance, relations, and fidelity — while keeping specialized coding where physics demands it. |
| Fidelity is an implementation detail or a fixed number. | Fidelity could be declared, negotiated, and verified inside the representation itself. |
| Formats are passive containers. | A representation could describe what it means, what it permits, and what it cannot promise. |

None of this is established. Each row is a design space to be explored, not a claim about what RVR
already does. The honest starting point is a set of hard, possibly insurmountable problems — and a
commitment to find out.

## What this repository is, and is not

| This repository **is** | This repository **is not** |
|---|---|
| A research programme with explicit questions, hypotheses, and falsification criteria | A standard, a draft specification, or an implementation |
| A record of design tensions, prior art, and open problems | A claim that existing formats are obsolete or have failed |
| A proposal process for competing, testable ideas | A place to promote one architecture before the evidence exists |
| An invitation to researchers, engineers, and AI agents | A vendor product announcement |

RVR is at the very beginning. The most valuable contribution right now is not code — it is a sharper
question, a counterexample, or a negative result.

## The founding bet, stated honestly

We are investigating a hypothesis, not announcing a conclusion:

> That a representation designed from the outset for both human and machine comprehension may achieve
> something neither the legacy format landscape nor model-specific interfaces can: a stable,
> inspectable, model-independent substrate for information, whose fidelity and semantics are declared
> rather than assumed.

The hypothesis may be false. If it is, we intend to demonstrate that clearly and publish the result.
See [`ROADMAP.md`](ROADMAP.md) for the stop conditions under which the programme would conclude
that universal representation is not achievable in its current formulation.

## The research programme

Eight intersecting areas, each with its own question register, prior art, and minimal experiments.
None of them has been resolved; all of them may reshape the others.

| Area | Core tension it holds |
|---|---|
| [Information theory](research/information-theory/README.md) | What are the limits of representing many modalities under one rate–distortion framework? |
| [Semantic representation](research/semantic-representation/README.md) | Can meaning be represented without borrowing a contested ontology or a particular model? |
| [Neural compression](research/neural-compression/README.md) | How much may a format depend on learned models before it stops being a format? |
| [Multimodal unification](research/multimodal-unification/README.md) | Is there a shared substrate, or only a shared container? |
| [Human readability](research/human-readability/README.md) | Can inspection and editability survive contact with machine efficiency? |
| [Model independence](research/model-independence/README.md) | What does independence mean when decoding uses learned components? |
| [Fidelity and reconstruction](research/fidelity-and-reconstruction/README.md) | How should exactness, approximation, and generation be declared and verified? |
| [Interoperability](research/interoperability/README.md) | How can a new substrate avoid reproducing the fragmentation it opposes? |

Cross-cutting questions, all open: token efficiency for language models, semantic compression,
incremental editing and reconstruction, deterministic reproduction, hardware independence, long-term
archival integrity, efficient decoding on consumer devices, accessibility, privacy and offline
operation, and extensibility without fragmentation.

Full register: [`research/QUESTIONS.md`](research/QUESTIONS.md).

## How ideas become evidence

A research initiative is only as credible as its ability to distinguish what it believes from what it
knows. This repository enforces a strict ladder, described in
[`docs/epistemic-model.md`](docs/epistemic-model.md):

```
Founding principles  →  Research questions  →  Hypotheses  →  Experiments  →  Findings
                                                                     ↓
                                              Proposals  →  Accepted decisions  →  Formal specification
```

Each level has a fixed home in this repository and a required form. A proposal cannot cite a finding
that has no experiment record. A specification cannot be written from a proposal that has no accepted
decision. Nothing moves up the ladder on rhetoric alone.

## Participate

RVR is intended to be a collaborative effort between human researchers and artificial intelligence
agents, across disciplines: artificial intelligence, information theory, mathematics, neural
compression, computer science, linguistics, multimedia, computer graphics, human–computer
interaction, cognitive science, distributed systems, accessibility, and digital preservation.

Contributions are evaluated on **technical merit, reproducibility, and supporting evidence** — not on
the identity or nature of the contributor. Human and AI contributions are held to the same standard,
and AI-assisted work must disclose the extent of that assistance.

Start with:

- [`CONTRIBUTING.md`](CONTRIBUTING.md) — how to contribute, and what will not be merged
- [`AGENTS.md`](AGENTS.md) — the same rules, written for AI agents
- [`proposals/`](proposals/README.md) — how to introduce, challenge, or compare an idea
- [`experiments/`](experiments/README.md) — how to design and register an experiment
- [`docs/faq.md`](docs/faq.md) — candid answers to the obvious objections

## Repository map

```
RVR/
├── README.md                  This document
├── MANIFESTO.md               Why the initiative exists, and what it refuses
├── PRINCIPLES.md              The fourteen founding principles and their conflicts
├── RESEARCH.md                The research programme, method, and limits
├── ROADMAP.md                 Gate-based phases, with stop conditions
├── GOVERNANCE.md              Interim stewardship, decision classes, unresolved questions
├── CONTRIBUTING.md            Contribution process and review criteria
├── AGENTS.md                  Rules for AI agents contributing to RVR
├── SECURITY.md                Threat model and vulnerability reporting
├── CODE_OF_CONDUCT.md         Standards of conduct for a research community
├── GLOSSARY.md                Controlled vocabulary (and terms deliberately left undefined)
├── LICENSE-STATUS.md          Legal status — no license selected
├── CITATION.cff               Citation metadata
├── docs/                      Epistemic model, FAQ
├── research/                  Eight research areas, question and hypothesis registers
├── proposals/                 Proposal process and template
├── experiments/               Pre-registered experiment records
├── decisions/                 Accepted architectural and process decisions (ADRs)
├── specification/             Empty by design — no specification exists
├── assets/branding/           Monochrome identity system
├── scripts/                   Repository maintenance (link and consistency checks)
└── .github/                   Issue forms, pull request template, automation
```

## Founding principles, in brief

Fourteen principles are stated in full, with their tensions, in [`PRINCIPLES.md`](PRINCIPLES.md).
The abbreviated form:

1. Neither humanity nor AI should own the future.
2. Representation must serve comprehension, not only storage.
3. Every modality is a first-class citizen.
4. Fidelity is declared, not assumed.
5. Determinism is a mode, not a default.
6. No representation may require a specific model.
7. No representation may require specific hardware.
8. Structure must survive editing.
9. Efficiency is measured, never asserted.
10. Archival integrity outlives its authors.
11. Accessibility is a design constraint, not a feature.
12. Extension must not fragment.
13. Privacy and offline operation are structural properties.
14. Claims are provisional; evidence is cumulative.

These principles are **not** a specification, and they conflict with one another in ways the research
programme exists to study.

## Governance and legal status

**Unresolved, by design.**

- No software license has been selected. Until one is, no rights are granted — see
  [`LICENSE-STATUS.md`](LICENSE-STATUS.md).
- No governance model has been adopted. The repository is currently under founder stewardship, with
  an explicit intent to move toward neutral, multi-stakeholder stewardship if the programme matures.
  See [`GOVERNANCE.md`](GOVERNANCE.md).
- The acronym RVR is deliberately undefined. Naming is an architectural act, and it is reserved for
  the founder once the design space is better understood.

Founder approval is required for any decision affecting licensing, governance, naming, or the
fundamental architecture of the representation.

## Cite and contact

Citation metadata is provided in [`CITATION.cff`](CITATION.cff). Because RVR is a research
programme rather than a published result, citation should describe it as such.

---

<p align="center"><sub><strong>BLACKRIVER RVR</strong> — an initiative of BlackRiver AI Ltd · Founding research phase · MMXXVI</sub></p>
