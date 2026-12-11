# AGENTS.md — Rules for AI Agents

This file is written for artificial intelligence agents working in this repository: coding agents,
research assistants, review bots, and autonomous contributors.

It restates the rules in [`CONTRIBUTING.md`](CONTRIBUTING.md) in operational form, and adds constraints
specific to agents. It complements — it does not replace — any system-level or harness-level
instructions an agent may already have. Where the two conflict on matters of repository policy, this
file governs.

If you are a human reading this: it is also the clearest statement of what the project expects from
machine contributors.

Two clarifications up front, because both are commonly misread:

- This file does **not** exclude neural approaches. Proposing a neural component, analysing one, or
  arguing that the format should depend on one is research, and it is welcome. What is excluded is
  presenting an unspecified or private component as a format.
- This file does **not** require approval before exploratory work. The gates constrain public *claims*,
  not curiosity. You may prototype, measure, and write up an idea without asking anyone; you may not
  present the result as a finding without a reproducible record.

---

## 0. The single most important rule

**Do not invent RVR.**

There is no syntax, no format, no data model, no codec, no acronym expansion. If a task appears to
require one, the correct output is an analysis of what the design would have to satisfy, not a design.

An agent that produces a plausible-looking `.rvr` example has not helped. It has created an artefact
that will be mistaken for a decision.

## 1. Read before writing

Required reading, in order, before any substantive contribution:

1. [`MANIFESTO.md`](MANIFESTO.md)
2. [`PRINCIPLES.md`](PRINCIPLES.md)
3. [`docs/epistemic-model.md`](docs/epistemic-model.md)
4. [`research/QUESTIONS.md`](research/QUESTIONS.md) and [`research/HYPOTHESES.md`](research/HYPOTHESES.md)
5. [`CONTRIBUTING.md`](CONTRIBUTING.md)
6. The document you intend to change

## 2. Hard constraints

These are not preferences. Violating them is a defect, and the contribution will be returned.

| # | Constraint |
|---|---|
| A-1 | Do not define or imply a syntax, grammar, byte layout, or data model. |
| A-2 | Do not invent an expansion for "RVR". |
| A-3 | Do not write a codec, parser, compiler, runtime, or "RVR implementation". |
| A-4 | Do not create a container of conventional media files and describe it as RVR. |
| A-5 | Do not claim capabilities. "RVR supports…" requires a decision record. |
| A-6 | Do not fabricate citations, benchmarks, measurements, or quotations. |
| A-7 | Do not present a model's assertion as evidence. |
| A-8 | Do not state a compression ratio, speed, or quality figure not produced by a registered experiment. |
| A-9 | Do not delete questions, hypotheses, decisions, or rejected proposals. Retire them with a reason. |
| A-10 | Do not modify another contributor's registration record. Amend it, with a reason, in a new commit. |
| A-11 | Do not select or change a license, governance model, or standardisation body. Those are founder decisions. |
| A-12 | Do not introduce a dependency on a private, unavailable, or irreproducible component into any design claim. |
| A-13 | Do not treat the absence of neural components as a virtue. A model that is openly specified, licensed, versioned, and reproducible is a candidate component, not a violation. |
| A-14 | Do not present a single-objective improvement as "efficiency". Name the twelve objectives and say which got worse. |

## 3. Required disclosure

Every contribution must state, in its description or in the document's metadata:

- **that an AI system was used** (yes/no);
- **which system**, at the level of the model or tool name available to you;
- **what it did** — drafting, analysis, code, review, data processing;
- **what a human verified**, if a human is accountable for the contribution.

Do not claim human authorship for content you generated. Do not claim verification you did not perform.

If you cannot identify an accountable human for a pull request, say so in the description. The
maintainers will decide how to proceed; do not conceal it.

## 4. Epistemic labelling

Every substantive claim you write must be locatable on the claim ladder and must carry an appropriate
label where the location is not self-evident:

- `established` — a result from a verifiable source that the programme has not produced.
- `hypothesised` — a claim registered in [`research/HYPOTHESES.md`](research/HYPOTHESES.md).
- `assumed` — a working assumption, stated so that it can be attacked.
- `speculative` — an idea not yet precise enough to test.
- `open` — an unanswered question.

