<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/branding/rvr-banner-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="assets/branding/rvr-banner-light.svg">
  <img src="assets/branding/rvr-banner-dark.svg" alt="BlackRiver RVR — The lingua franca of the AI era" width="100%">
</picture>

<br>

> **Status — founding research phase.** RVR is a research initiative, not a product. There is **no RVR
> format, no `.rvr` syntax, no codec, no parser, no runtime, and no specification**. Nothing here has
> been implemented or benchmarked. Every technical claim is labelled as a hypothesis, an assumption, or
> an open question.

RVR is an open research initiative asking one question: **can a single representation of digital
information serve people and machines at the same time?**

Not a document format. Not a markup language. Not a container of familiar files under a new extension.
A shared language for text, images, sound, film, diagrams, data, and the relations between them — built
on the assumption that artificial intelligence is part of computing, not an accessory to it.

<p align="center"><strong>One format. Every modality. Any intelligence.</strong></p>

## For everyone

RVR is not only for programmers, AI researchers, or specialists. If it works, it should be usable by an
ordinary person, on an ordinary device, offline, without an account — and it should be legible enough to
inspect, correct, and trust.

That ambition is a constraint on the research, not a promise about the outcome.

## The founding question

> **What would digital information look like if humans and artificial intelligence had designed
> computing together from the beginning?**

The formats that carry most of the world's information were designed before intelligence was part of the
pipeline. They are remarkable achievements, and nothing here claims they have failed. But they encode a
division of labour — humans make meaning, machines store and move bytes, a human interprets again at the
other end — that is no longer the only one available.

When a machine meets that landscape, it spends enormous effort reconstructing context the file never
recorded: what a document means, which parts of an image matter, how a soundtrack relates to a scene.
That effort is not inevitable. It is the residue of a design decision made in another century.

## What we are investigating

Traditional formats optimise one thing: how few bytes carry a given signal at a given fidelity. RVR asks
whether a representation can improve on **twelve objectives at once**:

<p align="center">
<sub>
<strong>storage size</strong> · semantic preservation · AI comprehension cost · AI generation cost<br>
token efficiency · computational requirements · energy consumption · human readability<br>
editing and transformation cost · reconstruction fidelity · cross-modal interoperability<br>
consumer accessibility
</sub>
</p>

The ambition is not only to compress information, but to investigate whether the **amount of work
required to understand, manipulate, transmit, and reconstruct it** can be compressed too.

We call this *work compression*. It is a hypothesis, not a result. The objectives genuinely conflict, and
the programme exists to find out which conflicts are structural and which are artefacts of the formats we
inherited.

## What RVR is not

- **Not a specification.** None exists, and none will be written before the evidence justifies it.
  See [`specification/`](specification/README.md).
- **Not a codec or an implementation.** No parser, no runtime, no `.rvr` file with a defined meaning.
- **Not a wrapper.** An archive of JPEGs and PDFs is not a universal representation; it is the same
  fragmentation one level deeper.
- **Not a claim that existing formats are obsolete.** They are studied, compared, and used as evidence.
- **Not a vehicle for one company's model.** A representation defined by a private checkpoint is a
  service, not a language.

## Start here

| If you are… | Read |
|---|---|
| New to the project | [`docs/welcome.md`](docs/welcome.md) — two minutes on what this is and how to join |
| Curious about the idea | [`MANIFESTO.md`](MANIFESTO.md) — why the initiative exists, and what it refuses |
| A researcher | [`RESEARCH.md`](RESEARCH.md) and the [question register](research/QUESTIONS.md) |
| Looking for something to test | [`research/HYPOTHESES.md`](research/HYPOTHESES.md) — eleven untested claims |
| A contributor | [`CONTRIBUTING.md`](CONTRIBUTING.md) and the [proposal process](proposals/README.md) |
| An AI agent | [`AGENTS.md`](AGENTS.md) — the same rules, in operational form |
| Skeptical | [`docs/faq.md`](docs/faq.md) — including the objections we cannot answer yet |

## The research programme

Eight intersecting areas. None is resolved; each may reshape the others.

| Area | Question it holds |
|---|---|
| [Information theory](research/information-theory/README.md) | What are the limits of representing many modalities against twelve objectives at once? |
| [Semantic representation](research/semantic-representation/README.md) | Can meaning be represented without borrowing a contested ontology or a particular model? |
| [Neural compression](research/neural-compression/README.md) | How may learned components be used without becoming private dependencies? |
| [Multimodal unification](research/multimodal-unification/README.md) | Is there a shared substrate, or only a shared container — and at what depth? |
| [Human readability](research/human-readability/README.md) | Can inspection and editability survive contact with machine efficiency? |
| [Model independence](research/model-independence/README.md) | What does independence mean when decoding uses neural components? |
| [Fidelity and reconstruction](research/fidelity-and-reconstruction/README.md) | How should exactness, approximation, and generation be declared and verified? |
| [Interoperability](research/interoperability/README.md) | How can a new substrate avoid reproducing the fragmentation it opposes? |

