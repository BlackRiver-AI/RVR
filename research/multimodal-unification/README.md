# Multimodal Unification

> **Status:** framed, not investigated. No results.

## Scope

Whether text, images, audio, video, animation, three-dimensional content, structured data, and their
relations can share a representational substrate — not merely a container — and what such a substrate
would have to provide.

Unification may occur at several levels, and the programme treats them as competing hypotheses rather than
as a settled hierarchy:

- **relational** — modality-specific payloads, with first-class structure expressing what relates to what;
- **latent** — a joint representational space, learned or constructed, in which content from different
  modalities is expressed by comparable structure;
- **hybrid** — a shared substrate for structure and a modality-specific layer for physics.

This is the area where the programme's central claim is most likely to be wrong, and it is therefore the
area most in need of sharp negative results.

## Why it matters here

"One format, every modality" is either a structural claim or a marketing slogan. The difference is
whether the unification is at the level of *organisation* (what relates to what, what may be edited,
what is preserved) or only at the level of *packaging* (several conventional files in one envelope).

An envelope is easy and mostly worthless: it moves the fragmentation down one level. A substrate is hard,
and would have to provide capabilities that wrapping cannot. A latent substrate is harder still, because
it must be *specified and editable*, not merely trained.

## Questions

- [RQ-401](../QUESTIONS.md#rq-401) — shared substrate or shared container?
- [RQ-402](../QUESTIONS.md#rq-402) — first-class cross-modal relations.
- [RQ-403](../QUESTIONS.md#rq-403) — does unification reduce total system complexity?
- [RQ-404](../QUESTIONS.md#rq-404) — can a latent or non-relational substrate be specified and edited?

## What is established

- **Container formats already unify packaging.** ISO base media formats carry many codecs in one
  structure; office document formats bundle many media types. Neither unifies representation.
- **Cross-modal metadata standards exist** and are widely used, generally as sidecar or embedded
  metadata with its own addressing scheme. Their practical weakness is referential integrity under
  editing.
- **Modalities differ in their physics.** Sampling, quantisation, and perceptual structure differ
  fundamentally between a waveform, a raster, and a character sequence. Any claim of a shared substrate
  must say what is shared and what is not.
- **Multimodal models learn joint representations**, which demonstrates that a *learned* common space
  exists. It does not demonstrate that a *specifiable* common space exists — the distinction is the
  whole difficulty.

*References are provisional; see [`../references/README.md`](../references/README.md).*

## What is open or contested

- Whether any substrate — relational, latent, or hybrid — can be specified, edited, and standardised.
  H-04 bets that a deeper level is achievable; the relational level is the easiest to specify and may be
  the least powerful.
- Whether relational structure is genuinely modality-independent, or whether "relation" means something
  incommensurable in each modality.
- Whether first-class relations actually beat sidecar metadata at scale (H-07). Intuition says yes;
  intuition is not evidence.
- Whether a learned latent space can be made *self-describing* enough to be edited and standardised, or
  whether standardisation always forces a return to explicit symbols (RQ-404).
- Whether unification reduces or increases total complexity once tooling, expertise, and failure modes
  are counted (RQ-403). A universal format that every tool must implement badly is a net loss.
- What "compose" means across modalities: can an image region become an operand in an audio edit? If
  not, the substrate is thinner than the slogan suggests.

## Tensions with other areas

| With | Tension |
|---|---|
| [Semantic representation](../semantic-representation/README.md) | Relations require a vocabulary of relations, which reintroduces ontology questions. |
| [Information theory](../information-theory/README.md) | A shared substrate must not impose a shared distortion measure that fits no modality. |
| [Interoperability](../interoperability/README.md) | Unification must interoperate with formats that were never designed to be decomposed. |
| [Human readability](../human-readability/README.md) | A unified structure legible across modalities may be legible in none. |

## Minimal experiments

1. **Wrap versus substrate.** Build two encodings of the same small multimodal corpus: an envelope
   (native formats plus a manifest) and a relational structure with native payloads. Implement three
   operations: locate all content referring to entity X, replace an image region without touching the
   caption, and re-time a soundtrack against an edited video segment. Measure whether the relational
   encoding provides capability the envelope cannot, and at what cost.
2. **Relation cost scaling.** For 1, 2, 3, and 4 modalities, measure the cost and integrity of relations
   under first-class representation versus sidecar metadata, with edits applied between measurements
   (H-07).
3. **Cross-modal composition probe.** Attempt to define a small set of operations that are meaningful in
   at least three modalities (cut, replace, align, annotate, constrain). Document where the definitions
   diverge. Divergence is itself the result.
4. **Latent substrate probe.** Take a small pretrained multimodal model, extract a joint embedding for a
   handful of paired samples, and attempt four operations on it: locate, edit, reconstruct, and explain
   the edit. Measure which operations succeed. This does not test a format; it tests whether the level of
   unification assumed by H-04 and RQ-404 is even addressable with current tools.

## What a negative result would mean

If the only defensible unification is an envelope, then RVR's ambition must be restated: it would be a
*structured interchange* rather than a universal language, and the phrase "one format, every modality"
would have to be qualified publicly. That is a significant retreat, and it would need to be made
explicitly rather than quietly.

If relations cannot be made first-class at acceptable cost, the programme loses its strongest
differentiator against existing container formats, and the case for a new representation weakens
considerably.

If a latent substrate proves uneditable or unstandardisable, unification falls back to structure over
modality-specific payloads — a weaker but still coherent position, which the programme would have to state
as the result rather than as the plan.

## Reading

See [`../references/README.md`](../references/README.md), sections *Semantics and knowledge
representation* and *Normative formats*.
