# ADR-0001 — Separate the epistemic layers of the repository

- **Status:** accepted (founder review, 11 December 2026)
- **Date:** 2026-12-11
- **Decision class:** 1 — reversible process decision
- **Supersedes:** —

## Context

A research initiative that discusses an ambitious representation tends to blur several distinct kinds
of statement: what it believes, what it wants to know, what it conjectures, what it measured, what it
proposes, what it has committed to, and what it has specified. Blurring these is how projects begin to
believe their own marketing.

The repository needs a structure in which each kind of statement has exactly one home, and in which
movement between layers is visible.

## Decision

Adopt an **eight-layer epistemic model**, with fixed homes:

| Layer | Home | Required form |
|---|---|---|
| Founding principles | [`../PRINCIPLES.md`](../PRINCIPLES.md) | Statement, what it rules out, known tensions |
| Research questions | [`../research/QUESTIONS.md`](../research/QUESTIONS.md) | Answerable question, evidence needed, status |
| Hypotheses | [`../research/HYPOTHESES.md`](../research/HYPOTHESES.md) | Falsifiable claim, prediction, disconfirming observation |
| Experiments | [`../experiments/`](../experiments/README.md) | Pre-registered procedure, baselines, metrics, decision rule |
| Findings | Experiment records; summarised in area notes | Results within a stated scope, replication status |
| Proposals | [`../proposals/`](../proposals/README.md) | Problem, claim, approach, evidence plan, alternatives |
| Accepted decisions | this directory | Context, decision, consequences, evidence, reversibility |
| Formal specification | [`../specification/`](../specification/README.md) | Normative text, conformance levels — **none exists** |

Two rules follow:

1. No layer may cite a conclusion from a layer that is unsupported by the layer beneath it.
2. A statement's layer must be identifiable from its location, without reading the surrounding prose.

## Consequences

**Easier.** Reviewers can check whether a claim is supported. Contributors know where to put things.
Overstatement becomes visible as a category error rather than a matter of taste.

**Harder.** Ordinary writing requires more bookkeeping. Exploratory notes do not fit comfortably and
must either be labelled as such or kept out of the repository.

**Impossible.** Casual claims of capability ("RVR supports X") cannot be made without a corresponding
decision and, where relevant, evidence.

## Evidence

The taxonomy is modelled on conventions common in standards development and in empirical research
practice; see [`../docs/epistemic-model.md`](../docs/epistemic-model.md) for the full description. Its
value is not theoretical but operational: whether it actually prevents overstatement will be observable
in the repository's history.

## Approval

Reviewed and approved by **Romain Chanas**, founder of BlackRiver AI and creator of the RVR research
initiative, on **11 December 2026**, with the research framework as a whole.

## Reversibility

High. The model is a documentation convention. Merging or splitting layers is a Class 1 change and
requires no architectural commitment.
