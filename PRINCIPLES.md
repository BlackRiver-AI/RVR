# Founding Principles

These fourteen principles define what RVR is allowed to become. They are **binding on how we work**;
they are **not a technical specification**, and they do not prescribe an architecture. Several of them
are in direct tension with one another — those tensions are enumerated at the end and are themselves
research objects (see [`RESEARCH.md`](RESEARCH.md)).

They are written for a **post-AI** project: one that assumes intelligence is part of computing
infrastructure, rather than treating it as an add-on to formats designed without it. None of them
forbids neural computation; several exist to keep it honest.

**Status:** adopted as founding principles by the initiative. Amendments require a Class 3 decision
(see [`GOVERNANCE.md`](GOVERNANCE.md)) and founder approval. Each principle below records what it
rules out, because a principle that forbids nothing is decoration.

---

### P-01 · Neither humanity nor AI should own the future

The infrastructure of shared representation must not be privately enclosed by any single company,
state, model provider, or machine intelligence. A representation that only one entity can read,
license, or modify is not a lingua franca.

*Rules out:* proprietary encumbrances presented as open standards; formats whose semantics are defined
by a service rather than by a document; governance that a single actor can unilaterally capture.

*Open question:* what neutrality means operationally, and which institutions can guarantee it.

---

### P-02 · Representation must serve comprehension, not only storage

A representation exists so that information can be understood — by people, by machines, and by systems
that do not yet exist. Anything that makes a representation cheaper to store at the cost of making it
harder to interpret must justify the trade explicitly.

*Rules out:* opaque blobs presented as "AI-native"; compression that destroys the ability to explain
what was compressed; designs that are efficient only for one class of reader.

*Tension:* P-09 (multi-objective efficiency) and P-12 (extensibility) push in the opposite direction, and
the trade must be measured rather than asserted.

---

### P-03 · Every modality is a first-class citizen

Text, still and moving images, audio, music, three-dimensional geometry, animation, structured data,
and their relations must be representable without one modality being treated as the primitive to which
others are reduced.

