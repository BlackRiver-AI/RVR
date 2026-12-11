# Contributing to RVR

RVR is a research programme in its founding phase, which means the most valuable contributions are not
code — they are precise objections, sharper questions, prior art we have missed, and experiments that
could prove us wrong.

You do not need permission to start. Open a discussion, an issue, or a pull request.

By participating you agree to the [Code of Conduct](CODE_OF_CONDUCT.md).

---

## Ground rules

1. **Do not invent the format.** No syntax, grammar, byte layout, data model, codec, or acronym
   expansion. See [`specification/README.md`](specification/README.md). Proposals describe *structure*.
2. **Label your claims.** `established`, `hypothesised`, `assumed`, `speculative`, or `open`. See
   [`docs/epistemic-model.md`](docs/epistemic-model.md).
3. **Cite what you can open.** A reference you have not checked is marked `verification pending`;
   a reference you cannot verify is removed, not approximated.
4. **Keep the negative results.** Registers are append-only. Retire with a reason; never delete.
5. **Disclose AI assistance.** Every contribution states whether an AI system was used, which one, and
   what it did. A human must be accountable for the result.

## Ways to contribute

| Contribution | Where |
|---|---|
| A new or sharpened research question | [`research/QUESTIONS.md`](research/QUESTIONS.md) |
| A challenge to a principle, with a counterexample | [`proposals/`](proposals/README.md) |
| A design proposal, at the level of structure | [`proposals/`](proposals/README.md) |
| A pre-registered experiment | [`experiments/`](experiments/README.md) |
| A completed experiment with artefacts | [`experiments/`](experiments/README.md) |
| A verified reference, or a correction to one | [`research/references/`](research/references/README.md) |
| Prior art, tensions, open problems | the relevant [`research/`](research/README.md) area |
| A correction to any document | that document |
| Accessibility, security, or archival analysis | [`SECURITY.md`](SECURITY.md) or a proposal |

Not accepted: a format draft; a codec or "RVR implementation"; a renamed archive of conventional files;
benchmarks without a protocol; fabricated citations; undisclosed AI-generated findings; marketing
language; capability claims that no decision supports.

## Exploratory work needs no approval

You may explore, prototype, and write up an idea without asking anyone. What you may not do is present it
as a finding without a record that lets others reproduce it.

That distinction — **freedom to explore, obligation to record** — is the whole of the process. It is
deliberately lighter than a standards body's, because the project has not earned the right to be that
heavy yet.

## Questions and hypotheses

Add a row to the register and a detail entry with the required fields. A question must be answerable in
principle; a hypothesis must state what would disconfirm it. If the answer is "nobody can know yet", say
so and label the question `blocked`.

## Proposals

Copy [`proposals/TEMPLATE.md`](proposals/TEMPLATE.md). Proposals describe **structure**, not syntax. A
proposal that includes a file example will be returned with a request to describe what the example
*expresses* instead.

Competing proposals are welcome and are the point. Three comparable proposals are more useful than one.

## Experiments

Register the procedure before you run it, then add the results in a later commit. Registration is a
public record, not a permission: you are not asking anyone to approve your work, you are making it
reproducible. See [`experiments/README.md`](experiments/README.md).

Include the baseline, the metric, the decision rule, and where the artefacts will live. Negative results
are published with the same care as positive ones.

## Code

Code is welcome as experiment tooling or as part of a claim's evidence. It must:

- have a short README stating what it does and how to run it;
- pin dependencies and state versions;
- avoid private services, credentials, or paid APIs;
- not be described as an RVR implementation, because none can exist yet.

## AI-assisted contributions

AI may be used to draft, analyse, review, and revise. That is expected; the project is explicitly
designed for human–AI collaboration.

Required:

1. **Disclose** which parts were produced or substantially shaped by an AI system, and which system.
2. **Take responsibility.** A human is accountable for the content, including its errors. A submission
   with no accountable human may be closed.
3. **Verify.** Machine-generated references, measurements, and quotations must be checked against primary
   sources. This is the most common failure mode of AI-assisted work and is treated as a serious defect.
4. **Do not present generation as evidence.** A model asserting something is not an experiment.

Agents contributing directly should read [`AGENTS.md`](AGENTS.md).

## Review criteria

1. Does it address a real problem, stated without appeals to novelty?
2. Is the claim falsifiable, and is the evidence proportionate?
3. Is prior art credited and verified?
4. Are costs — bytes, tokens, compute, energy, human effort, migration — accounted for?
5. Does it respect the principles, and where it conflicts, is the conflict declared?
6. Is it reversible at reasonable cost?

A contribution may be rejected as premature. That is a verdict about timing, recorded as such.

## Style

- Professional English, international spelling, plain language.
- Short declarative sentences. Avoid adjectives doing the work of evidence.
- Mark epistemic status; do not write with more certainty than the evidence allows.
- Cite in place, not by reputation. Use relative links for internal references.
- One idea per paragraph. No rhetorical questions unless the question is the point.

## Commits and sign-off

- One logical change per pull request.
- Imperative subject line (≤ 72 characters), body when the change needs justification. Prefix with the
  area where useful: `research:`, `docs:`, `proposal:`, `experiment:`.
- Reference question or hypothesis IDs in the body.
- `git commit -s` adds the Developer Certificate of Origin sign-off required by
  [`LICENSING.md`](LICENSING.md). You keep your copyright; the sign-off attests you have the right to
  submit, and the contribution is licensed under the license governing the file.

## Challenging the premise

If you believe universal representation is impossible, or that the programme is misguided, we want that
argument. The strongest form states:

- the impossibility claim, or the specific flaw in the premise;
- the evidence or proof supporting it;
- what would change your mind;
- what the programme should do instead.

A challenge that identifies a hard limit is a contribution of the first rank, and will be recorded
whatever happens to the programme.

## Response expectations

This is a research initiative without a support organisation. Maintainers review in batches and cannot
promise response times. Every substantive contribution gets a recorded verdict, including rejections, so
that the reasoning remains available.

## Recognition

Contributors are credited in the relevant records and in release notes for substantive work. Authorship
follows contribution, not seniority, and includes AI systems only where their contribution is disclosed
and a human accepts accountability for the result.
