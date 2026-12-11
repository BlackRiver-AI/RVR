# Proposals

A **proposal** is a design argument: it states a problem, offers an approach, declares what it claims,
and defines how it could be shown wrong. It is not a specification, and it does not become one by
being merged.

Proposals exist so that competing ideas can be introduced, compared, challenged, and — where
possible — tested, **before** any of them is treated as the architecture.

## What belongs here

- A representational idea, stated precisely enough to be criticised.
- A challenge to an existing principle, question, or proposal.
- A comparison between approaches, with a recommendation.
- A design constraint that the programme has overlooked.

## What does not belong here

- A file format draft, a grammar, or a syntax. See [`../specification/README.md`](../specification/README.md).
- A codebase. Implementations may accompany an experiment, not a proposal.
- A restatement of the vision. That belongs in [`../MANIFESTO.md`](../MANIFESTO.md).
- An unverifiable claim of superiority, or a benchmark without a protocol.

## Lifecycle

```
draft → under review → comparative → experimental → recommended → accepted
                                                            ↘ rejected
                                                            ↘ withdrawn
```

| State | Meaning | Who moves it |
|---|---|---|
| `draft` | Submitted, not yet triaged | Author |
| `under review` | Being read by at least one maintainer and one independent reviewer | Maintainers |
| `comparative` | Being compared with at least one alternative approach | Author + reviewers |
| `experimental` | Has a registered experiment or a documented measurement plan | Author |
| `recommended` | Survived adversarial review; recommended to the founder | Maintainers |
| `accepted` | Approved as a direction for further work — **not** as a specification | Founder |

Rejection and withdrawal are recorded, with reasons, and the file is kept. A rejected proposal that
identified a real problem is still useful evidence, and deleting it destroys that.

## Numbering

`RP-0001`, `RP-0002`, … assigned in order of merge. Numbers are never reused. The template lives at
[`TEMPLATE.md`](TEMPLATE.md); copy it to `RP-NNNN-short-slug.md`.

## What a proposal must contain

1. **Problem** — what fails today, stated without appeals to fashion.
2. **Claim** — what the proposal asserts, in falsifiable terms, with the epistemic status of each
   assertion.
3. **Approach** — the design at the level of *structure*, not syntax.
4. **Prior art** — what exists, with verified references, and what is genuinely different.
5. **Evidence plan** — what would count for and against, and which experiment would test it.
6. **Costs and risks** — including the cost of being wrong.
7. **Alternatives** — at least one, treated seriously.
8. **Open questions** — by ID where they exist.

## Review criteria

Reviewers assess, in this order:

1. **Does it address a real problem?** If the problem is invented, the elegance of the solution is
   irrelevant.
2. **Is the claim testable?** A proposal that cannot fail is not a proposal.
3. **Is the prior art fair?** Uncredited ancestors are a defect, not an oversight.
4. **Is the cost accounted?** Include tooling, conformance, and migration.
5. **Does it respect the principles?** Conflicts must be declared, not hidden.
6. **Is it reversible?** Prefer proposals that can be withdrawn cheaply.

A proposal may be rejected for being premature. "We cannot evaluate this yet" is a legitimate verdict
and will be recorded as such.

## Comparison and competition

The programme expects multiple proposals to address the same question. Proposals that compete should:

- be linked to one another;
- share an evaluation plan where possible;
- state explicitly where they disagree and what measurement would separate them.

The objective is not to converge quickly. It is to converge on the basis of evidence, and to know what
was lost in the process.

## Relationship to decisions

An accepted proposal is a direction, not an implemented feature. Architectural decisions are recorded
separately in [`../decisions/`](../decisions/README.md), with the evidence available at the time. A
decision may cite proposals, experiments, or both — never a proposal alone.
