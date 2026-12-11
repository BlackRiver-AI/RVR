# The Research Programme

This document describes what RVR is trying to learn, how it intends to learn it, and what it refuses
to claim while learning. It is the map; the registers are the territory.

RVR is a **post-AI** programme. It assumes intelligence is part of computing infrastructure, rather than
something to be bolted onto representations designed without it. That assumption changes which questions
are worth asking; it does not answer any of them.

- Question register: [`research/QUESTIONS.md`](research/QUESTIONS.md)
- Hypothesis register: [`research/HYPOTHESES.md`](research/HYPOTHESES.md)
- Method: [`research/METHODOLOGY.md`](research/METHODOLOGY.md)
- Areas: [`research/`](research/README.md)

---

## 1. Object of study

RVR studies a single question with many faces:

> Under what conditions can a single representation of digital information serve human comprehension
> and machine interpretation simultaneously, across modalities, without depending on a private,
> unavailable, or irreproducible component?

This decomposes into several distinguishable problems, which are often conflated and should not be:

1. **Coding.** How few symbols are needed to reproduce information at a given fidelity?
2. **Structure.** How is the information organised so that its parts can be found, related, and
   modified without destroying the whole?
3. **Semantics.** What does the representation say about what the information *means*, and how is that
   claim kept honest?
4. **Reconstruction.** Who or what turns the representation back into something experienceable, and
   with what guarantees?
5. **Cost.** What does the whole lifecycle cost in bytes, tokens, compute, energy, and human effort?
6. **Governance.** Who decides what the representation means when interpretations diverge?

A design that answers (1) brilliantly and (3) not at all is a codec. A design that answers (3)
eloquently and (1) not at all is a philosophy. RVR is only interesting if all six are addressed
together, and the honesty of the programme depends on measuring them separately.

## 2. Method

The programme proceeds by **decomposition, comparison, and falsification**, in that order.

**Decomposition.** Before proposing a representation, isolate the sub-problem. "Universal
representation" is not an experiment; "does explicit relational structure reduce the cost of
cross-modal queries at fixed distortion?" is.

**Comparison.** Every claim is comparative. A representation is never evaluated in isolation but
against at least one strong baseline appropriate to the task — an existing format, a hand-engineered
encoding, or a naive but honest strawman. Baselines must be chosen to make our ideas look *worse*, not
better.

**Falsification.** Each hypothesis in [`research/HYPOTHESES.md`](research/HYPOTHESES.md) states what
observation would count against it. Experiments are registered before they are run
([`experiments/`](experiments/README.md)) so that outcomes cannot be reinterpreted after the fact.

**Publication of failure.** A negative result that narrows the design space is a contribution of the
same order as a positive one, and will be recorded as such.

## 3. The eight areas

Each area maintains its own prior-art notes, question set, and minimal experiments. The areas are
deliberately overlapping: a result in one typically constrains another.

| Area | What it asks | Why it can invalidate the programme |
|---|---|---|
| [Information theory](research/information-theory/README.md) | What are the fundamental costs of unified representation? | If unification carries an irreducible overhead, the premise fails. |
| [Semantic representation](research/semantic-representation/README.md) | Can meaning be represented without a private model or a contested ontology? | If not, the claim to represent meaning must be withdrawn. |
| [Neural compression](research/neural-compression/README.md) | How may learned components be used without becoming private dependencies? | If a required component cannot be reimplemented by an independent party, P-06 and P-10 fail. |
| [Multimodal unification](research/multimodal-unification/README.md) | Is there a shared substrate across modalities, and at what depth? | If only an envelope is possible, RVR is a container, not a language. |
| [Human readability](research/human-readability/README.md) | Can legibility survive efficiency? | If not, P-02 and P-11 fail. |
| [Model independence](research/model-independence/README.md) | What does independence mean formally? | Without a definition, P-06 is unfalsifiable. |
| [Fidelity and reconstruction](research/fidelity-and-reconstruction/README.md) | How are exactness and generation declared and verified? | Without this, "AI-native" becomes an excuse for unverifiable output. |
| [Interoperability](research/interoperability/README.md) | How does a new substrate avoid repeating fragmentation? | If translation is inherently lossy, unification may be a mirage. |

