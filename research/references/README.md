# Prior Art and Reading

This directory will hold the programme's bibliography. It currently holds a **provisional reading list
and a citation policy** — not a verified bibliography.

## Citation policy

1. **Cite primary sources.** Cite the specification, the paper, or the standard itself, not a blog post
   describing it.
2. **Verify before use.** A reference is verified when the author, title, venue, year, and (where
   applicable) identifier have been checked against the primary source. Until then it carries
   `verification pending`.
3. **No citation by reputation.** "Widely known" is not a source. If a claim needs support, it needs a
   reference that can be opened.
4. **Distinguish result from interpretation.** When citing work, state what the source establishes and
   separately what we take it to imply. Do not attribute our conclusions to their authors.
5. **No fabricated or reconstructed references.** If a reference cannot be verified, it is removed
   rather than approximated. A plausible-looking citation with the wrong year is a form of fabrication.
6. **Respect licences.** Store only references and short quotations. Do not vendor papers or datasets
   whose licences prohibit it.

## Status vocabulary

| Status | Meaning |
|---|---|
| `verified` | Checked against the primary source, with a stable identifier recorded |
| `verification pending` | Believed correct; not yet checked against the primary source |
| `disputed` | Existence or details contested; do not cite until resolved |

**All entries below are `verification pending`.** They are listed because they are relevant starting
points, not because the programme has validated them.

## Provisional reading list

Grouped by area. This list is deliberately conservative: canonical works and normative specifications
whose existence is not in question, with details still to be confirmed.

### Information theory and complexity

- Shannon, C. E. — *A Mathematical Theory of Communication* (1948).
- Shannon, C. E. — *Coding Theorems for a Discrete Source with a Fidelity Criterion* (1959).
- Kolmogorov, A. N. — *Three Approaches to the Quantitative Definition of Information* (1965).
- Solomonoff, R. J. — *A Formal Theory of Inductive Inference* (1964).
- Rissanen, J. — *Modeling by Shortest Data Description* (1978).
- Cover, T. M. & Thomas, J. A. — *Elements of Information Theory* (textbook).
- Li, M. & Vitányi, P. — *An Introduction to Kolmogorov Complexity and Its Applications* (textbook).

### Learned compression

- Ballé, J., Laparra, V., Simoncelli, E. P. — *End-to-end Optimized Image Compression* (2017).
- Theis, L., Shi, W., Cunningham, A., Huszár, F. — *Lossy Image Compression with Compressive
  Autoencoders* (2017).
- Toderici, G. et al. — *Full Resolution Image Compression with Recurrent Neural Networks* (2017).
- Mentzer, F. et al. — *High-Fidelity Generative Image Compression* (2020).

### Normative formats (for critical study, not as templates)

- ITU-T T.81 / ISO/IEC 10918 — JPEG.
- ISO/IEC 15948 — PNG (also published as an IETF RFC).
- W3C — *Scalable Vector Graphics* specifications.
- ISO 32000 — PDF.
- ISO/IEC 14496-12 — ISO Base Media File Format (the container underlying MP4).
- ISO/IEC 11172-3 — MPEG-1 Audio Layer III (MP3).
- CompuServe — *GIF Graphics Interchange Format* specification.
- ISO/IEC 18181 — JPEG XL.
- AOMedia — *AV1 Bitstream and Decoding Process Specification*.
- ISO/IEC 23008-12 — HEIF.

### Standardised neural components

- ISO/IEC 15938-17 — *Compression of neural networks for multimedia content description and analysis*
  (MPEG NNR). Evidence that a neural artefact can be standardised and transmitted; it does not address
  open-domain representation.
- ONNX — an open specification for exchanging neural network models. Relevant to portability and
  long-term access, not to representation design directly.

*These are starting points for the question "what makes a neural component normative?", not answers.*

### Semantics and knowledge representation

- Gruber, T. R. — *A Translation Approach to Portable Ontology Specifications* (1993).
- Berners-Lee, T., Hendler, J., Lassila, O. — *The Semantic Web* (2001).
- W3C — RDF and OWL recommendations.

### Systems and standards design

- Saltzer, J. H., Reed, D. P., Clark, D. D. — *End-to-End Arguments in System Design* (1984).
- Fielding, R. T. — *Architectural Styles and the Design of Network-based Software Architectures*
  (2000).
- IETF RFC 1122 — the robustness principle ("be conservative in what you send, liberal in what you
  accept"), relevant to extension design and to its failure modes.
- ISO/IEC Directives — procedures for standards development.

## How entries are added

A pull request adds an entry with:

- full reference, including identifier where one exists;
- area(s) it is relevant to;
- one sentence stating what the source establishes;
- verification status.

Entries marked `verified` must include the identifier (DOI, RFC number, ISO number, or stable URL) that
was checked.

## A note on what is missing

The list above under-represents at least four bodies of work that the programme will need: multimedia
content description and annotation standards, digital preservation practice, human factors research on
document editing, and the economics and history of format fragmentation. These omissions are known and
will be addressed in Phase 1; they are recorded here so that the gap is not mistaken for a judgement
about relevance.
