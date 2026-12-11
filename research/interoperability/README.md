# Interoperability

> **Status:** framed, not investigated. No results.

## Scope

How a new representation coexists with, translates to and from, and eventually possibly replaces parts
of the existing format landscape — without reproducing that landscape's fragmentation, and without
claiming that the landscape has failed.

## Why it matters here

A universal representation that cannot read existing information is not universal, and one that reads
it only by wrapping it is not a representation. Interoperability is therefore both a requirement and a
trap: every format that ever claimed universality grew extensions until it became a family, and every
format that claimed to subsume others discovered that translation loses something.

The programme has to be specific about what kind of interoperability it offers.

## Questions

- [RQ-801](../QUESTIONS.md#rq-801) — the minimum interoperable surface.
- [RQ-802](../QUESTIONS.md#rq-802) — lossless wrapping versus inherently lossy translation.
- [RQ-803](../QUESTIONS.md#rq-803) — governing extensibility against fragmentation.

## What is established

- **Translation between representations is generally not information-preserving.** Converting between
  formats with different expressive commitments loses structure that the target cannot express.
  This is well documented in practice and is the reason conversion tools have long lists of caveats.
- **Extension mechanisms tend toward dialects.** The robustness principle ("be liberal in what you
  accept") is widely cited and widely blamed for making ambiguity a permanent feature of protocols.
- **Adoption is path-dependent.** A format's success depends on tooling, defaults, and network effects
  as much as on technical merit. The programme cannot assume merit is sufficient.
- **Conformance suites are the practical definition of interoperability.** Without them, specifications
  are honoured in the breach.

*References are provisional; see [`../references/README.md`](../references/README.md).*

## What is open or contested

- Whether a *minimal core plus declared profiles* can avoid fragmentation, or whether profiles are
  fragmentation with better manners.
- Whether translation losses can be classified and declared (RQ-802) — a taxonomy of losses would be a
  genuine contribution even if RVR never ships.
- Whether a consumer can understand, at the point of use, what a translation lost. If losses are only
  legible to specialists, interoperability becomes a class privilege.
- Whether a neural component can be translated at all: a learned latent has no natural mapping to a legacy
  format, and "decode then re-encode" may be the only path — with the losses that implies.
- How to handle content whose meaning is carried by a specific implementation's quirks: emoji rendering,
  font substitution, audio loudness conventions, subtitle timing tolerances. These are not edge cases;
  they are most real-world content.
- Whether an extension must be *semantically inert* to unknown readers (forward compatibility) or may be
  safely ignorable. The choice determines whether old readers lose information silently.

## Tensions with other areas

| With | Tension |
|---|---|
| [Semantic representation](../semantic-representation/README.md) | Declaring translation losses requires a semantic model to say what was lost. |
| [Multimodal unification](../multimodal-unification/README.md) | If unification is only an envelope, interoperability is easy and the project is smaller. |
| [Model independence](../model-independence/README.md) | Legacy formats often require specific decoders; interoperation may force dependence. |
| [Human readability](../human-readability/README.md) | Translation tools that hide losses make users trust claims they cannot check. |

## Minimal experiments

1. **Loss taxonomy.** Take a small, diverse corpus (a document with layout, an image with colour
   profile, a video with subtitles, an audio file with loudness metadata). Translate into a candidate
   structure and back. Catalogue every loss with a category, and measure how much of each loss is
   detectable by a user. The taxonomy is the deliverable.
2. **Hostile extension test.** Define a minimal extension mechanism, then ask an independent contributor
   to add a feature that changes semantics for old readers. Measure whether conformance still holds.
   This is the practical test of P-12 and RQ-803.
3. **Minimum-surface probe.** Enumerate what a reader must implement to be useful on a set of real
   tasks. Find the smallest set that passes all of them. Compare with the size of a plausible "full"
   design. If the minimum is small, a layered architecture is viable.

## What a negative result would mean

If translation is unavoidably lossy for classes of information that matter, then RVR cannot subsume the
existing landscape; it can only coexist with it. That still permits a useful programme — a
representation for newly created content — but the framing must change, and the claim of universality
must be qualified.

If extension mechanisms cannot be governed without producing dialects, then the programme should
consider *not* being extensible in the usual sense — for example, by specifying a fixed core and
requiring new versions rather than extensions. That is a real design option, and it should be evaluated
rather than assumed away.

## Reading

See [`../references/README.md`](../references/README.md), sections *Normative formats* and *Systems and
standards design*.
