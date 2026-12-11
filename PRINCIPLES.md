# Founding Principles

These fourteen principles define what RVR is allowed to become. They are **binding on how we work**;
they are **not a technical specification**, and they do not prescribe an architecture. Several of them
are in direct tension with one another — those tensions are enumerated at the end and are themselves
research objects (see [`RESEARCH.md`](RESEARCH.md)).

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

A representation exists so that information can be understood, not merely retained. Anything that
makes a representation cheaper to store at the cost of making it harder to interpret must justify the
trade explicitly.

*Rules out:* opaque blobs presented as "AI-native"; compression that destroys the ability to explain
what was compressed.

*Tension:* P-08 (efficiency) and P-12 (extensibility) push in the opposite direction.

---

### P-03 · Every modality is a first-class citizen

Text, still and moving images, audio, music, three-dimensional geometry, animation, structured data,
and their relations must be representable without one modality being treated as the primitive to which
others are reduced.

*Rules out:* designs in which everything becomes text; designs in which everything becomes pixels;
designs in which media are attachments to a document.

*Open question:* whether a common substrate exists, or only a common envelope. This is RQ-401.

---

### P-04 · Fidelity is declared, not assumed

Every representation must be able to state what it guarantees: exact, lossless, perceptually bounded,
statistically bounded, or generated. A consumer must be able to know, before decoding, what kind of
thing they are about to receive.

*Rules out:* silent approximations; implicit "good enough"; fidelity claims that cannot be verified.

*Tension:* declarations cost space, and verification costs computation.

---

### P-05 · Determinism is a mode, not a default

Some uses require bit-exact reproduction; others benefit from reconstruction that adapts to the
consumer, the device, or the context. A representation must be able to express which regime applies,
and must not confuse the two.

*Rules out:* generative decoding presented as reproduction; formats that cannot be archived
deterministically because their decoder is a moving target.

---

### P-06 · No representation may require a specific model

A representation may *benefit* from models, but its definition may not depend on the continued
availability of one particular model, checkpoint, provider, or architecture. The representation must
outlive the systems that currently read it best.

*Rules out:* formats defined by "whatever model X outputs"; undocumented model weights as a decoding
requirement; version drift that silently changes meaning.

*Tension:* this is the hardest constraint to reconcile with neural compression. See RQ-601 and RQ-602.

---

### P-07 · No representation may require specific hardware

Decoding must not presuppose a particular accelerator, instruction set, vendor, or cloud region.
Consumer-grade hardware, including devices that are not state of the art, must have a defined path.

*Rules out:* formats whose baseline requires inference hardware that most people do not own.

---

### P-08 · Structure must survive editing

Real information is edited. Any representation whose structure collapses under partial modification —
or which forces whole-file regeneration to change one element — has failed a basic test of usability.

*Rules out:* monolithic encodings that cannot be locally modified; designs in which provenance and
relations are destroyed by the first edit.

---

### P-09 · Efficiency is measured, never asserted

Claims of compression, speed, or token efficiency must be accompanied by a defined baseline, a defined
metric, and a reproducible measurement. A number without a protocol is an advertisement.

*Rules out:* invented benchmarks; comparisons against deliberately weak baselines; "up to N×" without
conditions.

---

### P-10 · Archival integrity outlives its authors

A representation intended for long-term preservation must be decodable from a documented description
alone, with a minimal, fully specified interpreter, and with a stated degradation path if any optional
component is missing.

*Rules out:* formats whose meaning is reconstructed from an undocumented training corpus; designs with
no documented minimal decoder.

---

### P-11 · Accessibility is a design constraint, not a feature

Ordinary people — including people with disabilities, people on constrained devices, and people
without reliable connectivity — are intended users. Accessibility and low-resource operation shape the
architecture, not the marketing.

*Rules out:* designs that presume a modern workstation; interfaces that require a subscription or an
account.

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
| P-02 comprehension vs P-08 efficiency | Explicit structure aids understanding and costs bits. Is the cost bounded? | RQ-103, RQ-501, RQ-502 |
| P-03 unification vs P-12 no fragmentation | Unifying modalities invites a universal extension mechanism, which invites dialects. | RQ-401, RQ-803 |
| P-04 declared fidelity vs P-06 model independence | Declaring generative fidelity is easy; verifying it without a fixed model is not. | RQ-701, RQ-702 |
| P-05 determinism vs neural reconstruction | Adaptive reconstruction and bit-exact reproduction may be irreconcilable for some content. | RQ-702 |
| P-06 independence vs P-09 measured efficiency | Model-independent decoding may forfeit most of the available compression gain. | RQ-301, RQ-603 |
| P-07 consumer hardware vs P-02 expressiveness | Rich representations demand computation that constrained devices do not have. | RQ-303 |
| P-10 archival integrity vs P-05 adaptive decoding | An archive that depends on a generative decoder is not an archive. | RQ-602 |
| P-11 accessibility vs P-03 full modality support | Supporting every modality can overwhelm users and assistive technology alike. | RQ-501 |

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
