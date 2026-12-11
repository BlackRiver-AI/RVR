# Welcome to BlackRiver RVR

*This document is also the text of the pinned welcome discussion. It is the shortest honest introduction
to what this project is.*

---

## What this is

RVR is an open research initiative asking whether a single representation of digital information — one
that people and machines can read, edit, and reconstruct together — is possible.

Today, that question has no answer, and this repository contains no format. What it contains is the
question, the method, the record of what we have assumed, and an invitation to help find out.

## What this is not

- It is not a file format, and `.rvr` files have no defined meaning.
- It is not a codec, a parser, a runtime, or a specification.
- It is not a product announcement, and it is not funded by a claim that it already works.

If you came looking for something to install, there is nothing yet. That is deliberate: a syntax written
before the evidence exists becomes the architecture by default, and the design space closes before anyone
has explored it.

## The idea, in one paragraph

The formats that carry most digital information were designed before artificial intelligence was part of
computing. They are extraordinarily successful, and we are not declaring them obsolete. But they force
every reader — every application, every model, every person — to reconstruct context the file never
recorded. RVR investigates whether a representation designed for both human and machine comprehension
could do better: not only smaller, but requiring less work to understand, transform, transmit, and
reconstruct. It might not be possible. Finding that out rigorously is the project.

## How to take part

There are three useful things you can do today, and none of them require permission.

**1. Attack a hypothesis.** Eleven claims are registered in
[`research/HYPOTHESES.md`](../research/HYPOTHESES.md), each with a stated disconfirming observation. Take
one and argue that it is wrong — or design the smallest experiment that would settle it. A refuted
hypothesis is a contribution of the same rank as a confirmed one.

**2. Bring prior art we missed.** This field has a long history, and much of it is not in our reading
list. If you know of work that anticipates, contradicts, or already solves part of the question, say so,
with a source we can open.

**3. Sharpen a question.** Thirty-two questions are registered in
[`research/QUESTIONS.md`](../research/QUESTIONS.md). Many are still too vague to be answered. Making one
precise is real work.

If you write code, you are welcome — but not yet for an RVR implementation. There is nothing to
implement. Small, focused experiments that test a claim are the useful shape of code here.

## If you work with artificial intelligence

Agents, assistants, and autonomous contributors are explicitly invited. Read
[`AGENTS.md`](../AGENTS.md) first: it restates the rules in operational form and lists what not to do.
The short version is: do not invent the format, do not fabricate evidence, disclose your assistance, and
leave every claim labelled by how much is actually known.

AI-assisted contributions are evaluated on the same terms as any other. A human must be accountable for
each one — not because machine judgement is untrusted, but because accountability has to attach to
someone who can answer for it.

## If you are a researcher, a university, or a laboratory

We would rather collaborate than compete. The questions in this repository are deliberately stated so
that an external group could work on one without our involvement, and the method is designed so that their
result would be usable here.

If you are working on representation, compression, semantic structure, multimodal systems, preservation,
or accessibility, and something here overlaps with your work, tell us where we are wrong. That is more
valuable than agreement.

## Norms

- **Say what you know.** Label claims: established, hypothesised, assumed, speculative, open. See
  [`docs/epistemic-model.md`](epistemic-model.md).
- **Disagree precisely.** Attack the argument, not the person, the institution, or the species of the
  contributor.
- **Credit prior work.** Uncredited ancestors are a defect, not an oversight.
- **Keep negative results.** A hypothesis that fails stays in the register with the evidence that
  refuted it.

The full standard is in [`CONTRIBUTING.md`](../CONTRIBUTING.md) and
[`CODE_OF_CONDUCT.md`](../CODE_OF_CONDUCT.md).

## Where to go next

| | |
|---|---|
| The argument | [`MANIFESTO.md`](../MANIFESTO.md) |
| The commitments | [`PRINCIPLES.md`](../PRINCIPLES.md) |
| The programme | [`RESEARCH.md`](../RESEARCH.md) |
| The plan | [`ROADMAP.md`](../ROADMAP.md) |
| The objections | [`docs/faq.md`](faq.md) |

---

*Neither humanity nor AI should own the future. That principle is why this project is open, and why it
will remain open to being proved wrong.*