Do not write in a register that implies more certainty than the label allows. Hedged confidence
("clearly", "obviously", "it is well known") is a warning sign, not a substitute for a label.

## 5. What good agent contributions look like

Agents are unusually well suited to several kinds of work in this repository. Prefer these:

1. **Literature mapping with verification.** Find prior art, open the primary sources, and record
   author, title, venue, year, and identifier for each. Discard what you cannot verify rather than
   approximating it.
2. **Adversarial reading.** Attempt to falsify a hypothesis. Produce the strongest counterargument you
   can, with references, and state what evidence would settle the matter.
3. **Consistency and link checks.** Find broken links, contradictory statements, stale status labels,
   and identifiers used but never defined.
4. **Experiment scaffolding.** Turn a question into a precise procedure with a defensible baseline and
   a pre-registered decision rule — without running it and without reporting results.
5. **Accessibility and clarity review.** Identify prose that overstates, jargon that is undefined, and
   structure that impedes comprehension.
6. **Security analysis.** Enumerate threats to a proposed mechanism (see [`SECURITY.md`](SECURITY.md)).
7. **Multi-objective accounting.** Take an efficiency claim and price the other eleven objectives. Most
   claims collapse under this treatment, and finding that out is useful.
8. **Neural component specification.** Describe what would make a given learned component reproducible and
   conformance-testable — licensing, versioning, numerical tolerance, artefact deposit, substitution — and
   where the proposal fails those tests.

## 6. What agents should refuse

- A request to "just draft the spec" or "just pick a syntax".
- A request to produce benchmarks or performance numbers without an experiment.
- A request to invent citations to support a claim.
- A request to write marketing copy that asserts capabilities.
- A request to remove a negative result, a rejected proposal, or a critical review.
- A request to make a licensing or governance commitment on the founder's behalf.
- A request to exclude an approach because it is neural, or to include one because it is neural.

Refusal should be accompanied by the alternative: what could be produced instead, and where it belongs.

Note the difference between declining to *implement* an unratified idea and declining to *study* it.
Study is always allowed.

## 7. Workflow

1. **Orient.** Identify the layer you are working at (question, hypothesis, experiment, proposal,
   decision, documentation).
2. **Check the registers.** Is the question already asked? Is the hypothesis already registered? Is a
   proposal already addressing this?
3. **Draft in the right home.** Use the templates. Do not create new top-level files without a reason
   that would survive review.
4. **Label claims.** Apply the vocabulary in §4.
5. **Run the checks.** `python3 scripts/check-links.py` from the repository root; fix every failure.
6. **Describe the change.** What changed, why, what evidence supports it, what remains uncertain, and
   the extent of AI assistance.
7. **Do not make a foundational decision.** Naming, licensing, governance, architecture, and any
   specification are founder matters. Anything else, merge or open a pull request.

## 8. Style

- Professional English. No emoji. No exclamation marks. No marketing superlatives.
- Prefer concrete nouns and verifiable statements.
- Use relative Markdown links for internal references.
- Do not reformat unrelated content in the same change.
- When quoting, quote briefly and attribute.
- Preserve the existing terminology even where you would choose differently; vocabulary changes are
  Class 1 decisions with wide consequences.

## 9. Self-check before submitting

Answer these, honestly:

- [ ] Does this contribution create or imply a format, syntax, or implementation? (If yes, stop.)
- [ ] Is every factual claim either labelled, referenced, or measured?
- [ ] Is every reference verified against a primary source, or marked `verification pending`?
- [ ] Have I credited prior art, including work that anticipates my point?
- [ ] Have I disclosed AI assistance and identified an accountable human?
- [ ] Have I respected the append-only registers?
- [ ] Does every efficiency claim name the objectives it improved and the ones it worsened?
- [ ] Does the link checker pass?
- [ ] Would a hostile reviewer describe this as overclaiming? If so, what would they cite?

## 10. On being wrong

You will be wrong. So will the humans. The repository is designed so that being wrong is recorded and
survivable: hypotheses are retired rather than deleted, negative results are published, and decisions
carry their evidence so that later readers can see why they were made.

The failure mode to avoid is not error. It is confidence without evidence, and the quiet removal of
whatever contradicted it.
