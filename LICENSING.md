# Licensing

RVR uses **three licenses**, each matched to the kind of material it governs. This document defines the
scope of each, records the exact texts, and states what remains undecided.

> **Status: approved.** The structure below was approved by **Romain Chanas**, founder of BlackRiver AI
> and creator of the RVR research initiative, on **11 December 2026**, for the public launch of the
> repository. It is recorded as [ADR-0003](decisions/0003-three-license-structure.md). Licensing remains a
> foundational decision ([`GOVERNANCE.md`](GOVERNANCE.md)), so any future change requires the same
> authority.

## Approval record

| Field | Value |
|---|---|
| Approved by | Romain Chanas, founder of BlackRiver AI |
| Date | 11 December 2026 |
| Instrument | Apache License 2.0 (software); CC BY 4.0 (documentation); CC0 1.0 (designated test vectors); branding excluded |
| Scope | The repository as published, and all material added under these terms thereafter |
| Recorded in | [ADR-0003](decisions/0003-three-license-structure.md) |

---

## 1. Scope

| Material | Path(s) | License |
|---|---|---|
| Software, scripts, tooling, and any future reference implementation | `scripts/`, any future `src/`, `tools/`, `experiments/**/code/` | **Apache License 2.0** |
| Documentation, research notes, proposals, specifications, and reports | `*.md`, `docs/`, `research/`, `proposals/`, `experiments/**/*.md`, `decisions/`, `specification/` | **Creative Commons Attribution 4.0 International (CC BY 4.0)** |
| Original test vectors and conformance data explicitly designated for unrestricted reuse | any directory carrying a `CC0-1.0.txt` notice; none exist today | **CC0 1.0 Universal** |
| Branding: name, wordmark, mark, banners, identity files | `assets/branding/` and the names "BlackRiver", "RVR", "BlackRiver RVR" | **Not licensed** — see §5 |
| Third-party material | any file carrying its own notice | **Its own license** — see §6 |

Where a file is ambiguous, the more specific notice inside the file governs. Where no notice exists and
the path falls outside the table, the material is documentation and falls under CC BY 4.0.

**Why this split.** Code needs a patent grant and permissive redistribution to be adopted by
implementers. Prose needs attribution but not the machinery of patent grants, and CC BY 4.0 is the
standard instrument for scholarly and reference text. Test data must be reusable without any legal
friction at all, or conformance testing becomes a licensing problem. A single license cannot serve all
three without either over-restricting prose or under-protecting implementers.

**Why not a copyleft license.** RVR aims to become an interoperable standard. A copyleft license on the
specification text or its reference code would discourage the independent, competing implementations
that interoperability requires, and would make adoption by standards bodies and vendors harder. This is
a deliberate choice, not an oversight.

---

## 2. Official texts and verification

The full texts are vendored unmodified in [`LICENSES/`](LICENSES/). Each was retrieved from the
publisher's canonical location and cross-checked.

| License | File | Bytes | SHA-256 | Canonical source | Retrieved |
|---|---|---|---|---|---|
| Apache License 2.0 | [`LICENSES/Apache-2.0.txt`](LICENSES/Apache-2.0.txt) (identical: [`LICENSE`](LICENSE) at root) | 11,358 | `cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30` | `https://www.apache.org/licenses/LICENSE-2.0.txt` | 2026-12-11 |
| CC BY 4.0 | [`LICENSES/CC-BY-4.0.txt`](LICENSES/CC-BY-4.0.txt) | 18,657 | `9ba9550ad48438d0836ddab3da480b3b69ffa0aac7b7878b5a0039e7ab429411` | `https://creativecommons.org/licenses/by/4.0/legalcode.txt` | 2026-12-11 |
| CC0 1.0 | [`LICENSES/CC0-1.0.txt`](LICENSES/CC0-1.0.txt) | 7,048 | `a2010f343487d3f7618affe54f789f5487602331c0a8d03f49e9a7c547cf0499` | `https://creativecommons.org/publicdomain/zero/1.0/legalcode.txt` | 2026-12-11 |

The Apache 2.0 and CC0 1.0 texts were additionally compared byte-for-byte against the copies shipped in
`/usr/share/common-licenses/` on the machine used to prepare this repository, and found identical. The
SHA-256 digests are recorded so that any future change to these files is detectable.

The root [`LICENSE`](LICENSE) contains the Apache License 2.0 because that is the license under which
software and implementations are expected to be reused, and because hosting platforms surface a root
license file. It does not override the CC BY 4.0 scope for prose, which is defined in §1 and in the
notice below.

### Notice to be read with the texts

