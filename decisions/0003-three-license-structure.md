# ADR-0003 — Adopt a three-license structure

- **Status:** accepted — approved by the founder on 11 December 2026
- **Date:** 2026-12-11
- **Decision class:** 3 (foundational)
- **Supersedes:** the previous unlicensed state documented in the founding commit

## Context

The repository was published without a license, which meant that no rights were granted and no external
party could legitimately build on the material. That state was correct while the project was private and
being framed; it is incompatible with a public research initiative that invites use, citation, and
replication.

A single license cannot serve prose, reference code, and conformance data at once. Prose needs attribution
without patent machinery; implementers need a permissive patent grant; test data needs to be reusable
without any friction at all.

## Decision

Adopt three licenses, each scoped by material type:

| Material | License |
|---|---|
| Software, scripts, future reference implementations | Apache License 2.0 |
| Documentation, research notes, proposals, specifications, reports | CC BY 4.0 |
| Original test vectors explicitly designated for unrestricted reuse | CC0 1.0 |
| Branding, name, wordmark, mark | Not licensed (asserted marks; reuse for factual reference only) |

The full scope, the vendored texts, and their SHA-256 digests are recorded in
[`../LICENSING.md`](../LICENSING.md). Contributions are accepted under DCO 1.1 sign-off, inbound =
outbound, with no CLA and no copyright assignment.

## Consequences

**Easier.** The material becomes usable and citable. Implementers get a patent grant. Conformance data can
be shared freely. The neutrality claim becomes legally credible rather than rhetorical.

**Harder.** Two licenses must be explained to contributors, and the boundary between code and prose must
be maintained as directories are added. Future specification licensing remains a separate decision.

**Impossible.** A contributor cannot be required to assign copyright, which was never intended anyway.

## Approval

Approved by **Romain Chanas**, founder of BlackRiver AI and creator of the RVR research initiative, on
**11 December 2026**, for the public launch of the repository.

## Evidence

License texts retrieved from canonical sources on 2026-12-11; Apache 2.0 and CC0 1.0 cross-checked
byte-for-byte against local canonical copies. Digests in [`../LICENSING.md`](../LICENSING.md#2-official-texts-and-verification).

## Reversibility

Low for material already distributed: downstream copies cannot be recalled. The structure should
therefore be approved deliberately, before publication, rather than adjusted later.
