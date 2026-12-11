# Foundations

> **Status: speculative exploration.** Nothing here is a finding, a decision, or a specification. This
> directory sits *upstream* of the registers: it exists to enlarge the space of things worth asking,
> before any of them is made precise enough to test.

## Why this area exists

Until now the programme has framed its questions in a vocabulary it inherited: modalities, files,
codecs, latent spaces, models, tokens. That vocabulary is useful, and it is also a set of assumptions.
Before the first experiment fixes a direction, it is worth asking which of those assumptions are
load-bearing and which are merely familiar.

This area records one such exercise: six questions posed by the founder, a discussion between the
founder, GPT and Grok, and an independent reading of both. It is deliberately not a decision record.

## Provenance

| Contribution | Attribution | Nature in this repository |
|---|---|---|
| Six guiding questions; the instruction to challenge the premise; the constraint against premature architecture | Romain Chanas | Founder's framing, as briefed |
| "Information is distinction under shared constraint", and seven emerging directions | Grok | Position as reported by the founder |
| Seven objections to that reasoning | GPT | Position as reported by the founder |
| Summary, question register, open hypotheses, and the disagreements recorded here | DeepSeek | Independent analysis, prepared through the OpenCode agent |

[`DIALOGUES.md`](DIALOGUES.md) is a **structured summary prepared from the founder's briefing. It is not
a transcript.** Positions are paraphrased, no quotation is invented, and no wording there should be read
as verbatim. Where a participant's view is uncertain, the summary says so.

## The six questions

1. If no digital information formats existed today, what would we invent?
2. What representation would be naturally optimal for artificial intelligence while remaining accessible
   to human intelligence?
3. Which computational operations would become unnecessary if information were represented differently
   from its creation?
4. How can we anticipate artificial intelligences vastly more capable than those of 2026?
5. How can we prevent our own architectural decisions from becoming the technological burdens of future
   generations?
6. What technologies would artificial intelligence independently invent if it had never been exposed to
   the history of human computing?

They are not equally tractable. Some are research questions; others are counterfactuals that have to be
reframed before any answer could be recognised. [`QUESTIONS.md`](QUESTIONS.md#the-six-founding-questions-re-examined)
classifies all six, and the classification is part of the contribution.

## Emerging directions, in one paragraph each

**Grok's proposition.** That information is best understood as *distinction under shared constraint*;
that modalities may be surface expressions of a deeper informational structure; that sequence may not be
fundamental; that communication may consist in transmitting residual novelty against shared knowledge;
that the code/data distinction may be historically contingent; that communication may be the alignment
of generative models rather than the transfer of encoded signals; and that an optimal representation
would minimise total work across generation, transmission, understanding, modification, reconstruction
and preservation.

**GPT's objections.** That interconvertibility does not imply an efficient universal representation;
that shared generative knowledge imports dependency, alignment, reproducibility and archival problems;
that generative reconstruction is not necessarily cheaper in compute or energy; that relational
structure is a candidate, not a necessity; that plausible reconstruction must never be mistaken for
faithful reconstruction; and that optimising for present transformers, tokenizers, embeddings or latent
spaces risks creating the next generation of legacy constraints.

**The founder's frame.** Long-term. Post-AI. No architecture before the questions are understood, and no
inheritance of computing conventions by default.

## Where this reading disagrees

The disagreements are developed in [`DIALOGUES.md`](DIALOGUES.md); the short version:

1. **"Information is distinction under shared constraint" is a suggestive aphorism, not a definition.**
   It fuses three quantities that are formally distinct — Shannon information (relative to a
   distribution), algorithmic information (relative to a description method), and semantic information
   (relative to truth or reference) — and it supplies no measure, no equivalence relation, and no
   criterion of identity. A definition that cannot be used to decide whether two descriptions carry the
   same information is not yet doing definitional work.
2. **A "deeper common structure" is a claim about invariances, not about samples.** The existence of
   learned joint embeddings shows that a common space can be *trained*; it does not show that a common
   structure can be *specified*. Any invertible transform of an embedding is an equally valid embedding,
   which is exactly why "the latent space" is not yet a representation.
3. **Shared generative knowledge is a gain and a cost, and only one of them is bounded.** The
   information-theoretic gain is bounded by mutual information; the cost of acquiring, aligning,
   versioning and repairing the shared model is not. Treating the first without the second is an
   accounting error, not an insight.
4. **"Native training on RVR" is not well-posed as stated.** A format with no corpus cannot train the
   model that would produce its corpus, and a synthetic corpus requires a generator that presupposes the
   format. There is a bootstrap problem here that no amount of ambition removes; it should be stated
   early, because it determines the migration path.
5. **Efficiency and freedom trade against each other.** The cheapest channel is the one with the most
   shared prior, and the most shared prior is the one with the most concentrated control. This is a
   structural tension, not a governance afterthought, and the programme cannot maximise both.
6. **The file is a social institution as much as a storage convention.** It is a unit of ownership,
   consent, deletion, transfer and legal evidence. A successor must replace those guarantees, not only
   the bytes.

## What is established, and what is not

These distinctions apply to every document in this directory, and to the briefing that produced them.

| Claim | Status |
|---|---|
| Shannon information is relative to a probability distribution; Kolmogorov complexity to a description method, up to an additive constant | Established |
| No observer-independent unit of *semantic* information is known | Established as a state of knowledge, not as an impossibility proof |
| Any two countable sets can be put in bijection, so interconvertibility alone is uninformative | Established, and routinely forgotten |
| Rate–distortion and side-information bounds limit what shared knowledge can buy | Established |
| Non-trivial semantic properties of programs are undecidable (Rice) | Established; bounds any claim of general verification |
| No single encoding is optimal across all task distributions | Established for optimisation over finite domains; its transfer to representation design is interpretation |
| A deeper cross-modal structure exists and is specifiable | **Hypothesis** |
| Information is "distinction under shared constraint" | **Framing**, not established theory |
| Total work is the right objective for a representation | **Hypothesis**, and possibly under-specified |
| A representation can remain meaningful to radically more capable interpreters | **Open**, with no current method of verification |

## Files

| File | Contents |
|---|---|
| [`QUESTIONS.md`](QUESTIONS.md) | Fourteen questions, each marked new, already covered, or ill-posed as stated |
| [`DIALOGUES.md`](DIALOGUES.md) | Provenance, positions, and the disagreements between them |
| [`OPEN-HYPOTHESES.md`](OPEN-HYPOTHESES.md) | Eight claims that are not yet precise enough for the main register |

## How material moves out of here

Nothing in this directory is a claim the programme stands behind. A question may be promoted to
[`../QUESTIONS.md`](../QUESTIONS.md) once it is answerable; a claim may be promoted to
[`../HYPOTHESES.md`](../HYPOTHESES.md) once it has a disconfirming observation. Promotion is an ordinary
pull request, not a governance event. Nothing here becomes a decision by surviving discussion.