Unification need not be relational. The same substrate might carry the deep structure of an image, a
passage of music, and a dataset — not merely relate them as separate objects. Which level of unification
is achievable is an open question ([RQ-401](research/QUESTIONS.md#rq-401), [RQ-404](research/QUESTIONS.md#rq-404)),
and the principles do not presume the answer.

*Rules out:* designs in which everything becomes text; designs in which everything becomes pixels;
designs in which media are attachments to a document; designs that "unify" only by packaging.

*Open question:* whether a shared substrate exists, or only a common envelope. This is the programme's
central structural wager, and it may fail.

---

### P-04 · Fidelity is declared, not assumed

Every representation must be able to state what it guarantees: exact, lossless, perceptually bounded,
statistically bounded, or generated. A consumer must be able to know, before decoding, what kind of
thing they are about to receive, and what the representation cannot promise.

*Rules out:* silent approximations; implicit "good enough"; fidelity claims that cannot be verified.

*Tension:* declarations cost space, and verification costs computation. Neither cost is optional; both
must appear in the objective vector (P-09).

---

### P-05 · Determinism is a mode, not a default

Some uses require bit-exact reproduction; others benefit from reconstruction that adapts to the
consumer, the device, or the context. A representation must be able to express which regime applies,
and must not confuse the two.

Determinism must be achievable with the components the format specifies — neural or otherwise. A
generative component becomes specifiable only when its reference behaviour, its versioning, and its
declared bounds are defined; until then it is an enhancement, not a guarantee.

*Rules out:* generative decoding presented as reproduction; formats that cannot be archived
deterministically because their decoder is a moving target; "the model decides" as a specification.

---

### P-06 · No representation may depend on a private, unavailable, or irreproducible component

A representation may be neural. It may require computation that did not exist when its ancestors were
designed. What it may not do is depend on a component that cannot be obtained, inspected, versioned, and
reproduced by anyone: a particular vendor's checkpoint, a hosted service, an undocumented pipeline, or a
model that changes underneath the meaning of the file.

**Independence is not the absence of models. It is the absence of private ones.** An openly licensed,
fully specified, versioned neural component — one that any independent party can rebuild or reproduce
and that a conformance suite can test — is a legitimate part of a representation, and may well become
its most important part.

*Rules out:* formats defined by "whatever model X outputs"; hosted inference as a decoding requirement;
undocumented or unlicensed weights; silent model drift that changes meaning; unversioned dependencies
on a single provider.

*Requires instead:* for every required component, a documented, obtainable, reproducible path; a stated
degradation path where one is feasible; and conformance tests that can be run without the original
authors.

*Tension:* standardising a neural component is expensive, and the cost is paid by everyone who
implements the format. See RQ-601, RQ-604 and RQ-602.

---

### P-07 · No representation may require specific hardware

Decoding must have a defined path on ordinary consumer hardware, including devices that are not state
of the art. Accelerated, hosted, or otherwise enhanced decode paths may exist, provided they are
optional and declared — and provided the baseline path is not a degraded afterthought available only to
specialists.

*Rules out:* formats whose baseline requires inference hardware that most people do not own; formats
whose only practical decoder is a cloud service.

*Tension:* P-03 and P-04 reward expressiveness, which costs compute; P-11 requires that the cost not
fall on the user who can least afford it.

---

### P-08 · Structure must survive editing

Real information is edited. Any representation whose structure collapses under partial modification —
or which forces whole-file regeneration to change one element — has failed a basic test of usability.

*Rules out:* monolithic encodings that cannot be locally modified; designs in which provenance and
relations are destroyed by the first edit.

*Tension:* locality of edit and depth of unifying structure pull against each other, and the trade is a
central research question rather than a settled design rule.

---

### P-09 · Efficiency is multi-objective and measured, never assumed

A representation is not "efficient" in the abstract. It trades storage against comprehension cost,
generation cost, token count, compute, energy, human effort, editing cost, fidelity, and
interoperability. Any efficiency claim must name the objective vector, the baseline, and the
measurement — and say which objectives it made worse.

The twelve objectives the programme tracks are listed in
[`RESEARCH.md`](RESEARCH.md#4-the-objective-vector). The ambition is not only to compress information,
but to investigate whether the total *work* required to understand, manipulate, transmit, and
reconstruct it can be compressed as well.

*Rules out:* single-number claims ("N× smaller") that hide the costs they moved elsewhere; invented
benchmarks; comparisons against deliberately weak baselines; optimisations that improve one objective by
silently degrading another.

*Tension:* objectives genuinely conflict — smaller files often cost more compute, and legible structure
often costs more tokens. The point is to price the trade, not to deny it.

---

### P-10 · Archival integrity outlives its authors

A representation intended for long-term preservation must be decodable from a documented description
and a set of obtainable artefacts, with a minimal interpreter and a stated degradation path if any
optional component is missing.

A neural component does not disqualify a representation from archival use. An **unavailable** one does.

*Rules out:* meaning reconstructed from an undocumented training corpus; dependencies that cannot be
rebuilt after the authors are gone; "it will still be on the vendor's servers" as a preservation
strategy.

*Tension:* reproducibility is cheaper to claim than to achieve, and a standardised neural component
carries a maintenance burden measured in decades.

---

### P-11 · Accessibility is a design constraint, not a feature

RVR is intended to be a consumer format. Ordinary people — including people with disabilities, people
on constrained devices, and people without reliable connectivity — are intended users, not a segment to
be addressed later. Accessibility and low-resource operation shape the architecture, not the marketing.

*Rules out:* designs that presume a modern workstation; interfaces that require a subscription or an
account; meaning that is recoverable only through a modality the user cannot perceive.

---

### P-12 · Extension must not fragment

The representation must be able to grow without producing incompatible dialects. Extensibility is a
governed property, not an invitation to improvise.

*Rules out:* unregistered private extensions that change meaning; "profiles" that silently diverge;
extension mechanisms with no conformance story.

*Tension:* P-12 against P-03, since new modalities will demand genuine novelty.

---

### P-13 · Privacy and offline operation are structural properties

A representation must be fully usable without a network connection and without disclosing its contents
to a third party. Privacy cannot be a setting layered on top of a design that assumes observation.

*Rules out:* formats that phone home to decode; designs that require server-side inference for basic
fidelity; covert channels and undisclosed embedded identifiers.

---

### P-14 · Claims are provisional; evidence is cumulative

Every technical statement in this repository carries an epistemic status (see
[`docs/epistemic-model.md`](docs/epistemic-model.md)). Hypotheses are expected to fail. Findings are
expected to be replicated. Nothing is true because it is stated confidently.

*Rules out:* argument by authority; citation of unpublished or unverifiable work; treating a proposal
as a result.

---

## Where the principles collide

The principles are not a consistent set, and pretending otherwise would be dishonest. The following
conflicts are known, unresolved, and treated as research problems rather than as implementation
details.

| Conflict | Nature of the tension | Related questions |
|---|---|---|
| P-02 comprehension vs P-09 multi-objective efficiency | Explicit structure aids understanding and costs bits, tokens, or compute. Is any of those costs bounded? | RQ-103, RQ-105, RQ-501, RQ-502 |
| P-03 deep unification vs P-12 no fragmentation | Unifying modalities at a deep representational level invites one universal mechanism, which invites dialects and monoculture. | RQ-401, RQ-404, RQ-803 |
| P-04 declared fidelity vs P-06 reproducible components | Declaring generative fidelity is easy; verifying it when the component may be substituted is not. | RQ-701, RQ-702 |
| P-05 determinism vs generative reconstruction | Adaptive reconstruction and bit-exact reproduction may be irreconcilable for some content — unless a reference behaviour and declared bounds can be specified. | RQ-702, RQ-604 |
| P-06 reproducible components vs P-07 consumer hardware | A standardised neural component that is genuinely reproducible may be too large or too slow for the devices P-07 protects. | RQ-303, RQ-604 |
| P-06 component independence vs P-09 measured efficiency | Removing a vendor dependency may forfeit much of the available compression gain — or may not, if the component is open. This is an empirical question. | RQ-301, RQ-603 |
| P-07 consumer hardware vs P-02 expressiveness | Rich representations demand computation that constrained devices do not have. | RQ-303, RQ-605 |
| P-10 archival integrity vs P-05 adaptive decoding | An archive that depends on a component nobody can rebuild is not an archive, whatever its license. | RQ-602, RQ-604 |
| P-11 accessibility vs P-03 full modality support | Supporting every modality can overwhelm users and assistive technology alike. | RQ-501 |
| P-08 locality of edit vs P-03 depth of unification | The deeper the shared structure, the harder it is to change one thing without disturbing others. | RQ-503, RQ-404 |

Resolving any one of these would be a genuine contribution. Resolving all of them is the programme.

---

## How to challenge a principle

A principle may be challenged by argument, precedent, or counterexample. The challenge should take the
form of a proposal ([`proposals/TEMPLATE.md`](proposals/TEMPLATE.md)) that states:

1. which principle is at issue;
2. the concrete case in which it produces an unacceptable outcome;
3. what should replace it, and what that replacement would rule out;
4. whether the change is reversible.

Challenges are welcome. Principles are not sacred; they are the current best statement of what we
believe, and they are expected to be revised as the evidence accumulates.
