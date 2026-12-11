# RP-NNNN — Title

| Field | Value |
|---|---|
| **ID** | RP-NNNN |
| **Title** | |
| **Status** | draft |
| **Author(s)** | |
| **AI assistance** | none · assisted (describe) · substantial (describe) |
| **Date** | YYYY-MM-DD |
| **Related questions** | RQ-000 |
| **Related hypotheses** | H-00 |
| **Related proposals** | RP-0000 |
| **Supersedes / superseded by** | — |

---

## 1. Problem

What fails today? State the problem in terms of information that is lost, work that is duplicated, or
capability that is unavailable. Avoid appeals to novelty or inevitability.

> Example of an acceptable form: "Cross-modal references are stored as metadata with independent
> addressing, so they break when either side is edited. This is observable in X and Y."
>
> Example of an unacceptable form: "Existing formats were not designed for AI."

## 2. Claim

State the proposal's central assertion in a form that could be contradicted. For each assertion, give
its epistemic status using the vocabulary in
[`../docs/epistemic-model.md`](../docs/epistemic-model.md): `established`, `hypothesised`, `assumed`,
or `speculative`.

| # | Assertion | Status |
|---|---|---|
| C1 | | |
| C2 | | |

## 3. Approach

Describe the approach at the level of **structure**: what is represented, what relations exist, what
the decoder is expected to do, what is deliberately left unspecified.

Do **not** include a concrete syntax, byte layout, grammar, or file example. If a syntax seems
necessary to explain the idea, explain what the syntax would have to express instead.

Include a diagram only if it conveys structure that prose cannot.

## 4. Prior art

List the systems and results that are closest to this proposal. Cite verified sources
([`../research/references/README.md`](../research/references/README.md)). For each, state what it does
and what it does not do.

| Work | What it establishes | What it does not address | Verification |
|---|---|---|---|
| | | | `verified` / `pending` |

## 5. Evidence plan

**What would support the claim.**

**What would disconfirm it.** Be specific. "If the marginal cost of structure grows linearly with
corpus size across three modalities, the claim fails."

**Experiment(s).** Link registered records in [`../experiments/`](../experiments/README.md), or state
that registration is pending.

**Baselines that must be beaten.** Name them, and explain why each is strong.

## 6. Costs and risks

- **Implementation cost** — for producers, consumers, and tools.
- **Adoption cost** — what users and vendors must give up.
- **Risk of being wrong** — what happens to work built on this proposal if it fails.
- **Security and privacy implications** — see [`../SECURITY.md`](../SECURITY.md).
- **Conflict with principles** — name the principles it stresses and how.

## 7. Alternatives

At least one serious alternative, and why this proposal is preferred. If the alternative is not
serious, say so and explain why.

## 8. Open questions

- New questions proposed for the register, if any.
- Known unresolved issues within this proposal.

## 9. Decision requested

What exactly is being asked of reviewers? Examples:

- "Is the problem real?"
- "Is the claim testable as stated?"
- "Should this advance to `experimental`?"
- "Should RP-0007 and this proposal be compared directly?"

---

## Review record

| Date | Reviewer | Verdict | Notes |
|---|---|---|---|
| | | | |

*Verdicts: `advance`, `revise`, `reject`, `premature`, `withdraw`.*
