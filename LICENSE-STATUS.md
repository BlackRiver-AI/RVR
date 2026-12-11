# License Status

## No license has been selected

**This repository has no software license.**

That has a concrete legal consequence: under default copyright law, **no rights are granted**. You may
read the material here through the hosting platform, but you do not have permission to copy,
redistribute, modify, or use it, beyond what the platform's terms and applicable law allow.

This document exists so that the absence is unmistakable and so that it cannot be mistaken for an
oversight.

## Why no license yet

Choosing a license is not a formality for this project. It determines:

- whether a future specification can be implemented freely and without royalty;
- whether contributors' work can be redistributed at all;
- whether the project can credibly claim to be an open standard rather than an open-source-adjacent
  corporate artefact;
- how documentation (which may be better served by a Creative Commons license) relates to any future
  code (which would need a software license with a patent grant);
- what happens to the material if the initiative is discontinued.

These are Class 3 decisions under [`GOVERNANCE.md`](GOVERNANCE.md), reserved for the founder. The
recommendation below is advice, not a decision.

## Recommendation for the founder's consideration

A commonly used arrangement for standards-oriented initiatives is a **split**:

| Material | Candidate license | Rationale |
|---|---|---|
| Documents, research notes, specification text | Creative Commons Attribution 4.0 (CC BY 4.0) or CC BY-SA 4.0 | Permits reuse and adaptation with attribution; suited to prose. ShareAlike preserves openness of derivatives at the cost of compatibility with some downstream uses. |
| Code, scripts, future reference implementations | Apache License 2.0 | Permissive, includes an express patent grant, and is compatible with contribution to standards bodies. |
| Test vectors, conformance data | CC0 or a permissive license | Required for interoperable testing without legal friction. |

Alternatives worth weighing:

- **MIT / BSD-2-Clause** — simpler and more permissive, but with no express patent grant.
- **MPL 2.0** — file-level copyleft; protects openness of the specification's reference code without
  infecting independent implementations.
- **Dual licensing or a contributor license agreement (CLA)** — enables alternative licensing, at the
  cost of contributor trust and of the neutrality claim.
- **Public domain dedication (CC0) for the specification text** — maximally open, but removes the
  attribution that a research programme may reasonably want.

No option is recommended over the others without founder review of the initiative's commercial and
institutional position.

## What this means for contributors right now

- Contributions are accepted under a Developer Certificate of Origin style sign-off
  ([`CONTRIBUTING.md`](CONTRIBUTING.md)), which attests to the right to submit.
- No license is granted to downstream users, because none exists.
- The founder has been asked to resolve this **before** any public launch, and before any external
  party is invited to build on the material.
- If a license is adopted later, the founder should consider whether existing contributions can be
  relicensed, which normally requires contributor agreement. This is a reason to resolve the question
  early rather than late.

## What this document is not

It is not legal advice. It is a statement of status, written so that the project's openness claims are
not made in the absence of the legal instruments that would make them true.

## Tracking

| Item | Status |
|---|---|
| Document license | **Not selected** — founder decision required (G-1) |
| Code license | **Not selected** — no code exists; founder decision required (G-1) |
| Contribution terms | DCO-style sign-off, without a license instrument |
| Patent policy | **Not defined** — founder decision required (G-6) |
| Trademark and naming policy | **Not defined** — founder decision required (G-5) |