## 4. The objective vector

Traditional representations optimise one thing: how few symbols carry a given signal at a given fidelity.
That is a real and important objective. It is not the only one, and in a world where intelligence is part
of the pipeline it may not be the dominant one.

RVR investigates whether a representation can improve on **twelve objectives at once**:

| # | Objective | What it costs or measures |
|---|---|---|
| 1 | **Storage size** | Bytes on disk, at a stated fidelity |
| 2 | **Semantic information preservation** | What survives of meaning, not just of samples |
| 3 | **AI comprehension cost** | Tokens, context, and inference needed to read the content |
| 4 | **AI generation cost** | Work needed to produce content in the representation |
| 5 | **Token efficiency** | Cost under a named tokenizer, which is not the same as bit cost |
| 6 | **Computational requirements** | FLOPs, memory, latency at encode and decode |
| 7 | **Energy consumption** | Joules per operation, including amortised encode cost |
| 8 | **Human readability** | Whether a person can inspect and correct the content |
| 9 | **Editing and transformation cost** | Work to change one thing, or convert between representations |
| 10 | **Reconstruction fidelity** | Declared and verified, not assumed |
| 11 | **Cross-modal interoperability** | Whether content from different modalities can be related, composed, and translated |
| 12 | **Consumer accessibility** | Whether an ordinary person on an ordinary device can use it |

The ambition is therefore not only to compress information, but to investigate whether the **amount of
work required to understand, manipulate, transmit, and reconstruct it** can be compressed as well. The
programme calls this *work compression*, and it is a hypothesis (H-10), not a result.

Two consequences follow, and they constrain everything else:

- **Efficiency claims become vector claims.** "Smaller" is one number out of twelve. A representation that
  halves file size while doubling decode energy has not obviously improved anything, and must say so.
- **The objectives conflict.** Some of the conflicts are structural (P-02 against P-09, P-06 against P-07);
  others may be artefacts of current technology and may dissolve. Which is which is an empirical question,
  and RQ-105 asks whether the frontier is degenerate.

## 5. Cross-cutting problems

These appear in every area and are tracked separately because they are where naive designs fail.

**Token efficiency.** Language models read and write tokens. A representation that is compact in bits
may be expensive in tokens, and vice versa: tokenizers were not designed for structural markup, and
the same bytes can cost very different numbers of tokens depending on surface form. Any claim of
"AI-native efficiency" must specify which cost is being reduced. *This is a measurement problem before
it is a design problem.*

**Semantic compression.** Compression that preserves meaning is not the same as compression that
preserves samples. There is, as yet, no agreed formal definition of semantic distortion, and proposals
that use the phrase must define their own and defend it. See RQ-703.

**Incremental editing.** Editing a representation must be local, predictable, and reversible where
required. This constrains every structural choice, and it interacts badly with monolithic neural
encodings — which is one reason deep unification and edit locality are in tension.

**Deterministic reproduction.** Bit-exactness is achievable for specified decoders and unachievable in
general for floating-point neural inference. The programme must decide, per use case, whether it requires
exactness, reproducibility within a tolerance, or generative adaptation — and record that decision rather
than assuming it (RQ-604, RQ-702).

**Hardware independence.** A baseline decoder for consumer hardware bounds the complexity of any
universal representation. This bound is a design constraint, not an optimisation target. It also creates
the case for cost prediction before decoding (H-11).

**Energy and compute.** Every byte saved by more expensive decoding is a trade, and the trade is invisible
unless it is measured. The programme treats encode and decode energy as first-class objectives, with the
measurement difficulties stated rather than hidden.

**Archival integrity.** Information intended to last decades cannot depend on a component that nobody can
reconstruct. A documented, openly licensed, versioned component — neural or not — can pass that test; a
hosted service cannot. See P-10, H-06 and RQ-602.

**Accessibility.** A representation that ordinary people cannot use is not a lingua franca, whatever
its theoretical properties. Accessibility is also a hard technical constraint: it forbids designs
whose meaning is only recoverable through a modality the user cannot perceive.

