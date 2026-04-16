# AMLProof-Inspired Competitor Spec

Working rule: build an original product with parity on the useful parts and better decisions where AML PROOF looks weak. Do not copy proprietary copy, branding, or hidden implementation.

## Product thesis

Build a compliance workspace for AML-obliged businesses that makes every obligation:

- explainable
- auditable
- role-safe
- fast to execute
- easy to prove during inspection

## Parity MVP

- Obligation assessment wizard
- Obliged entity profile
- Team / organization model
- Role-based access
- Client / case creation
- Individual + company onboarding
- KYC / KYB document capture
- Beneficial owner capture
- PEP screening
- Sanctions screening
- Adverse media review
- Risk scoring with visible factors
- Source of funds / source of wealth workflow
- EDD workflow
- Ongoing monitoring reminders
- Suspicious transaction report drafting
- Compliance record retention and export

## Must-be-better areas

- Explainability: every score, override, and recommendation must show reasons.
- Evidence quality: adverse media must preserve source URLs, timestamps, and excerpts.
- Operator confidence: every automated suggestion must be easy to approve, reject, or override.
- Locale quality: legal and product pages must not break language metadata, route locale, body copy, or accessibility basics.
- Product honesty: avoid inflated social proof and vague automation claims.

## Better design choice added from current audit

### Locale integrity as a release gate

For all marketing, legal, methodology, and trust pages:

- page locale in URL, rendered copy, `html lang`, canonical, and `hreflang` must match
- each localized route must have its own content completeness check before release
- fallback to default locale is allowed only when visibly declared and never with contradictory English SEO metadata
- automated QA should diff locale variants and fail deployment when an English route serves Czech body copy or sets the wrong locale cookie

Why this matters:

- compliance buyers evaluate trust on methodology, security, and legal pages first
- contradictory localization weakens credibility with regulators, partners, and search traffic
- this is cheap to prevent with route tests and expensive to discover after launch

## Suggested architecture direction

- Next.js frontend if speed matters, but keep app and marketing clearly separated.
- Structured domain model for organizations, cases, clients, screenings, documents, findings, and reports.
- Rule engine for AML risk factors plus explicit override log.
- Background jobs for monitoring and re-screening.
- Strong artifact storage and immutable audit trail.
- Pluggable provider layer for sanctions, PEP, adverse media, OCR, and document validation.

## Immediate discovery targets

- Reconstruct the likely authenticated user journey.
- Reconstruct the case lifecycle.
- Reconstruct role and billing model.
- Infer which product promises are legally sensitive or operationally brittle.
- Keep testing trust-critical pages for localization or evidence-quality regressions.
