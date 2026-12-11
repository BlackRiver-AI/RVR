# Open Hypotheses

Claims that emerged from the founding exploration and are **not yet precise enough for
[`../HYPOTHESES.md`](../HYPOTHESES.md)**. They are recorded so that they can be attacked, narrowed, or
promoted — not so that they can be cited.

**Status vocabulary.** `speculative` (not yet falsifiable as stated) · `testable now` (a protocol exists,
none registered) · `not yet falsifiable` (no method currently known). A hypothesis here may be promoted
to `H-xx` once it has a disconfirming observation and a procedure. Promotion is an ordinary pull request.

Several of these are uncomfortable for the programme. That is the point: a hypothesis that only supports
the ambition is not a hypothesis.

---

## FH-01 · Compression forecloses reinterpretation

**Claim.** The more aggressively a representation discards structure as "semantically irrelevant", the
lower the probability that a later interpreter, with different questions, can recover distinctions the
encoder did not anticipate. For a format intended to outlive its authors, the optimal compression rate is
therefore lower than for a product with a short lifetime.

**Why it is plausible.** Compression is a prediction about which regularities will not be needed. Every
discarded residual is a bet on the future's questions. Semantic compression bets more than statistical
compression, because it also bets on what the content *means*.

**Prediction.** Encodings compressed against task set A lose measurable performance on task set B drawn
from later or different uses, and the loss grows with the compression ratio. Retaining residual reduces
the loss roughly monotonically.

**Disconfirmed by.** A demonstration that semantically compressed encodings transfer to unseen tasks as
well as residual-preserving ones at equal size — which would imply that the discarded structure was
genuinely redundant for all plausible futures.

