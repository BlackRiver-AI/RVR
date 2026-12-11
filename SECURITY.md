# Security Policy

## Scope today

This repository currently contains **documents only**. There is no RVR implementation, no parser, no
decoder, and no executable format — by design, and by explicit constraint
([ADR-0002](decisions/0002-no-specification-in-founding-phase.md)).

That means the present attack surface is small but not zero. What is in scope now:

- **Repository integrity** — unauthorised changes, dependency or automation compromise, forged
  contributions, impersonation of maintainers or the founder.
- **Content integrity** — citations that misrepresent sources, silently altered research records,
  removal of negative results or dissent.
- **Process integrity** — social engineering of the contribution or review process, including by
  automated agents.
- **Link and artefact integrity** — archival links that resolve to something other than what they
  originally referenced.

What is **not** in scope, because it does not exist: format-level vulnerabilities, decoder
vulnerabilities, model supply-chain attacks, and compression bombs. These are documented below as
*anticipated* risks for the design work that may follow, not as current findings.

## Reporting a vulnerability

**Preferred channel:** GitHub's private vulnerability reporting, once enabled for this repository
(Security → Report a vulnerability). *(Repository configuration pending — this must be enabled before
any public launch.)*

**No other channel is currently published.** Do not send security reports to public issues, and do not
post exploit details publicly before a fix or a coordinated disclosure date is agreed.

If the private channel is unavailable, open a minimal public issue asking for a private contact route,
containing no details of the vulnerability.

**What to include:** a description, the affected files or records, reproduction steps, impact, and any
suggested remediation. For content-integrity issues, include the specific claim and the primary source
that contradicts it.

**What to expect:** acknowledgement that the report was received; an assessment of severity; and a
statement of what will be done. This is a research initiative without a security team, and no response
time is promised. Reports that affect people's safety will be prioritised.

**Safe harbour.** Good-faith security research on this repository will not be pursued legally. Do not
access data that is not yours, do not disrupt services, and do not test against third-party systems
without authorisation.

## Anticipated threat model for a future representation

Recorded now so that the design work inherits the constraints rather than discovering them late. None of
these is a solved problem; several may be unsolvable in general.

### 1. Decoder attack surface

A universal representation implies a universal decoder, and a universal decoder parses untrusted
structure. Historical experience with parsers suggests that complexity is the dominant predictor of
vulnerability; a format that unifies many modalities concentrates risk in one component.

*Design implication:* the normative decoder should be small, specified precisely, and free of
undefined behaviour. Optional components should be isolated so that a failure degrades rather than
executes.

### 2. Learned-component supply chain

If decoding can invoke learned components, then the weights, the runtime, and the model host become
part of the attack surface. Substituted or tampered weights change output; a compromised runtime can
execute arbitrary code.

*Design implication:* every required learned component must be specified, reproducibly obtainable, integrity-
checked, and covered by conformance tests; optional components must degrade rather than fail. A component
nobody else can rebuild is a supply-chain risk even if its weights are public (P-06, P-10, RQ-604).

### 3. Adversarial and perceptual manipulation

Generative reconstruction can be induced to produce plausible but false content. Semantic
representations can be altered in ways that preserve surface statistics while changing meaning.

*Design implication:* declared invariants and provenance are security controls, not conveniences.

### 4. Smuggling and covert channels

A flexible representation can carry undeclared content — hidden payloads, steganographic data,
identifiers that survive editing. This is used for tracking, for exfiltration, and for evading content
controls.

*Design implication:* the specification must define what a conforming reader is required to surface,
and must treat undisclosed embedded data as a conformance violation rather than a private extension.

### 5. Metadata leakage and privacy

Rich structure is rich metadata: who, when, where, with what, derived from what. Universal
representations make it easy to record more than the author intends.

*Design implication:* privacy must be structural (P-13). Default-off metadata, explicit purpose, and
documented deletion semantics are design requirements.

### 6. Denial of service

Decompression bombs, pathological nesting, quadratic relation graphs, and adversarial cross-modal
references can exhaust consumer devices. A universal format is an attractive target because a single
file can demand arbitrary work.

*Design implication:* declared resource bounds and mandatory streaming behaviour for large content.

### 7. Polyglots and conformance divergence

If two conforming implementations can disagree about a file's meaning, an attacker can craft content
that means one thing to a reader and something else to a validator. This is a well-known failure mode
of ambiguous specifications.

*Design implication:* conformance must include negative tests, and ambiguity must be treated as a
specification defect.

### 8. Provenance forgery

If provenance is part of the representation, it becomes a target. Signatures help only if the trust
model is defined, and a trust model implies an authority — which conflicts with decentralisation.

*Design implication:* provenance must distinguish what is cryptographically attested from what is
merely asserted.

### 9. Availability and archival failure

The most likely security failure of a universal format is not an exploit but unreadability: a
dependency disappears, a model is withdrawn, a vendor discontinues a service, and the content becomes
inaccessible.

*Design implication:* P-10 is a security requirement, not a preservation nicety.

### 10. Economic and governance capture

A format that becomes infrastructure becomes a point of control. Enclosure can happen through
licensing, through a de facto reference implementation, through patents, or through conformance
certification.

*Design implication:* P-01 and the unresolved governance questions (G-1 to G-8) are security questions
in the broad sense, and will be treated as such.

## Disclosure policy

- Vulnerabilities in this repository's automation or content are disclosed after a fix, or after a
  coordinated period if a fix is not feasible.
- Vulnerabilities in third-party software discovered while working on RVR are reported to the affected
  party first, not published here.
- Security analysis of *proposed* designs is published openly as part of the research record. Design
  weaknesses are not secrets; hiding them would defeat the purpose of the programme.

## A note on what this document cannot do

A security policy for a format that does not exist is necessarily speculative. Its purpose is to ensure
that when design work begins, the constraints are already on the table — and that anyone who proposes a
mechanism is asked, from the start, what happens when it is attacked.
