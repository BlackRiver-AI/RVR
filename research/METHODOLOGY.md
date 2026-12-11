# Methodology

RVR is a research programme, and research programme claims are only as good as the method behind them.
This document defines the minimum standard for any empirical or formal claim made under the RVR name.

It is deliberately strict. A project that says "AI-native" and offers no method is indistinguishable
from marketing, and the purpose of this programme is to be distinguishable.

---

## 1. The claim ladder

Every statement has an epistemic status, defined in [`../docs/epistemic-model.md`](../docs/epistemic-model.md).
The ladder is:

```
principle → question → hypothesis → experiment → finding → proposal → decision → specification
```

Two rules govern movement:

1. **No skipping.** A specification cannot cite a proposal that has no accepted decision; a proposal
   cannot cite a finding that has no experiment record; a finding cannot exist without a
   pre-registered experiment.
2. **No silent revision.** If an experiment contradicts its hypothesis, the hypothesis is amended in
   public, with the contradicting evidence retained.

## 2. Pre-registration

Before running an experiment, open a pull request adding a record to [`../experiments/`](../experiments/README.md)
using [`../experiments/TEMPLATE.md`](../experiments/TEMPLATE.md). The record must state, in advance:

- the hypothesis under test, by ID;
- the exact procedure, including any data-dependent choices already made;
- the baselines, and why they are strong;
- the metrics and how they are computed;
- the decision rule: what outcome counts as support, refutation, or inconclusive;
- the artefacts that will be published.

The registration is merged before results are produced. Results are added in a later commit. If the
procedure changes after registration, the change is recorded as an amendment with a reason — never
edited into the original.

**Why this matters here.** This field is full of results that were produced after the metric was chosen
to make them look good. Pre-registration is the cheapest available defence.

Registration is a **record, not a permission**. You are not asking anyone to approve your work; you are
making it reproducible and preventing yourself — with the best intentions — from choosing the metric after
seeing the result. No external approval is required to run exploratory work, and nothing here should be
read as one.

## 2a. Reporting the objective vector

An experiment that reports only size has measured one twelfth of the question. Every empirical report must
state, for the objectives it measured:

| Requirement | Why |
|---|---|
| Which of the twelve objectives were measured ([`../RESEARCH.md`](../RESEARCH.md#4-the-objective-vector)) | Prevents a single-number claim from masquerading as efficiency |
| Which objectives were **not** measured, and why | Absence is a result about the scope |
| Encode cost as well as decode cost | A format that is cheap to read and expensive to write has moved the cost |
| Energy, where measurable, with the method stated | Battery and grid cost are real, and invisible otherwise |
| Device class and versions | A decode budget without a device is not a measurement |
| The weighting, if any objective was aggregated | Aggregation is a value judgement and must be visible |

Where a quantity cannot be measured honestly, say so. "We did not measure energy because the measurement
environment was not controlled" is a legitimate entry; silence is not.

## 3. Baselines

Every comparative claim must name a baseline that a sceptical reader would accept as strong. For this
programme, at minimum:

| Claim type | Minimum baseline |
|---|---|
| Storage efficiency | A widely deployed format for the same content, at matched fidelity, plus a generic compressor applied to an honest structural encoding |
| Token efficiency | The same content in a conventional textual form, measured with a stated tokenizer |
| Editing locality | Byte- or block-level editing in a comparable format |
| Cross-modal capability | Sidecar metadata / a document with attachments |
| Decode cost | A measured decode budget on a stated device class |
| Archival integrity | Decoding from the specification and deposited artefacts alone, with all original tooling removed |
| Reproducibility of a neural component | An independent reimplementation built from the specification only, with no shared code or weights |

"Compared to nothing" is not a baseline. "Compared to a deliberately weak encoding of our own design"
is not a baseline either, and will be rejected at review.

## 4. Metrics

**A metric is a claim.** Choosing one is a theoretical act, and must be defended.

- Metrics must be defined precisely enough to be reimplemented from the description.
- Learned or human-judgement metrics must report their variance and their sensitivity to the model or
  rater population.
- Composite scores must publish their components. A single "quality" number that hides its inputs is
  not acceptable evidence.
- Any metric normalised by a reference implementation must state the version and configuration of that
  reference.
- Token counts must name the tokenizer and version, because tokenizers change.

Where no adequate metric exists, the experiment must say so and treat metric development as a separate,
documented step.

## 5. Statistics and uncertainty

- Report distributions, not only means. Report sample sizes.
- Pre-register the analysis; label any post-hoc analysis as such.
- Do not report a difference without an interval or a test appropriate to the design.
- Treat small-n human studies as exploratory unless powered for a stated effect.
- Report negative and null results with the same prominence as positive ones.

No significance claims will be made without a stated test and a stated hypothesis. "Visually better" is
an observation, not a result.

## 6. Reproducibility

Every experiment must be reproducible by a competent third party from the record alone. That means:

- code, pinned dependencies, and exact commands;
- data, or a documented, lawful procedure for obtaining it;
- random seeds and hardware description where determinism is claimed;
- expected runtime and resource envelope;
- a statement of what could not be reproduced and why.

Artefacts too large for the repository are archived externally with a persistent identifier and a
recorded checksum. A link that may rot is not an archive.

## 7. Evaluation with humans and models

RVR is about human and machine comprehension, so both are evaluation instruments — and both are
biased.

**Human evaluation.** Requires a stated population, recruitment method, task definition, and
instructions. Raters must not know the hypothesis under test where blinding is possible. Report
disagreement, not just agreement.

**Model evaluation.** Requires naming the model and version, the prompt or protocol, the decoding
settings, and the number of samples. A single model's judgement is one instrument, not a ground truth.
Cross-model evaluation is the default; single-model evaluation must be justified.

**Parity.** Human and machine judgements are held to the same evidentiary standard: neither is
authoritative because of its nature. Where they disagree, the disagreement is a finding.

## 8. Adversarial review

Before a finding is promoted, at least one reviewer attempts to falsify it. Reviewers are asked
specifically to look for:

- a baseline that would erase the effect;
- a confound in the data or the procedure;
- a metric that rewards the artefact rather than the property;
- an interpretation that overreaches the measurement;
- a reproduction that fails under a small perturbation.

A finding that has not survived an adversarial pass is labelled `preliminary`.

## 9. Negative results

A negative result is a first-class outcome. It must state:

- what was tested;
- what was observed;
- what hypothesis or design option it eliminates;
- what remains possible.

Negative results are indexed in the experiment register and cited in the relevant area notes. They are
not omitted from the roadmap's assessment, and they are not rephrased as "future work".

## 10. Data ethics

- Use data that is lawfully obtained and licensed for the stated purpose.
- Do not use personal or sensitive data without a documented basis and, where required, consent.
- Describe provenance, including any synthetic or model-generated components.
- Do not construct evaluation sets from material that a candidate system was trained on, unless that
  contamination is measured and reported.
- Respect the licence of every corpus used, including for derivative artefacts.

## 11. Publication

Findings are published in this repository as experiment records and, where substantial, as standalone
reports. Preprints are welcome but are not evidence until reviewed. A claim that appears only in a
slide deck does not exist for the purposes of the claim ladder.

## 12. What this method does not solve

Honesty requires acknowledging the limits of the method itself:

- Pre-registration does not prevent a badly chosen question.
- Adversarial review does not guarantee that the reviewer understands the domain.
- Reproducibility does not guarantee that the result matters.
- Cross-model evaluation does not remove model bias; it distributes it.
- No protocol in this document can establish that a representation "understands" anything.

The method reduces the space of self-deception. It does not eliminate it.