## How we work

1. **Claims are labelled.** Principles, questions, hypotheses, experiments, findings, proposals,
   decisions, and specifications each have a home and a standard — see
   [`docs/epistemic-model.md`](docs/epistemic-model.md). Nothing moves up that ladder on rhetoric.
2. **Experiments are registered, not approved.** Anyone may run exploratory research without asking
   permission; publishing a finding requires a public record so that others can reproduce it.
3. **Negative results are kept.** A hypothesis that fails is recorded with the evidence that refuted it.
4. **Competing approaches are welcome.** No architecture has been chosen. Proposals that disagree with
   ours are the point, not a problem.
5. **Provenance is disclosed.** The founding materials were prepared with substantial AI assistance under
   the founder's direction and review. Contributions state the assistance they received, per
   [`AGENTS.md`](AGENTS.md).

## Join

RVR is designed for **human–AI collaboration**. We invite:

- **developers**, to test the questions with code when the time comes;
- **independent researchers and universities**, to attack the hypotheses and bring the prior art we
  have missed;
- **AI laboratories**, to help define what a reproducible, openly specified neural component would
  require;
- **AI agents**, to contribute analysis, adversarial review, and literature work under
  [`AGENTS.md`](AGENTS.md);
- **anyone** who thinks the idea is wrong, to say where.

Contributions are judged on technical merit, reproducibility, and evidence — not on who or what produced
them. Human and AI contributions are held to the same standard, and AI assistance is disclosed.

Start with a [discussion](https://github.com/BlackRiver-AI/RVR/discussions), an
[issue](https://github.com/BlackRiver-AI/RVR/issues), or a pull request. You do not need approval to think
out loud.

## Where this is going

The roadmap is organised by **evidence gates**, not by dates: map the design space, then run experiments
that could fail, then — only if the evidence holds — consider a specification. There are explicit stop
conditions, including the possibility that the programme concludes universal representation is not
achievable, and publishes that. See [`ROADMAP.md`](ROADMAP.md).

| Now | Next | Later |
|---|---|---|
| Question, method, and registers | Comparative studies and first experiments | A candidate family, and only then a specification |

## Licensing and governance

Approved by the founder on 11 December 2026.

- **Documents and research:** CC BY 4.0.
- **Software and reference implementations:** Apache License 2.0.
- **Original test vectors:** CC0 1.0, where explicitly designated.
- **Branding:** not licensed; see [`LICENSING.md`](LICENSING.md).

The repository is under founder stewardship while the research is being framed. Decisions about naming,
licensing, and any future architecture remain with the founder; see [`GOVERNANCE.md`](GOVERNANCE.md).

## Repository map

```
RVR/
├── README.md              This page
├── MANIFESTO.md           Why the initiative exists
├── PRINCIPLES.md          Fourteen founding principles, and where they collide
├── RESEARCH.md            The programme, the twelve objectives, known limits
├── ROADMAP.md             Evidence gates and stop conditions
├── GOVERNANCE.md          Stewardship and decision-making
├── CONTRIBUTING.md        How to contribute
├── AGENTS.md              Rules for AI agents
├── SECURITY.md            Threat model and vulnerability reporting
├── CODE_OF_CONDUCT.md     Conduct in a research community
├── GLOSSARY.md            Controlled vocabulary
├── LICENSING.md           License scope and status
├── CITATION.cff           Citation metadata
├── docs/                  Welcome, epistemic model, FAQ
├── research/              32 questions, 11 hypotheses, eight areas
├── proposals/             Proposal process and template
├── experiments/           Pre-registered experiment records
├── decisions/             Recorded decisions (ADRs)
├── specification/         Empty by design — no specification exists
├── assets/branding/       Monochrome identity system
├── scripts/               Repository checks and asset tooling
└── .github/               Issue forms, pull request template, automation
```

---

<p align="center">
<sub><strong>BLACKRIVER RVR</strong> · The lingua franca of the AI era · One format. Every modality. Any intelligence.</sub><br>
<sub><em>Neither humanity nor AI should own the future.</em></sub><br><br>
<sub>Founded by Romain Chanas · BlackRiver AI · 2026</sub>
</p>
