# ADR-0005 — Gate claims, not exploration

- **Status:** accepted — directed by the founder at the public launch review
- **Date:** 2026-12-11
- **Decision class:** 2 (institutional)
- **Supersedes:** the approval-oriented wording of the founding CONTRIBUTING, ROADMAP and GOVERNANCE documents

## Context

The founding process documents were written defensively. Read literally, they required discussion before
substantive work, review before findings, comment periods before institutional decisions, and maintainer
triage before proposals.

For a project with no experiments and no architecture, that is backwards. The scarce resource is evidence,
not permission. A process that makes it easier to write a template than to run a test selects for the
wrong contributors.

The founder directed that scientific integrity be preserved while procedural barriers to early
experimentation are removed: no external approval before exploratory research, free proposal of competing
approaches, preservation of negative results, and founder authority over fundamentals until a governance
model is agreed.

## Decision

1. **Exploration is unregulated.** Anyone may prototype, measure, and write up an idea without approval.
2. **Registration is a record, not a permission.** An experiment is registered so that results can be
   reproduced and metrics cannot be chosen after the fact — not so that someone can veto it.
3. **Proposals are opened directly.** Maintainers merge; they do not grant permission to think.
4. **Review is by argument**, and a finding without independent review is labelled `preliminary` rather
   than withheld.
5. **Founder authority is preserved for foundational matters only**: naming, licensing, governance,
   architecture commitments, and any specification.
6. **Negative results and rejected proposals are retained**, because the record of what failed is the
   project's most transferable asset.

## Consequences

**Easier.** A researcher can start today. An agent can contribute without a permission workflow. The
repository stays small enough to read.

**Harder.** Quality control depends on labelling and on reviewers' willingness to argue, rather than on
gates. The `preliminary` label carries more weight than it did.

**Impossible.** A claim can no longer be laundered into credibility by passing a committee. It has to
survive a reproduction.

## Evidence

Founder direction, 2026-12-11. The revised process is in [`../CONTRIBUTING.md`](../CONTRIBUTING.md),
[`../ROADMAP.md`](../ROADMAP.md), [`../GOVERNANCE.md`](../GOVERNANCE.md) and
[`../experiments/README.md`](../experiments/README.md).

## Reversibility

High. The gates can be reintroduced if evidence-free contributions become a problem. The reverse direction
— removing a gate that has already excluded contributors — is harder, which is why it was done before
launch.
