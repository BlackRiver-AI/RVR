# Contributing to RVR

Thank you for considering a contribution. RVR is a research programme in its founding phase, which
means the most valuable contributions are not code — they are precise objections, sharper questions,
prior art we have missed, and experiments that could prove us wrong.

By participating, you agree to the [Code of Conduct](CODE_OF_CONDUCT.md).

---

## Before you start

Read, in this order:

1. [`MANIFESTO.md`](MANIFESTO.md) — why the initiative exists.
2. [`PRINCIPLES.md`](PRINCIPLES.md) — what it commits to, and where those commitments conflict.
3. [`docs/epistemic-model.md`](docs/epistemic-model.md) — the vocabulary of claims.
4. [`research/QUESTIONS.md`](research/QUESTIONS.md) — what is actually being asked.

If you disagree with the premise, that is a legitimate contribution. See
[Challenging the premise](#challenging-the-premise).

## What we accept

| Contribution | Where |
|---|---|
| A new or sharpened research question | [`research/QUESTIONS.md`](research/QUESTIONS.md) |
| A challenge to a principle, with a counterexample | [`proposals/`](proposals/README.md) |
| A design proposal, at the level of structure | [`proposals/`](proposals/README.md) |
| A pre-registered experiment | [`experiments/`](experiments/README.md) |
| A completed experiment with artefacts | [`experiments/`](experiments/README.md) |
| A verified reference, or a correction to one | [`research/references/`](research/references/README.md) |
| Area notes: prior art, tensions, open problems | [`research/`](research/README.md) |
| A correction to any document | The relevant file |
| Accessibility, security, or archival analysis | [`SECURITY.md`](SECURITY.md) or a proposal |

## What we do not accept

- **A syntax, grammar, byte layout, or file format.** See [`specification/README.md`](specification/README.md).
- **A codec, parser, compiler, runtime, or "reference implementation" for RVR.** There is nothing to
  implement yet.
- **A renamed container** of conventional media files presented as a new representation.
- **Benchmarks without a protocol**, compression ratios without a baseline, or performance claims
  without a measurement.
- **Fabricated or unverified citations.** A reference must be checkable.
- **Undisclosed AI-generated findings.** Assistance must be declared; see below.
- **Marketing language.** "Revolutionary", "game-changing", "the future of everything" and similar
  phrases will be removed.
- **Claims of capability.** "RVR supports X" is only permitted once an accepted decision exists.

## How to contribute

### Small changes

Typo fixes, broken links, and clarifications: open a pull request directly.

### Substantive changes

Open an issue first, using the appropriate form, so the change can be discussed before it is written.
Substantive contributions include new questions, new hypotheses, proposals, and experiments.

### Questions and hypotheses

Add a row to the register and a detail entry with the required fields. A question must be answerable in
principle; a hypothesis must state what would disconfirm it. Registers are append-only: entries are
retired, never deleted.

### Proposals

Copy [`proposals/TEMPLATE.md`](proposals/TEMPLATE.md). Proposals describe **structure**, not syntax.
A proposal that includes a file example will be returned with a request to describe what the example
*expresses* instead.

Three proposals addressing the same question are more useful than one, provided they are comparable.

### Experiments

Follow the pre-registration process in [`experiments/README.md`](experiments/README.md). The
registration is merged before results exist. Include the exact procedure, the baselines, the metrics,
the decision rule, and the artefacts.

### Code

Code is welcome as part of an experiment, as tooling, or in `scripts/`. It must:

- include a short README stating what it does and how to run it;
- pin dependencies and state versions;
- avoid requiring private services, credentials, or paid APIs;
- not be presented as an RVR implementation, because no such thing can exist yet.

## AI-assisted contributions

Artificial intelligence may be used to draft, analyse, review, and revise contributions. That is
expected, and the programme is explicitly designed for human–AI collaboration.

What is required:

1. **Disclose the assistance.** State which parts were produced or substantially shaped by an AI
   system, and which system was used.
2. **Take responsibility.** A human contributor is accountable for the content, including its errors.
   A submission with no accountable human may be closed.
3. **Verify.** Machine-generated references, measurements, and quotations must be checked against
   primary sources. This is the single most common failure mode of AI-assisted work, and it will be
   treated as a serious defect.
4. **Do not present generation as evidence.** A model asserting something is not an experiment.

Agents contributing directly should read [`AGENTS.md`](AGENTS.md), which restates these rules in
operational form.

## Review criteria

Reviewers apply the following, in order:

1. Does it address a real problem, stated without appeals to novelty?
2. Is the claim falsifiable, and is the evidence proportionate?
3. Is prior art credited and verified?
4. Are costs — tooling, conformance, migration — accounted for?
5. Does it respect the principles, and where it conflicts, is the conflict declared?
6. Is it reversible at reasonable cost?

A contribution may be rejected as premature. That is a verdict about timing, not about quality, and it
is recorded as such.

## Style

- Professional English, international spelling, plain language.
- Prefer short declarative sentences. Avoid adjectives doing the work of evidence.
- Mark epistemic status using the vocabulary in [`docs/epistemic-model.md`](docs/epistemic-model.md).
- Cite in place, not by reputation. Use relative links for internal references.
- One idea per paragraph. No rhetorical questions except where a question is the point.
- Line length is not enforced; semantic line breaks are preferred for reviewable diffs.

## Commits and pull requests

- One logical change per pull request.
- Commit messages: imperative mood, a short subject line (≤ 72 characters), and a body when the change
  needs justification. Prefix with the area when useful: `research:`, `docs:`, `proposal:`,
  `experiment:`.
- Reference the related question or hypothesis IDs in the body.
- Do not include generated artefacts unless they are the subject of the change.

### Sign-off

Contributions are accepted under a Developer Certificate of Origin (DCO) style sign-off:

```
Signed-off-by: Full Name <email@example.com>
```

`git commit -s` adds it. The sign-off attests that you have the right to submit the contribution.

**Note.** The repository currently has **no license** ([`LICENSE-STATUS.md`](LICENSE-STATUS.md)).
Until one is chosen, contributions cannot be distributed under clear terms, and the founder has been
asked to resolve this before public launch. Do not assume a license that is not stated.

## Challenging the premise

If you believe universal representation is impossible, or that the programme is misguided, we want
that argument. The strongest form is a proposal that states:

- the impossibility claim, or the specific flaw in the premise;
- the evidence or proof supporting it;
- what would change your mind;
- what the programme should do instead.

A challenge that identifies a hard limit is a contribution of the first rank, and will be recorded in
the repository regardless of whether the programme survives it.

## Response expectations

This is a research initiative without a support organisation. Maintainers review in batches and cannot
promise response times. Every contribution receives a recorded verdict — including rejections — so that
the reasoning remains available to others.

## Recognition

Contributors are credited in the relevant records and, for substantive work, in the repository's
release notes. Authorship on reports follows contribution, not seniority, and includes AI systems only
where their contribution is disclosed and the human authors accept accountability for the result.