**Privacy and offline operation.** Any design in which decoding contacts a service is disqualified for
a large class of uses, and any design that embeds undeclared identifiers is a security problem, not a
feature.

**Extensibility without fragmentation.** Every universal format in history has faced the same failure
mode: it grows dialects until it is a family. RVR must decide, early, what makes an extension
legitimate.

## 6. Known limits and how we treat them

The programme is constrained by results that are not ours to overturn. We state them plainly, and we
distinguish them from our own conjectures.

**Rate–distortion bounds.** Shannon's source-coding results establish fundamental limits on lossy
compression for a given distortion measure. Any claim that a representation beats those limits for a
fixed distortion measure is a claim that the measure changed, not the limit. *Established.*

**Kolmogorov complexity.** The shortest description of an object is well defined but not computable in
general. Practical compressors approximate it; no format can claim to attain it. *Established.*

**Undecidability.** Certain properties of formal systems — program equivalence, for example — are
undecidable in general. Whether an analogous obstruction applies to "same meaning" across
representations is an open question, but any proposal that promises general, algorithmic semantic
verification carries the burden of proof. *Established result, open analogy.*

**No free lunch.** No single representation can be optimal for every distribution of information. Any
universal design is therefore a compromise, and the interesting question is which compromises are
acceptable. *Established in the learning-theoretic sense; the transfer to representation design is our
interpretation.* The twelve-objective case is worse: no representation can be optimal across all of them,
which is why the frontier (RQ-105) matters more than any single score.

**Evaluation.** Human judgement is noisy, model judgement is biased toward its own training, and
neither is a ground truth for "understanding". Metrics in this space are contested, and inventing a
metric is itself a research act requiring justification.

We will not present any of the above as an obstacle we have overcome. They are the terrain.

## 7. What counts as progress

Progress is a documented change in what the programme can justify, not a document that sounds more
confident than the last one.

Concretely, one of:

- a question made precise enough to be answered;
- an experiment whose result is reproducible and whose interpretation is agreed;
- a hypothesis eliminated, or narrowed to a testable regime;
- a proposal whose claims survive adversarial review;
- a measured comparison that contradicts a widely held assumption;
- a formal result, even a negative one, that bounds the design space.

Adding vocabulary, diagrams, or ambition is not progress.

## 8. Research ethics and evidence norms

- **No fabricated results, citations, or benchmarks.** A citation must be checked against the primary
  source before it is used to support a claim. Unverified references are marked as such.
- **No undisclosed AI-generated findings.** AI assistance is permitted and expected; presenting
  machine-generated content as an independently verified result is not.
- **No use of personal or sensitive data without a documented basis.** Datasets must be described,
  including provenance and licensing.
- **No dual-use silence.** Security implications of a universal representation are treated as part of
  the design, not as a later concern — see [`SECURITY.md`](SECURITY.md).
- **No prestige shortcuts.** A result does not become true because a well-known lab produced it, and
  it does not become false because an unknown contributor did.

## 9. What the programme will not do

- It will not publish a format specification before the evidence base exists.
- It will not claim to have solved universal representation, semantic compression, or model
  independence.
- It will not declare existing formats obsolete. The evidence does not support such a claim, and the
  claim is not necessary to the programme.
- It will not choose an architecture because it is fashionable, or because it is convenient for a
  particular product.
- It will not treat the absence of a counterexample as a proof.

## 10. Current state

As of the founding research phase:

| Element | State |
|---|---|
| Founding principles | Stated; approved as the founding framework (2026-12-11) |
| Research questions | 32 registered, none resolved |
| Hypotheses | 11 registered, all untested |
| Experiments | None run |
| Proposals | None submitted |
| Decisions | 4 recorded (process, scope, licensing proposal, governance simplification) |
| Licensing | Three-license structure approved by the founder (2026-12-11) |
| Specification | Does not exist |
| Implementations | None, by design |

The only defensible summary is this: **the question has been made explicit, and the work has not
started.**