**Status.** `testable now`. Related: [FQ-010](QUESTIONS.md#fq-010), [RQ-105](../QUESTIONS.md#rq-105).

---

## FH-02 · Fidelity is a policy on residual, not a separate dimension

**Claim.** The fidelity modes the programme distinguishes — exact, lossless, bounded, perceptual,
generative — can be expressed as one parameter: what the representation retains of the residual, and what
it is permitted to synthesise. If true, fidelity is not a list of modes but a single axis with a declared
retention policy.

**Why it is plausible.** Predictive coding, video codecs and MDL all separate a model from a residual.
"Exact" means the residual is complete; "generative" means it is absent and reconstructed from the model;
"bounded" means it is partial with a stated tolerance.

**Prediction.** A single residual-retention parameter reproduces the observed trade-off curves of at least
three fidelity modes across two modalities, without loss of predictive power.

**Disconfirmed by.** Fidelity modes that cannot be ordered on one axis — for example, cases where
retaining more residual *reduces* perceptual quality.

**Status.** `testable now`. Related: [RQ-701](../QUESTIONS.md#rq-701), [FQ-010](QUESTIONS.md#fq-010).

---

## FH-03 · Modality is an invariance class

**Claim.** A modality is not fundamentally a channel (pixels, samples, characters) but a triple: a signal
space, a group of transformations that leave meaning unchanged, and a family of distortions. Two contents
belong to the same modality, in the relevant sense, when they share the invariance structure that matters
for a task — which is why a spectrogram can be an image without being visual.

**Why it is plausible.** Compression and recognition both depend on what is invariant: translating an
image, shifting a pitch, paraphrasing a sentence. Channels differ enormously; the invariances that carry
meaning do not differ as much.

**Prediction.** A representation that explicitly preserves the invariance groups of each source supports
cross-modal operations that a channel-based representation cannot, at equal cost — and fails in the
specific cases where invariance groups conflict (for example, global shift invariance against
order-sensitivity).

**Disconfirmed by.** A cross-modal task where channel identity, not invariance, predicts performance.

**Status.** `speculative` until the triple is formalised. Related: [FQ-002](QUESTIONS.md#fq-002),
[RQ-401](../QUESTIONS.md#rq-401).

---

## FH-04 · Shared-model communication has a U-shaped total cost

**Claim.** Total cost of communication — acquisition of shared knowledge, transmission of residual,
repair of drift, cost of failure — is U-shaped in the amount of shared prior. Too little shared knowledge
and the residual is enormous; too much and the acquisition and maintenance costs dominate, while the
system becomes brittle to misalignment.

**Why it is plausible.** The information-theoretic gain is bounded and saturating (conditional entropy),
while acquisition and maintenance costs grow with model size and coordination scope. The sum of a
saturating benefit and a growing cost is not monotone.

**Prediction.** On a defined task distribution and cost model, there is an interior minimum; moving away
from it in either direction increases total cost per successful exchange.

**Disconfirmed by.** Monotone cost curves — always cheaper to share more, or always cheaper to share less
— across the tested range.

**Status.** `testable now` in a restricted setting. Related: [FQ-008](QUESTIONS.md#fq-008),
[RQ-301](../QUESTIONS.md#rq-301).

---

## FH-05 · Epistemic typing is cheap to represent and expensive to guarantee

**Claim.** Marking content as observed, inferred, reconstructed or generated costs a small and roughly
constant amount per claim. *Verifying* that mark costs an amount that grows with the trust infrastructure
required, and is impossible in the general case without an authority or a physical attestation.

**Why it is plausible.** Types are cheap; attestation requires a root of trust. Cryptography binds claims
to keys, not to the world. The asymmetry is well known in security and is routinely ignored in format
design.

**Prediction.** Representation overhead per claim is measurable and small; verification cost per claim
scales with the number of independent parties that must agree, and collapses to zero confidence when no
such party exists.

**Disconfirmed by.** A scheme that verifies observation claims without any trust anchor, or a measured
representation cost that scales with content size rather than claim count.

**Status.** `testable now` for the cost side; the guarantee side is an impossibility argument that should
be stated as such rather than tested. Related: [FQ-004](QUESTIONS.md#fq-004),
[RQ-704](../QUESTIONS.md#rq-704).

---

## FH-06 · Bootstrap inheritance is measurable

**Claim.** Any representation bootstrapped from legacy corpora retains measurable traces of the legacy
formats' structure, and those traces can be detected in the resulting representation even when no legacy
syntax remains.

**Why it is plausible.** Structure is not only syntax: document boundaries, sampling rates, colour spaces,
line-break conventions and tokenisation statistics all survive conversion and shape what a model learns.

**Prediction.** A representation produced by converting legacy corpora encodes statistical regularities
that a representation produced by synthesis from first principles does not, and the difference is
detectable by an ablation on the conversion pipeline.

**Disconfirmed by.** A conversion pipeline whose removal changes nothing measurable in the resulting
structure.

**Status.** `speculative`; the measurement is plausible but no protocol exists. Related:
[FQ-005](QUESTIONS.md#fq-005).

---

## FH-07 · Efficiency and independence trade off on a frontier

**Claim.** Designs that maximally reduce transmission cost require shared priors, and shared priors
require concentrated control over their production. There is therefore a Pareto frontier between
efficiency and the number of independent parties able to reproduce the artifact without permission.

**Why it is plausible.** Every gain from shared knowledge is a gain from correlation, and correlation
comes from a shared source. A single shared source is a single point of control.

**Prediction.** Across candidate designs, compression ratio and the count of independent reproducible
implementations are negatively correlated once acquisition cost is included.

**Disconfirmed by.** A design that is both maximally compressive and independently reproducible by many
parties at no extra cost.

**Status.** `not yet falsifiable` — the quantities are not yet operationalised. Recorded because it
constrains what any "optimal" design can claim. Related: [FQ-014](QUESTIONS.md#fq-014).

---

## FH-08 · Task-relative encodings beat fidelity-maximal ones on decision tasks

**Claim.** For tasks that end in a decision, an encoding optimised for the decision (preserving what
changes the decision, discarding the rest) outperforms an encoding optimised for reconstruction fidelity,
at equal or lower cost.

**Why it is plausible.** This is the premise of rate–distortion with a task-specific distortion measure,
and of goal-oriented communication. It is well established in narrow settings.

**Prediction.** On a benchmark with a defined decision and a defined cost, task-optimised encodings reach
equal decision accuracy at lower cost, or higher accuracy at equal cost.

**Disconfirmed by.** Decision accuracy that tracks fidelity rather than task relevance across the tested
range.

**Status.** `testable now`, with the usual caveat that the result would not generalise beyond the task
family. Related: [FQ-013](QUESTIONS.md#fq-013), [RQ-105](../QUESTIONS.md#rq-105).

---

## What would make us drop a direction

- **FH-01** would lose its force if residual retention turned out to be nearly free at scale, making the
  trade-off irrelevant in practice.
- **FH-03** would lose its force if a channel-based account predicted cross-modal results as well.
- **FH-04** would lose its force if shared-prior acquisition became effectively free.
- **FH-07** would lose its force if decentralised training produced shared priors at no cost — which is
  the most interesting thing that could happen to this programme.

## Relationship to the main register

Eleven hypotheses are registered in [`../HYPOTHESES.md`](../HYPOTHESES.md), numbered `H-01` to `H-11`.
Those have stated disconfirming observations and, in principle, procedures. Nothing here does. When one of
these acquires both, it moves — as a new `H-xx`, with no number reused.
