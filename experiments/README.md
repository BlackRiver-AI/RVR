# Experiments

Experiments are the only route by which a hypothesis becomes a finding. They are **pre-registered**,
**reproducible**, and **reported whether or not they succeed**.

## Register

No experiments have been registered yet.

| ID | Title | Hypothesis | Status | Record |
|---|---|---|---|---|
| — | — | — | — | — |

*Status: `registered` · `running` · `complete` · `abandoned` (with reason) · `inconclusive`.*

## Process

1. **Propose.** Open a discussion or proposal that motivates the experiment, if you want feedback. This
   step is optional; it exists for conversation, not for permission.
2. **Register.** Copy [`TEMPLATE.md`](TEMPLATE.md) to `EXP-NNNN-short-slug.md` and fill in the
   pre-registration sections. Open a pull request. The record is merged **before** results exist.
3. **Run.** Follow the registered procedure. Any deviation is recorded as an amendment, with a reason,
   in a later commit — never by editing the original registration.
4. **Report.** Add the results sections. State what was observed, what it means, and what it does not
   mean. Publish artefacts (code, data, outputs) with checksums.
5. **Review.** Where a reviewer is available, they attempt to falsify the interpretation. A finding with
   only self-review is labelled `preliminary`.
6. **Record the finding.** If the result bears on a hypothesis, update
   [`../research/HYPOTHESES.md`](../research/HYPOTHESES.md) with the outcome and its scope. Link the
   experiment.

Registration is a **public record, not a permission**. Nobody approves your experiment; you are making it
reproducible and preventing the metric from being chosen after the fact.

## Rules

- **No results without registration.** A finding whose procedure was not registered in advance is
  labelled `exploratory` and may not be cited in support of a proposal until replicated.
- **No silent metric changes.** Metrics are fixed at registration. Post-hoc metrics are reported
  separately and labelled.
- **No baseline substitution.** The registered baseline is the baseline. A weaker baseline added later
  does not replace it.
- **Report every objective measured, including the ones that got worse.** An experiment that measures
  only size has measured one twelfth of the question.
- **Negative results are published.** An experiment that fails is complete, not abandoned. `abandoned`
  is reserved for experiments stopped for external reasons.
- **Artefacts or it did not happen.** Code, data, and outputs must be available to a third party, or the
  result is unreproducible by definition.
- **Human subjects.** Any study involving people requires a stated recruitment method, informed consent
  where appropriate, and a data-handling statement.

## Minimal experiment conventions

The programme favours experiments that are small enough to be completed by one contributor in days,
and sharp enough that a result changes a decision. A useful test: *if this experiment returned either
answer, would anything in the programme change?* If not, it is not worth running.

## Repository layout

Experiment records live flat in this directory as `EXP-NNNN-slug.md`. Artefacts that are small enough
(e.g. a few pages of code, a JSON result table) live in `EXP-NNNN-slug/`. Larger artefacts are archived
externally with a persistent identifier and a recorded checksum, linked from the record.
