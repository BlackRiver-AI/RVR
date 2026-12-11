# Specification

## No RVR specification exists

**This directory is empty by design.**

There is no RVR specification. There is no draft, no working document, no version zero, no editorial
branch, and no normative text held in preparation. The `.rvr` file extension is reserved as a naming
convention and implies nothing about content, encoding, or behaviour.

Any file, document, message, or repository claiming to be an RVR specification is not one. Any
`.rvr` file encountered today has no defined meaning.

### Why this directory is empty

The programme is in its founding research phase. A specification written now would encode assumptions
that have not been examined, and would then attract tooling, advocacy, and investment that make those
assumptions effectively irreversible. The cheapest moment to be wrong is before the document exists.

This is recorded as an accepted constraint in
[ADR-0002](../decisions/0002-no-specification-in-founding-phase.md).

### Conditions for this directory to be filled

A specification may be drafted only when:

1. Review point D in the [roadmap](../ROADMAP.md) has been passed: a candidate family of representations
   has survived independent replication, adversarial security review, and a documented falsification
   attempt.
2. The founder has approved the transition from research to standardisation.
3. The legal and governance questions in [`../LICENSING.md`](../LICENSING.md) and
   [`../GOVERNANCE.md`](../GOVERNANCE.md) are resolved for the specification itself — including its
   licensing and patent position — because a specification without an unambiguous licensing and
   stewardship position is a trap for everyone who implements it.
4. The vocabulary in [`../GLOSSARY.md`](../GLOSSARY.md) has stabilised, at least for the terms the
   specification must use normatively.

Until then, contributions that propose syntax, grammar, byte layouts, or normative behaviour will be
redirected to [`../proposals/`](../proposals/README.md) and reframed as research claims. This is not a
prohibition on thinking about them; it is a prohibition on the project *publishing* one before the
evidence exists.

## What a future specification would have to settle

Not decisions — questions that a normatively complete document would have to answer. They are listed so
that research can be aimed at them.

**Representation**
- What is the unit of content, and is it uniform across modalities?
- How are structure and payload separated, if at all?
- How are relations addressed, and how do addresses survive editing?
- How is partial validity represented?

**Fidelity**
- Which fidelity modes are normative, and what must each guarantee?
- How is a fidelity claim verified by a conforming decoder?
- What is the definition of conformance for a generative mode?

**Model dependence**
- Which components may be required, and under what interface?
- What must a decoder do when an optional learned component is absent?
- How is a decoder class specified without naming an implementation?

**Extensibility**
- What must a reader do with an unknown construct?
- What is the registration process for new constructs?
- What makes an extension illegitimate?

**Archival**
- What is the minimal normative decoder, described without reference to software?
- What is the degradation path when optional components are unavailable?
- What must accompany the specification for it to be readable in fifty years?

**Security and privacy**
- What threats must the format resist, and at which layer?
- What metadata is mandatory, optional, and prohibited?
- How are covert channels addressed?

**Accessibility**
- What must a conforming consumer expose to assistive technology?
- Which modalities may not be mandatory for comprehension?

## Process, when the time comes

1. A **technical report** (informative) describing the candidate family and its evidence.
2. **Reference experiments** with published artefacts, per [`../experiments/`](../experiments/README.md).
3. A **draft specification** with normative and informative sections clearly separated.
4. **Two independent implementations** and a conformance suite.
5. **Public review** with a documented resolution for every substantive comment.
6. **Stabilisation** only after demonstrated interoperability on the conformance suite.

No timeline is offered. Research does not schedule discovery.