> Copyright 2026 BlackRiver AI Ltd.
>
> Documentation, research notes, proposals, decisions, and specification text in this repository are
> licensed under the Creative Commons Attribution 4.0 International License (CC BY 4.0). Software,
> scripts, and reference implementations are licensed under the Apache License, Version 2.0. Original
> test vectors explicitly marked as such are dedicated to the public domain under CC0 1.0. The
> trademarks, names, wordmark, and visual identity are not licensed under any of these instruments.
>
> See [`LICENSING.md`](LICENSING.md) for the full scope.

---

## 3. Contributions

Contributions are accepted under a **Developer Certificate of Origin (DCO) 1.1** sign-off
(`git commit -s`), and are licensed to the project under the license that governs the file being
changed. This is the common "inbound = outbound" arrangement: you keep your copyright, and you grant
everyone the same rights the project grants.

- Do not submit material you do not have the right to submit.
- If your contribution includes third-party material, state its license and provenance in the pull
  request.
- If a contribution is made on behalf of an employer, the sign-off asserts that you are authorised to
  do so.
- There is no Contributor License Agreement and no copyright assignment. The project does not need one
  to publish under these licenses, and asking for one would undermine the neutrality claim in
  [`GOVERNANCE.md`](GOVERNANCE.md).

A DCO sign-off is an **attestation**, not a cryptographic signature. It records that the contributor has
the right to submit the contribution; it does not verify their identity and does not produce GitHub's
"Verified" badge. Commits show as unverified unless a signing key is configured, and the absence of that
badge says nothing about the validity of the contribution.

Prior to this licensing structure, the repository was published without a license. All material in the
founding commit was authored for BlackRiver AI Ltd; the founder should confirm that this structure
applies to it. No third-party contributions predate this document.

---

## 4. Attribution expectations

CC BY 4.0 requires attribution. For practical purposes:

- Cite the repository and, where relevant, the specific document, question, or experiment identifier.
- Do not imply endorsement by BlackRiver AI or by the RVR initiative.
- Do not present modified text as the official position of the initiative.
- If you build on a hypothesis or a negative result, cite it — including when you disagree with it.

A `CITATION.cff` file is provided for machine-readable citation.

---

## 5. Branding and trademark

The visual identity in [`assets/branding/`](assets/branding/README.md) — the convergence mark, the
wordmark, the banners, and the lockups — is **not** covered by CC BY 4.0 or Apache 2.0.

- You may reproduce the identity to refer factually to the project (for example, in an article, a
  conference slide, or a repository that cites RVR).
- You may not use it to imply endorsement, to brand a derivative product, or to present a modified
  repository as official.
- The names "BlackRiver", "BlackRiver AI", "RVR", and "BlackRiver RVR" are asserted as marks of
  BlackRiver AI Ltd. Registration status and a formal trademark policy are undecided (see §7).
- Any future conformance mark requires a policy that is itself a founder decision. No conformance mark
  exists today.

---

## 6. Third-party materials

The repository currently vendors no third-party content other than the three license texts in
`LICENSES/` (Apache 2.0 and CC0 1.0 are public-domain-equivalent or permissive; CC BY 4.0 permits
verbatim redistribution with attribution, which §2 provides).

Any future vendored material must:

1. carry its license and provenance in a `NOTICE` or alongside the file;
2. be compatible with the license of the directory it enters;
3. not impose obligations on the rest of the repository that its own license cannot support.

The reading list in [`research/references/README.md`](research/references/README.md) contains references
only — no copied text — and is deliberately unverified pending bibliographic checking.

---

## 7. Undecided, and deliberately so

| Item | Status | Why it is not decided here |
|---|---|---|
| Founder approval of this structure | **Approved 2026-12-11** | See the approval record above. |
| Trademark registration and naming policy | **Open** (G-5) | Requires a filing decision and budget. |
| Patent policy for future contributions and for the standard | **Open** (G-6) | Apache 2.0 grants patents for code; a specification-wide commitment is a separate instrument. |
| License of a future *formal specification* | **Open** | Intent: royalty-free implementation, permissive text, explicit patent position. The instrument is chosen at review point D, with the governance body, not now. |
| Conformance and certification mark | **Open** | Cannot exist before a specification. |
| Whether to adopt CC BY-SA for future derivative specifications | **Open** | ShareAlike would protect openness of derivatives but reduce compatibility with some standards bodies. |

**No additional legal decision has been made beyond the three licenses above.** If a question is not
answered in this document, it is unanswered on purpose.

## 8. What this document is not

It is not legal advice, and it has not been reviewed by counsel. It is a precise description of what is
licensed, under which text, with what hashes — so that the founder's approval, and any later legal
review, can be given against something exact.
