# Decisions

This directory records **accepted architectural and process decisions**, in the form of Architecture
Decision Records (ADRs). A decision is not a proposal and not a finding: it is a commitment, made at a
point in time, with the evidence then available.

## Why this exists

Without a decision log, a research programme drifts: assumptions become architecture without anyone
noticing, and reversals become invisible. The log makes each commitment explicit, testable, and
reversible on purpose rather than by accident.

## Format

Each record is `NNNN-short-slug.md` and contains:

- **Status** — `proposed`, `accepted`, `superseded`, `rejected`, `deprecated`
- **Date** and **decision class** (see [`../GOVERNANCE.md`](../GOVERNANCE.md))
- **Context** — the situation that forced a decision
- **Decision** — what was decided, in one sentence
- **Consequences** — what becomes easier, harder, or impossible
- **Evidence** — links to questions, experiments, proposals. A decision may cite a proposal only if an
  experiment or formal argument supports it
- **Reversibility** — what it would cost to undo

## Rules

- Decisions are never deleted. Superseded decisions remain, with a pointer to their successor.
- A decision that resolves a question must update the question register.
- A decision made without founder approval in a Class 3 matter is invalid and will be reverted.

## Current log

| ID | Title | Status | Class |
|---|---|---|---|
| [0001](0001-epistemic-artifact-model.md) | Separate principles, questions, hypotheses, experiments, proposals, decisions, and specifications | proposed | 1 |
| [0002](0002-no-specification-in-founding-phase.md) | No syntax, format, or codec during the founding research phase | accepted | 3 |
| [0003](0003-three-license-structure.md) | Adopt a three-license structure | pending founder approval | 3 |
| [0004](0004-post-ai-research-stance.md) | Neural components are not excluded; independence means reproducibility | accepted | 3 |
| [0005](0005-gate-claims-not-exploration.md) | Gate claims, not exploration | accepted | 2 |
