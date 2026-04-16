# AMLProof Audit

Status: in progress

## Scope

This audit tracks public evidence about AML PROOF and converts it into:

- product understanding
- architecture inference
- bug and trust-gap discovery
- an original competitor blueprint

## Confirmed public facts

- Product positioning: AML compliance software for obliged entities, centered on KYC/KYB, PEP checks, sanctions screening, risk assessment, Contact Person (FAÚ) management, and regulatory reporting.
- Public workflow: assessment, obliged entity profile, verification, monitoring.
- Business model signals: free trial, credits, subscription, monthly credit top-ups, pay-as-you-go case handling.
- Multi-tenant signal: one user can manage multiple organizations / obliged entities.
- Role model signal: owner/admin/member/viewer style permissions exposed in app payload.
- Evidence handling: document upload/storage, source of funds, source of wealth, audit retention, old case digitization/import.
- Screening data sources: OpenSanctions, EU sanctions sources, Czech national sanctions list.
- Adverse media signal: Google Gemini AI is used with first and last name only for public-media search.
- Stack signals: Vercel, Next.js, Turbopack assets, Sentry, Google Analytics / gtag, Synthesia embed.

## Architecture inference

- Frontend is a Next.js app served from Vercel.
- Product includes both marketing pages and authenticated app flows in one codebase.
- Product appears to use a credit-based AML-case workflow with organization-level billing and roles.
- Screening is partly local / imported rather than fully remote API based, at least for sanctions data.
- The platform likely combines rule-based risk scoring with guided document collection and operator review.

## Confirmed issues and suspicious points

- Some marketing claims are strong and broad; they should be checked against actual product coverage before trusting them as parity targets.
- “Join thousands of organizations” is a large trust claim that needs independent support if used in product copy.
- A mixed model of compliance workflow + Gemini adverse-media search may create explainability and evidence-quality questions.
- Confirmed locale-routing/content-integrity bug on multiple English routes. In the 2026-04-16T22:48:10Z snapshot, `/en/risk_methodology`, `/en/security_overview`, `/en/about_us`, and `/en/obligatorytest` all expose English canonicals and `hreflang` alternates pointing to English URLs, but the rendered page body remains Czech and the document `html lang` is `cs`. The response headers also set `NEXT_LOCALE=cs` on these routes. This is a real UX and trust failure for a compliance product because legal/methodology/security pages are exactly where an English-speaking evaluator expects precise language, and search engines may also receive contradictory localization signals.

## Concrete bug findings

### English locale pages serving Czech content

Evidence from the refreshed public snapshot (`workspace/state/amlproof/raw/2026-04-16T22-48-10Z`):

- `risk_methodology.html`: canonical `https://amlproof.ai/en/risk_methodology`, `html lang="cs"`, Czech body copy starting with `Metodologie rizik`.
- `security_overview.html`: canonical `https://amlproof.ai/en/security_overview`, `html lang="cs"`, Czech body copy starting with `Vaše data jsou chráněna`.
- `about_us.html`: canonical `https://amlproof.ai/en/about_us`, `html lang="cs"`, Czech body copy starting with `O nás`.
- `obligatorytest.html`: canonical `https://amlproof.ai/en/obligatorytest`, `html lang="cs"`, Czech body copy starting with `Zjistěte, zda jste povinnou osobou dle AML zákona`.
- Matching headers for those routes include `x-matched-path: /[locale]/...` but set `NEXT_LOCALE=cs`, while genuinely working English pages like `/en`, `/en/howitworks`, and `/en/data_processing` render English with `html lang="en"`.

Likely inference:

- Localization is inconsistent at the route level rather than globally broken.
- Static/legal/educational pages may be falling back to a Czech default dataset or translation namespace while still exposing English SEO metadata.
- This looks like a content-source or locale-resolution bug in the Next.js route layer, not just a metadata typo.

## Product detail captured so far

- Automated client identification and verification for individuals and companies.
- Beneficial owner handling.
- PEP screening.
- EU and UN sanctions checks.
- Adverse media checks from public sources.
- Customer and business-wide risk scoring (BWRA / CRA).
- Contact person / compliance officer support.
- Suspicious transaction reporting support.
- Ongoing monitoring and retention.
- Manual and remote onboarding variants.
- Remote verification includes a micro-transfer check from the client's personal account.
- Some flows require two different identity documents.

## Improvement hypotheses for an original competitor

- Stronger explainability for every risk decision, rule hit, override, and generated report.
- Cleaner separation between marketing/legal education content and operational AML workspace.
- Route-level locale integrity checks so every page's URL locale, `html lang`, body copy, cookie behavior, and SEO metadata stay aligned.
- Clear evidence chains for adverse-media results, with stored source snapshots and confidence labels.
- Operator-grade auditability around who changed risk, when, and why.
- Better “why this client is risky” narratives, not just a score.
- Jurisdiction modularity beyond Czech-first AML assumptions.

## Open questions

- What is the actual backend/database/auth stack beyond the public hosting signals?
- How much of the product is truly automated versus guided form completion?
- Which parts are mature production flows versus marketing-adjacent planned features?
- Where are the strongest UX friction points in authenticated onboarding and case review?
- Which features are highest moat versus easy parity features?

## 24h target

By the end of the first 24 hours this file should contain:

- a tighter feature map
- a clearer architecture hypothesis
- a prioritized list of bugs / weaknesses
- an independent competitor recommendation with sharper product choices
