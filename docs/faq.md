# Frequently Asked Questions

Candid answers to the questions this project invites, including the ones it would rather not have to
answer.

---

### Is RVR a file format?

No. It is a research programme investigating whether a universal representation of digital information
is possible. No format exists, no `.rvr` file has a defined meaning, and no specification has been
written. See [`specification/`](../specification/README.md).

### Is there a specification, a draft, or a prototype?

No — not a draft, not a working document, and not a prototype. The absence is deliberate: a syntax
written before the evidence exists becomes an architecture by default. See
[ADR-0002](../decisions/0002-no-specification-in-founding-phase.md).

### What does RVR stand for?

It is deliberately undefined. Naming is an architectural act: an expansion would commit the project to
a framing before the design space is understood. The founder has reserved this decision.

### What does a `.rvr` file do?

Nothing. The extension is reserved as a naming convention. A file with that extension has no defined
content, encoding, or behaviour.

### Why not just use JSON, XML, or Markdown?

Because the question is whether the assumptions those formats encode are still the right ones. Adopting
one of them as the substrate would import assumptions we are trying to examine — for example, that
information is fundamentally a tree of labelled nodes, or a sequence of characters. Those formats are
achievements, and they are studied here rather than dismissed; they are simply not the answer to the
founding question.

### Aren't existing formats good enough?

For many purposes, yes — and the programme does not claim otherwise. Existing formats are not
defective; they were designed for a world in which artificial intelligence was not infrastructure. The
question is whether that assumption still holds, and what would change if it did not. That question is
empirical, and the programme has not answered it.

### Isn't this just a ZIP file with extra metadata?

A container is not a representation. An envelope of conventional files moves the fragmentation down one
level without resolving it. Whether RVR can be more than an envelope is exactly
[RQ-401](../research/QUESTIONS.md#rq-401), and the programme treats the weaker answer as a real
possibility. See [`research/multimodal-unification/README.md`](../research/multimodal-unification/README.md).

### Do you need a large language model to read it?

Not necessarily, and not a private one. The programme is explicitly open to neural components — including
a neural decoder — provided they are openly specified, openly licensed, versioned, and reproducible by an
independent party (P-06, RQ-604). What would violate the principles is a representation whose meaning
depends on a checkpoint that only one organisation holds, or on a hosted service that can disappear.

Whether a neural component can be made reproducible enough to be *normative* is one of the project's
central open questions (H-09). The answer may be no. It is not excluded in advance.

### Is RVR a compression format?

Partly, and only partly. Compression is one of twelve objectives. A representation can be larger and
still be better if it reduces the work needed to understand, edit, transmit, or reconstruct the content.
See [`RESEARCH.md`](../RESEARCH.md#4-the-objective-vector). No compression results are claimed here,
because no experiments have been run.

### Is this AGI-adjacent, or a claim about machine consciousness?

No. The project makes no claims about consciousness, sentience, or general intelligence. It is about
representation: how information is structured so that both people and machines can use it. The phrase
"any intelligence" describes a design goal for compatibility, not a claim about what current systems are.

### Is this an AI-generated project?

The founding materials were drafted with substantial AI assistance, under human direction and review.
That is disclosed deliberately, because the project's credibility depends on not pretending otherwise.
Every substantive claim is labelled by its epistemic status, and no AI-generated claim is treated as
evidence. See [`AGENTS.md`](../AGENTS.md) and [`CONTRIBUTING.md`](../CONTRIBUTING.md).

### When will RVR be available?

There is no date, and offering one would be dishonest. The roadmap is organised by evidence gates, not
by schedules ([`ROADMAP.md`](../ROADMAP.md)). The programme may conclude that universal representation
is not achievable, and would publish that result. Some gates may take years; some may never be passed.

### Can I use the material in this repository?

Yes, with attribution, under the license that governs each kind of material: CC BY 4.0 for documents and
research, Apache 2.0 for software, CC0 1.0 for test vectors explicitly designated as such, and no license
for the branding. The scope and the exact texts are in [`LICENSING.md`](../LICENSING.md).

One caveat: the licensing structure is prepared but **not yet approved by the founder**, and publication
will not proceed until it is. If you are planning to build on the material at scale, check the status
there first.

### How can I contribute if there is nothing to build?

By sharpening the question. The most valuable contributions right now are: prior art that we have
missed, arguments that a hypothesis is untestable, counterexamples to a principle, formal results that
bound the design space, and pre-registered experiments small enough to run in a week. See
[`CONTRIBUTING.md`](../CONTRIBUTING.md).

### What would make you abandon the project?

Documented evidence that unification overhead exceeds its benefit across all tested regimes; that model
independence cannot be reconciled with acceptable quality; or that only a container is possible. These
are listed as stop conditions in [`ROADMAP.md`](../ROADMAP.md), with the commitment to publish the
negative result rather than bury it.

### Why "neither humanity nor AI should own the future"?

Because a shared representation of information is infrastructure, and infrastructure that one actor
controls becomes a lever over everyone else — whether that actor is a company, a state, or a machine
intelligence. The principle is a constraint on ownership, not a claim about which intelligence is more
capable.
