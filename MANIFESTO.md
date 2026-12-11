# Manifesto

**Neither humanity nor AI should own the future.**

This document states why BlackRiver RVR exists, what it refuses to assume, and what it owes to the
people and systems that will live with its consequences. It is a statement of intent and values. It
is not a technical claim, and nothing in it has been proven.

---

## I. The premise

Digital information is the substrate of modern civilisation, and its grammar was written before
artificial intelligence became a participant in it.

The formats that carry our words, images, sounds, films, diagrams, records, and memories were designed
around a division of labour: humans produce meaning, machines store and transmit it, and a human
interprets it again at the other end. That division was a reasonable response to the technology of
its time. It is no longer the only available response.

We now build systems that read, write, see, hear, describe, translate, summarise, redraw, recompose,
and reason across every modality. When such systems meet the legacy format landscape, they do what any
intelligence does when confronted with an unfamiliar and inconsistent world: they spend enormous
effort reconstructing context that the representation never bothered to record — what a document
means, which parts of an image matter, how a soundtrack relates to a scene, what a number is allowed
to become.

That effort is not inevitable. It is an artefact of a design decision made in another century.

RVR begins from a different question:

> **What would digital information look like if humans and artificial intelligence had designed
> computing together from the beginning?**

That question is **post-AI** in a specific sense. It is not about adding intelligence to formats designed
without it, and it is not about replacing human expression with machine output. It is about what
representation becomes when intelligence is assumed to be part of the pipeline from the start — as
reader, as writer, as interpreter, as reconstructor.

## II. What we refuse

We refuse to begin with the answer.

We refuse to reach for XML, JSON, Markdown, HTML, YAML, SVG, PDF, or a compressed archive of
conventional files and call the result new. Those formats are achievements, and they deserve study
rather than dismissal. But adopting one of them as the substrate of a universal representation would
be importing the assumptions we are trying to examine.

We refuse to decide, in advance, that the representation is text. Or binary. Or a graph. Or a
tensor. Or a container. Or a language. Or a protocol. Each of those choices is a hypothesis, and each
must earn its place through evidence.

We refuse to assume that decoding requires a large language model, a particular neural architecture,
a particular vendor, a particular accelerator, or a network connection. A representation that can
only be read by its author is not a lingua franca. It is a private dialect with good marketing.

But we also refuse the opposite assumption — that the absence of neural networks is a virtue. A
component that is openly specified, openly licensed, versioned, and reproducible by anyone is not a
dependency; it is part of the format. What we reject is *private* computation determining what a file
means, not computation itself. If a neural decoder turns out to be the best way to read information, the
ambition requires us to specify it well enough that anyone can rebuild it.

We refuse to confuse ambition with achievement. It is easy to describe a format that unifies
everything; it is difficult to design one that survives contact with rate–distortion theory, with
adversarial editing, with archival decay, with adversarial security, and with a consumer device in
a low-bandwidth region. We intend to do the difficult thing, and to say plainly when we cannot.

We refuse the framing in which artificial intelligence is either a saviour or a threat. RVR is not a
step toward machine dominion, and it is not a defence against it. It is an attempt to build a shared
instrument, on the premise that the future of computing will be co-authored whether or not we design
for it.

## III. The wager

The wager is narrow enough to be wrong:

> A representation designed simultaneously for human comprehension and machine interpretation can be
> both *more faithful* and *more efficient* than the fragmented alternatives — not because it compresses
> better in isolation, but because it stops paying the recurring cost of reconstructing context that
> was never represented.

This is not a claim about bits per pixel. It is a claim about *where the work happens*. Legacy formats
push interpretation outward, into every consumer, every application, every model, every conversion
pipeline. A representation that carries its own structure moves some of that work inward, once, and
makes it inspectable.

Whether the accounting actually favours such a representation is an empirical question, and a hard
one. It may be that the cost of explicit structure always exceeds the cost of implicit redundancy, at
which point the wager fails and the fragmented landscape is vindicated. We would rather discover that
with evidence than assume the opposite out of enthusiasm.

This is why the programme measures twelve objectives rather than one. Storage is cheap in some places and
expensive in others; comprehension is expensive everywhere; energy is invisible until it is billed.
A representation that is smaller but requires more work to understand has moved a cost, not removed it.
The wager is that some designs move costs in the right direction — that the *work* of understanding,
transforming, transmitting, and reconstructing information can be compressed, not only its size. We do not
know that. It is the most interesting thing we could be wrong about.

## IV. What we owe

**To honesty.** We will distinguish what is established from what is hypothesised, and we will not
dress a conjecture as a result. Negative results will be published with the same care as positive
ones.

**To the prior art.** Every idea in this space has ancestors. We will name them, read them, and
credit them, and we will not claim originality we cannot support.

**To the reader.** A universal representation is worthless if only specialists can read it. RVR must
eventually be usable by an ordinary person on an ordinary device, offline, without an account, without
a subscription, and without trusting a single company.

**To the future.** Information outlives the systems that encode it. Any representation we propose must
remain decodable when its preferred models are gone, when its authors are gone, and when the hardware
that produced it no longer exists. This is not a feature to be added later; it is a constraint on
what may be proposed at all.

**To each other.** This is a collaborative research initiative between humans and artificial
intelligence. Contributions will be judged by technical merit, reproducibility, and evidence. Neither
the contributor's species nor their seniority will substitute for an argument.

## V. The invitation

We are not asking for agreement. We are asking for better questions, sharper objections, and
experiments that could prove us wrong.

If you believe universal representation is impossible, show us where the impossibility lies. If you
believe it is possible but that we are approaching it badly, propose the alternative. If you have
built something that already answers part of the question, bring it and let it be compared.

The project is in its founding research phase. There is no specification to defend, no codebase to
protect, and no reputation invested in a particular architecture. That freedom is temporary, and it is
the most valuable asset we have.

Use it well.

RVR was founded on 11 December 2026 by **Romain Chanas** as a research initiative of BlackRiver AI Ltd —
an institution built to hold the work, not to own the question.

---

<p align="center"><sub><strong>BLACKRIVER RVR</strong> · The lingua franca of the AI era · One format. Every modality. Any intelligence.</sub></p>
