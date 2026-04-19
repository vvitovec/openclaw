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
- Confirmed locale-routing/content-integrity bug on multiple English routes. In the 2026-04-16T22:48:10Z and 2026-04-16T23:00:29Z snapshots, `/en/risk_methodology`, `/en/security_overview`, `/en/about_us`, and `/en/obligatorytest` all expose English canonicals and `hreflang` alternates pointing to English URLs, but the rendered page body remains Czech and the document `html lang` is `cs`. The response headers also set `NEXT_LOCALE=cs` on these routes. This is a real UX and trust failure for a compliance product because legal/methodology/security pages are exactly where an English-speaking evaluator expects precise language, and search engines may also receive contradictory localization signals.
- Confirmed public metadata leakage in `Link` headers. Multiple pages publicly advertise alternate `hreflang` URLs for `amlbasic.com`, `amlbasic.localhost`, and `localhost`, not just for the live `amlproof.ai` domain. This leaks staging/development hostname assumptions into production-facing metadata and weakens trust in deployment hygiene.
- Confirmed that locale integrity problems still affect at least one core English legal page even after some earlier `/en/...` trust pages recovered. `/en/terms` currently serves Czech body content under an English route and English title, including Czech section headings like `Obsah dokumentu`, `Článek 1 — Definice a výklad`, and company disclosure text such as `AML Proof, s.r.o. | IČO: 237 91 497 | sp. zn. C 55394 vedená u Krajského soudu v Hradci Králové | č.p. 67, 507 71 Úhlejov`. That is a concrete legal-page UX and trust defect, not just a cosmetic localization miss.

## Concrete bug findings

### English locale pages previously serving Czech content, with newer evidence of partial recovery

Evidence from refreshed public snapshots (`workspace/state/amlproof/raw/2026-04-16T22-48-10Z` and `workspace/state/amlproof/raw/2026-04-16T23-00-29Z`):

- `risk_methodology.html`: canonical `https://amlproof.ai/en/risk_methodology`, `html lang="cs"`, Czech body copy starting with `Metodologie rizik`.
- `security_overview.html`: canonical `https://amlproof.ai/en/security_overview`, `html lang="cs"`, Czech body copy starting with `Vaše data jsou chráněna`.
- `about_us.html`: canonical `https://amlproof.ai/en/about_us`, `html lang="cs"`, Czech body copy starting with `O nás`.
- `obligatorytest.html`: canonical `https://amlproof.ai/en/obligatorytest`, `html lang="cs"`, Czech body copy starting with `Zjistěte, zda jste povinnou osobou dle AML zákona`.
- Matching headers for those routes include `x-matched-path: /[locale]/...` but set `NEXT_LOCALE=cs`, while genuinely working English pages like `/en`, `/en/howitworks`, and `/en/data_processing` render English with `html lang="en"`.

Newer evidence from the `2026-04-17T01:40:30Z` snapshot and additional public probes shows the explicit English routes rendering English headings/body starts for `/en/about_us`, `/en/risk_methodology`, `/en/security_overview`, and `/en/obligatorytest`.

Additional reproduction check from `state/amlproof/raw/2026-04-17T01-40-30Z/en-variant-probes`:

- tested each of those `/en/...` routes with plain requests, `Accept-Language: en`, `Accept-Language: cs`, `Cookie: NEXT_LOCALE=cs`, `Cookie: NEXT_LOCALE=en`, and cookie + accept-language combinations
- all tested variants returned `200`, `html lang="en"`, English body copy, and English canonicals
- when the request carried `NEXT_LOCALE=cs` or `Accept-Language: cs`, the response still rendered English and set `NEXT_LOCALE=en`
- response `Vary` headers mention Next.js router state headers but do not vary on `Accept-Language`

What remains broken:

- the root versions of these same pages still do not resolve to one stable locale behavior
- plain requests, `Accept-Language: cs`, or `NEXT_LOCALE=cs` stay on the root path, return Czech content, and keep English canonicals such as `/risk_methodology` -> `https://amlproof.ai/en/risk_methodology`
- `Accept-Language: en` or `NEXT_LOCALE=en` on the same root paths trigger direct `307` redirects to `/en/...`
- `/cs/...` variants still `307` redirect back to the root path rather than to an explicit Czech URL

Likely inference:

- Localization is inconsistent at the route-entry level rather than globally broken.
- AML PROOF appears able to serve correct English content on explicit `/en/...` trust routes, and that behavior is currently robust against simple locale-cookie and `Accept-Language` variation.
- The stronger active defect is a bifurcated root-entry policy: root trust pages can either serve Czech content in place or redirect to English depending on request signals, yet still canonicalize to English even when they stay on root.
- That pushes the active root cause away from a generic translation fallback bug and toward a root/default-locale entry-policy defect in the Next.js layer.
- The earlier Czech-on-`/en/...` captures may reflect an intermittent deploy/cache issue, a previously fixed regression, or a route-behavior change between snapshots, but they are no longer the strongest current defect.

### Public alternate-link leakage to non-production hosts

Evidence from response headers in the 2026-04-16T23:00:29Z snapshot:

- `home.headers`, `howitworks.headers`, `data_processing.headers`, `about_us.headers`, `risk_methodology.headers`, `security_overview.headers`, and `obligatorytest.headers` all include `Link` headers with `rel="alternate"` targets not only for `https://amlproof.ai/...` but also for:
  - `https://amlbasic.com/...`
  - `https://amlbasic.localhost/...`
  - `https://localhost/...`
- Example from `about_us.headers`: alternate links are emitted for `amlbasic.com/about_us`, `amlbasic.localhost/about_us`, `amlproof.ai/about_us`, `localhost/about_us`, and their `/en/...` variants.

Why this matters:

- `localhost` and `*.localhost` should never appear in production discovery metadata.
- `amlbasic.com` looks like an alternate brand or predecessor domain and creates confusion about which product/domain is authoritative.
- Search engines and compliance buyers can treat this as sloppy deployment or migration hygiene on pages that are supposed to establish legal and security trust.

Architecture inference from this bug:

- Alternate URL generation is likely environment-driven from a shared host list rather than generated strictly from the active public origin.
- The same metadata-generation layer appears to power multiple routes, which means one config error can contaminate the entire trust surface.
- New evidence from `https://amlproof.ai/sitemap.xml` strengthens this: the sitemap alternates list only `amlproof.ai` locale pairs, while live response headers still leak `amlbasic.com`, `amlbasic.localhost`, and `localhost`. That means the pollution is likely happening in runtime header/meta generation, not in the site's canonical route inventory.

### Weak legal-operator identity on trust pages and structured data

A separate trust-signal pass against the public English trust pages suggests AML PROOF is exposing a brand identity more clearly than a legal operating entity.

Publicly extractable organization schema from `https://amlproof.ai/en/data_processing` currently includes:

- `@type: Organization`
- `name: AML PROOF`
- `legalName: AML PROOF`
- `url: https://amlproof.ai`
- `foundingDate: 2024`
- `address.addressCountry: CZ`
- `address.addressLocality: Praha`
- `contactPoint.email: support@amlproof.ai`
- `sameAs: https://www.linkedin.com/company/amlproof`

What is notably absent from that public organization identity layer:

- no distinct registered company name beyond the brand itself
- no company registration number / IČO
- no VAT / DIČ
- no full registered address, only `Praha` and `CZ`
- no named legal entity owner or operator
- no phone contact in the extracted organization block

Why this is a concrete trust weakness:

- AML software is sold into regulated workflows where buyers often need to know exactly which legal entity is handling onboarding data, sanctions screening, reporting support, and contractual responsibility.
- A trust surface that exposes only a brand-level `legalName: AML PROOF` plus a city-level address looks thin compared with the diligence expectations of compliance teams.
- This is especially noticeable because AML PROOF already presents detailed product claims around security, data processing, and regulatory workflow support. The operator identity layer should be at least as crisp as the feature layer.
- Even if the legal entity is disclosed somewhere else in contracts or onboarding, the public trust pages currently do not appear to make that identity easy to verify from basic page/schema inspection.

Why this sharpens the product inference:

- AML PROOF appears to invest in public structured data and trust-page metadata, so the thin legal-entity disclosure is likely a product/marketing choice, not simply the absence of technical capability.
- The public trust surface is therefore stronger on feature positioning than on operator verifiability.
- Combined with the already observed metadata hygiene issues, this points to a broader trust-surface pattern: the site is optimized to describe capabilities, but comparatively weak at conveying deployment/operator governance with the same precision.

A follow-up consistency check makes this weakness look product-wide rather than page-local.

Public `Organization` schema was extracted from all of these English pages:

- `/en`
- `/en/about_us`
- `/en/contact`
- `/en/security_overview`
- `/en/data_processing`

Observed result:

- all five pages expose the same thin organization identity block
- in every case the schema repeats:
  - `name: AML PROOF`
  - `legalName: AML PROOF`
  - `addressLocality: Praha`
  - `addressCountry: CZ`
  - `contactPoint.email: support@amlproof.ai`
  - LinkedIn company page
- none of the five tested pages exposed a richer legal-entity schema with:
  - registered company name distinct from the brand
  - company registration number / IČO
  - VAT / DIČ
  - full registered address
  - named operator entity

Why this sharpens the product inference further:

- The thin legal-operator identity is not confined to one page template. It is being reused across the core English trust surface, including contact and data-processing pages where buyers would most expect stronger operator disclosure.
- That makes this look like a deliberate shared trust-page metadata contract, not a one-off omission.
- The broader architecture inference gets stronger again:
  - AML PROOF has a reusable trust-page metadata/schema layer
  - that layer is consistent enough to propagate the same organization object across multiple pages
  - but the object itself is too brand-oriented and too thin for a regulated-software trust surface

Why this matters competitively:

- A stronger competitor should treat legal-operator disclosure as a shared trust primitive too, but with procurement-grade completeness.
- Reusing one thin brand object everywhere is worse than a single missing page, because it turns an omission into a systematic trust-surface decision.
- In this category, consistent but insufficient operator identity still weakens diligence confidence.

### English terms page still serves Czech legal body content

A fresh public check shows the locale-integrity defect is still active on a core English legal route.

Observed on `https://amlproof.ai/en/terms`:

- page title is English: `Terms of Service | AML PROOF`
- route is explicitly English: `/en/terms`
- document metadata also declares English:
  - `html lang="en"`
  - canonical `https://amlproof.ai/en/terms`
- but the visible body content starts in Czech, including:
  - `Obsah dokumentu`
  - `Článek 1 — Definice a výklad`
  - `Článek 2 — Úvodní ustanovení`
- the company disclosure block also appears in Czech:
  - `AML Proof, s.r.o. | IČO: 237 91 497 | sp. zn. C 55394 vedená u Krajského soudu v Hradci Králové | č.p. 67, 507 71 Úhlejov`

Why this matters:

- terms of service is one of the worst places to mix locales, because buyers rely on it for contractual understanding and legal identity
- this is stronger evidence than a marketing-page translation miss, because it affects legal comprehension and counterparty clarity at the same time
- the defect is also SEO/metadata-deep, not just visual, because the route, canonical, title, and `html lang` all advertise the page as English while the legal body remains Czech
- it also explains part of the earlier ambiguity around operator transparency: some legal identity data does exist publicly, but it is being surfaced on an English route in Czech, which still fails the trust test for English-speaking evaluators

Additional legal-route comparison sharpens the root-entry part of the bug:

- `https://amlproof.ai/terms` returns a root-route page with `html lang="cs"`
- its visible body is also Czech, including `Obsah dokumentu` and `Článek 1`
- but its canonical still points to `https://amlproof.ai/en/terms`
- meanwhile `https://amlproof.ai/en/terms` declares `html lang="en"` and keeps the same English canonical, yet still serves Czech legal body text

This means the terms route family combines both defects already seen elsewhere in the trust surface:

- root-entry canonical drift, where a Czech-rendered root page canonicalizes to English
- English-route content drift, where an English-declared route still renders Czech legal body content

Why this is particularly damaging:

- it makes the terms page a concentrated example of AML PROOF's broader trust-surface weakness, not an isolated translation slip
- both the default/root entry and the explicit English entry are misaligned, just in different ways
- for a legal page, that undermines user trust, crawl clarity, and contractual readability all at once

A follow-up comparison shows the privacy-policy route family exhibits the same pattern on the root side.

Observed public evidence:

- `https://amlproof.ai/privacy_policy`
  - title is English: `Privacy Policy - Data Protection & GDPR Compliance | AML PROOF`
  - `html lang="cs"`
  - canonical is English: `https://amlproof.ai/en/privacy_policy`
  - page text still includes Czech legal chrome such as `Obsah dokumentu` and `Právní rámec`
- `https://amlproof.ai/en/privacy_policy`
  - title remains English
  - `html lang="en"`
  - canonical remains `https://amlproof.ai/en/privacy_policy`
  - but Czech legal chrome still leaks into the English page as well

Why this strengthens the audit:

- the root-entry canonical drift is no longer limited to `/terms`; it affects at least `/privacy_policy` too
- that makes the problem look route-family-wide across legal/trust documents rather than isolated to one contractual page
- the legal trust surface appears to reuse a pattern where root pages can render Czech while canonicalizing to English, and explicit English pages can still carry Czech chrome or content remnants

A third legal/trust route family now shows the same root-side canonical drift pattern.

Observed public evidence for disclaimer:

- `https://amlproof.ai/disclaimer`
  - title is English: `Legal Disclaimer | AML PROOF | AML PROOF`
  - `html lang="cs"`
  - canonical is English: `https://amlproof.ai/en/disclaimer`
  - page text still leaks Czech legal chrome such as `Právní rámec`
- `https://amlproof.ai/en/disclaimer`
  - title remains English
  - `html lang="en"`
  - canonical remains `https://amlproof.ai/en/disclaimer`
  - Czech legal chrome still leaks into the English page as well

Why this matters:

- the pattern is now visible across at least three legal/trust route families: `terms`, `privacy_policy`, and `disclaimer`
- that makes it much harder to frame as a one-off translation/content error
- the more likely explanation is a shared legal-route template or route-family policy that combines Czech-root rendering, English canonicals, and partially untranslated shared chrome

A fourth trust/legal route family now shows the same root-side canonical drift pattern as well.

Observed public evidence for data processing:

- `https://amlproof.ai/data_processing`
  - title is English: `Data Processing | AML PROOF | AML PROOF`
  - `html lang="cs"`
  - canonical is English: `https://amlproof.ai/en/data_processing`
  - page text still leaks Czech legal chrome such as `Právní rámec`
- `https://amlproof.ai/en/data_processing`
  - title remains English
  - `html lang="en"`
  - canonical remains `https://amlproof.ai/en/data_processing`
  - English body text is present, for example `How We Process and Protect Your Data`
  - but Czech legal chrome still leaks into the English page as well

Why this matters:

- the route-family pattern now spans at least four trust/legal pages: `terms`, `privacy_policy`, `disclaimer`, and `data_processing`
- this strongly suggests a shared legal/trust route system with one root-locale/canonical policy bug and one partially untranslated shared chrome layer
- `data_processing` is especially important because it is one of the pages most likely to be scrutinized by diligence-heavy buyers; seeing Czech-root rendering canonicalized to English on that page is a trust hit, not just a localization nuisance

A related comparison shows the same pattern also reaches the public contact surface, which widens the issue from legal documents to broader trust pages.

Observed public evidence for contact:

- `https://amlproof.ai/contact`
  - title is English: `Contact Us - AML PROOF | AML PROOF`
  - `html lang="cs"`
  - canonical is English: `https://amlproof.ai/en/contact`
  - page text includes both English and Czech markers, including `Contact`, `Kontakt`, `support@amlproof.ai`, and leaked Czech trust chrome such as `Právní rámec`
- `https://amlproof.ai/en/contact`
  - title remains English
  - `html lang="en"`
  - canonical remains `https://amlproof.ai/en/contact`
  - the explicit English route drops `Kontakt`, but still leaks Czech trust chrome such as `Právní rámec`

Why this matters:

- the defect is no longer confined to strict legal-policy pages, it also reaches at least one operational trust/contact page
- that suggests the shared problem likely lives in a common trust-page shell or route-family layer, not only in individual legal documents
- for a buyer evaluating a compliance vendor, mixed-language contact and legal surfaces together amplify the feeling of weak operational polish

A further comparison shows the same pattern reaches the public security page family too.

Observed public evidence for security overview:

- `https://amlproof.ai/security_overview`
  - title is English: `Security Overview | AML PROOF | AML PROOF`
  - `html lang="cs"`
  - canonical is English: `https://amlproof.ai/en/security_overview`
  - page text includes Czech body/content signals such as `Vaše data jsou chráněna`
  - leaked Czech trust chrome such as `Právní rámec` is also present
- `https://amlproof.ai/en/security_overview`
  - title remains English
  - `html lang="en"`
  - canonical remains `https://amlproof.ai/en/security_overview`
  - English body signals are present, for example `Data Protection`
  - but Czech trust chrome such as `Právní rámec` still leaks into the English page

Why this matters:

- the pattern now clearly spans legal pages, data-processing/security trust pages, and contact pages
- that makes a shared trust-surface localization contract failure more likely than a handful of isolated page bugs
- security pages are especially sensitive in this category, so mixed-language trust chrome and root-side canonical drift directly weaken vendor credibility

A further comparison shows the same pattern also reaches the public about/company page family.

Observed public evidence for about us:

- `https://amlproof.ai/about_us`
  - title is English: `About Us | AML PROOF | AML PROOF`
  - `html lang="cs"`
  - canonical is English: `https://amlproof.ai/en/about_us`
  - Czech body/content signals are present, including `O nás`
  - leaked Czech trust chrome such as `Právní rámec` is also present
- `https://amlproof.ai/en/about_us`
  - title remains English
  - `html lang="en"`
  - canonical remains `https://amlproof.ai/en/about_us`
  - English body signals are present, for example `Our Mission`
  - but Czech trust chrome such as `Právní rámec` still leaks into the English page

Why this matters:

- the pattern now spans legal pages, security/data-processing pages, contact pages, and company/about pages
- that widens the likely fault domain from a narrow legal-page bug to a shared trust/content shell used across the broader evaluation surface
- mixed-language about pages are less legally risky than terms, but they still damage credibility at the exact point where buyers assess vendor maturity and legitimacy

Product / architecture inference:

- AML PROOF's English legal route coverage is not consistently backed by English legal content
- the legal-page pipeline appears to mix localized routing with partially untranslated or fallback Czech body sources
- this makes the trust surface feel operationally fragile even when the underlying legal information exists
- a direct header check on `/en/terms` sharpens this further: the route returns `200`, sets `NEXT_LOCALE=en`, and reports `X-Matched-Path: /[locale]/terms`, while still serving Czech legal body text. That strongly suggests the locale-routing layer is behaving as English while the legal-content source underneath it is not.

A follow-up comparison across additional English legal routes suggests the defect is not binary but layered.

Observed public pattern:

- `/en/terms` is strongly broken: English route/title, but Czech legal body content
- `/en/privacy_policy` appears mostly English in body copy, but still exposes Czech legal chrome such as `Obsah dokumentu` and `Právní rámec`
- `/en/disclaimer` and `/en/data_processing` appear predominantly English in the extracted visible body text, but still leak `Právní rámec` in the page text/chrome

Why this matters:

- the legal surface is not consistently localized even when some individual page bodies are translated
- this points to a shared legal-page shell, navigation block, or page-chrome component that is only partially localized
- for trust-critical pages, partial localization is still a UX and credibility defect because it makes the legal section look assembled from mixed locale layers rather than intentionally published for English-speaking buyers

Architecture inference from this layered pattern:

- AML PROOF likely has separate localization ownership for legal-page chrome versus per-page legal body content
- some English legal pages can ship with English main content while still inheriting Czech shell elements
- that strengthens the earlier Next.js/content-pipeline inference: locale resolution may happen at more than one layer, with shared legal layout elements not fully bound to the final route locale
- the `/en/terms` headers make the split clearer still: route matching and locale cookie assignment are already aligned to English, so the strongest remaining failure mode is a page-specific legal content source or document body that is not correctly localized before render
- comparing `/terms` with `/en/terms` suggests the terms route family has two separate but compounding problems: a root-entry canonical policy that points Czech root content at English canonicals, and an English-route content source that still renders Czech body text under a correctly negotiated English route
- the same root-entry canonical drift now appears on `/privacy_policy`, `/disclaimer`, `/data_processing`, `/contact`, `/security_overview`, and `/about_us`, which suggests this is not just a page-specific oddity in terms handling but a broader trust-route-family policy bug combined with partial English-page localization defects

### Legal-route footprint exists, but operator disclosure still appears too thin

A follow-up public pass checked whether AML PROOF at least compensates for the thin organization schema by exposing richer operator identity on legal/trust routes.

Confirmed English trust/legal route footprint from public page links:

- `/en/contact`
- `/en/security_overview`
- `/en/data_processing`
- `/en/terms`
- `/en/privacy_policy`
- `/en/disclaimer`
- plus `/en/pravni-ramec` linked from the English home page as `Explore the Legal Framework`

Why this matters:

- this means AML PROOF is not simply missing a legal-information surface entirely
- they already have a visible trust/legal route cluster, so operator disclosure can be judged against what they chose to publish publicly

What the public evidence still suggests:

- the same brand-level organization schema persists across the main English trust pages
- legal/trust navigation points users toward privacy, terms, disclaimer, data processing, and contact pages, but the public identity layer still does not surface a richer legal operator profile
- spot checks of the legal pages did not yield obvious public evidence of a procurement-grade operator disclosure such as a distinct registered entity name, company registration number, VAT identifier, or full registered address
- the trust surface therefore appears broad in route count but thin in operator verifiability

Why this is a stronger trust finding than a missing page:

- AML PROOF appears to understand that regulated buyers expect trust/legal pages, because those routes are present and linked
- the issue is not absence of a trust section, but that the published legal surface still seems optimized around brand and policy framing more than counterparty clarity
- for AML/compliance software, that is a meaningful weakness: buyers can see there is a legal section, yet still struggle to verify exactly which legal entity stands behind the service

Architecture / product inference:

- AML PROOF likely has a shared legal/trust route cluster with common footer or page-chrome wiring
- the trust surface is therefore intentionally curated, which makes the thin operator disclosure look more like a conscious product/comms decision than an accidental omission
- this reinforces the broader pattern already visible in the audit: AML PROOF is comparatively strong at packaging capability and trust-themed content, but weaker at exposing operator/governance details with equal precision

### Public route inventory exposed by robots and sitemap

The 2026-04-17T00:00:27Z snapshot adds a much richer public product map via `robots.txt`, and `https://amlproof.ai/sitemap.xml` corroborates part of it.

Public marketing / trust / SEO routes explicitly exposed:

- core marketing/trust pages: `/`, `/howitworks`, `/about_us`, `/obligatorytest`, `/risk_methodology`, `/security_overview`, `/status`
- additional public educational / commercial pages visible in sitemap: `/risks`, `/faq`, `/contact`, `/pricing_terms`, `/screening`
- SEO landing pages explicitly allowlisted in robots: `/aml-software`, `/aml-zakon`, `/aml-kontrola-klienta`, `/aml-identifikace`, `/aml-dotaznik`, `/aml-formular`, `/aml-reseni`, `/aml-pro-realitni-maklere`, `/aml-pro-ucetni`, `/aml-pro-advokatni-kancelare`
- direct probe result: the SEO landing-page family is only partially live. `/aml-software`, `/aml-zakon`, and `/aml-kontrola-klienta` resolve as real English pages, while multiple peers in the same family currently fall through to branded 404/homepage-canonical behavior.
- blog routes: `/blog`, `/en/blog`, `/cs/blog`

Authenticated or operator-facing route inventory exposed in robots `Disallow` rules:

- obliged-entity setup and governance: `/oe_profile`, `/oe_aml_policy`, `/oe_bwra`, `/oe_cdd_kyc`, `/oe_mlro`, `/oe_outsourcing`, `/oe_risk_apetite`, `/oe_str_sar`, `/oe_training`, `/oe_internal_policy`, `/obliged_entity`
- case operations: `/new_case`, `/old_cases`, `/report`
- client/onboarding flows: `/client-form`, `/kyc-complete`, `/continue`, `/demo-micro-transfer`
- account/billing: `/account`, `/cancel_subscription`
- training: `/training`, `/training_modules`
- internal/dev/admin signals: `/dev`, `/dev-test`, `/launch`, `/launch-v1-92c3-0299-7c18-7eef`, `/admin`

Why this matters:

- This is a much stronger product-surface map than the homepage alone reveals.
- The route names reinforce that AML PROOF is not just a screening widget. It likely covers obliged-entity governance, business-wide risk assessment, AML policy management, MLRO/contact-person workflow, training, case handling, reporting, and a client-facing onboarding flow.
- The presence of both `/oe_aml_policy` and `/oe_internal_policy` suggests the product may distinguish between generated policy content and broader internal-policy artifacts, or the naming may reflect legacy route drift.
- `demo-micro-transfer` is especially useful because it publicly supports the earlier inference that remote verification uses bank-account ownership confirmation.

### Sitemap/runtime mismatches on public SEO and pricing pages

New evidence from the 2026-04-17T00:20:29Z and 2026-04-17T00:40:27Z refreshes and direct route probes:

Confirmed live English routes in the newly exposed public inventory:

- `/en/faq`
- `/en/contact`
- `/en/screening`
- `/en/risks`
- `/en/aml-software`
- `/en/aml-zakon`
- `/en/aml-kontrola-klienta`

Confirmed broken English routes that resolve to branded 404/homepage-metadata behavior:

- `/en/pricing_terms`
- `/en/aml-identifikace`
- `/en/aml-dotaznik`
- `/en/aml-formular`
- `/en/aml-reseni`
- `/en/aml-pro-realitni-maklere`
- `/en/aml-pro-ucetni`
- `/en/aml-pro-advokatni-kancelare`

Additional Czech-side routing inconsistency discovered in the 2026-04-17T01:00:31Z, 2026-04-17T01:20:29Z, and 2026-04-17T01:40:30Z refreshes:

- `/cs/aml-identifikace`, `/cs/aml-dotaznik`, `/cs/aml-formular`, `/cs/aml-reseni`, `/cs/aml-pro-realitni-maklere`, `/cs/aml-pro-ucetni`, `/cs/aml-pro-advokatni-kancelare`, and `/cs/pricing_terms` return `307` redirects to root paths like `/aml-identifikace` and `/pricing_terms`.
- Root paths such as `/aml-identifikace`, `/aml-software`, `/aml-zakon`, and `/aml-kontrola-klienta` then `308` redirect back to `/cs/...` locale paths.
- The redirect loop is not limited to missing pages. Known live English pages in the same family, `/en/aml-software`, `/en/aml-zakon`, and `/en/aml-kontrola-klienta`, resolve correctly with status `200`, but their root and `/cs/...` variants still loop.
- Following those redirects produces loop behavior for both broken and nominally live members of the landing-page family, which is why direct `curl -L` probing hit the 50-redirect limit.

Observed broken-route behavior:

- route returns `404`
- `html lang="en"`
- `NEXT_LOCALE=en`
- canonical resolves to homepage `https://amlproof.ai/en`
- shared set of six alternate links is still emitted
- visible content is branded not-found or homepage-adjacent fallback rather than route-specific content

Why this is a real product/UX bug:

- Public SEO and pricing pages are being actively advertised through `robots.txt` allow rules and/or `sitemap.xml`, but a substantial subset does not exist as working destination pages.
- This creates a trust and acquisition problem, not just a technical mismatch. These are precisely the routes meant to capture intent-driven discovery from regulated businesses.
- Canonicalizing missing pages back to the homepage muddies search signals and hides the actual error state instead of surfacing a clean 404/noindex treatment.
- On the Czech/root side, the landing-page family appears to be caught in locale-normalization redirect loops rather than resolving or failing cleanly.
- Because the loop also affects several pages whose English versions are clearly live (`/en/aml-software`, `/en/aml-zakon`, `/en/aml-kontrola-klienta`), this looks like a structural redirect-rule defect, not just a consequence of missing content.
- `pricing_terms` is weaker still: both `/en/pricing_terms` and root `/pricing_terms` fail as branded 404-style pages, while `/cs/pricing_terms` is trapped in the redirect layer before it can even resolve to a stable page state.
- The pattern is broader than one broken page. It looks like a partially deployed or partially retired landing-page program plus inconsistent locale redirect rules.

Architecture inference from this mismatch:

- Sitemap generation and robots allowlisting are not being validated against live route resolution.
- Route existence, canonical generation, and alternate-link generation appear to be loosely coupled.
- The SEO landing-page family appears to have mixed deployment state: some routes are real, while others are only present in route inventory/config.
- Locale normalization appears to be handled by a redirect layer that is also not sharing one clear route registry with deployed content, producing `/cs/... -> /... -> /cs/...` loops.
- Because the same loop appears on multiple live pages (`aml-software`, `aml-zakon`, `aml-kontrola-klienta`) and on broken pages (`aml-identifikace`, `pricing_terms`), the redirect defect is likely family-wide rather than isolated to only missing routes.
- This supports the broader inference that AML PROOF's public surface is assembled from multiple systems that do not share one strict source of truth for routability, locale resolution, and metadata.

### Route-family split inferred from current evidence

The refreshed 2026-04-16T23:00:29Z, 2026-04-16T23:40:30Z, and 2026-04-17T01:40:30Z snapshots suggest AML PROOF has at least three distinct public-page behaviors rather than one uniform website pipeline.

Observed route classes:

- Class A, English pages that render correctly: `/en`, `/en/howitworks`, `/en/data_processing`, `/en/faq`, `/en/contact`, `/en/screening`, `/en/risks`, `/en/about_us`, `/en/risk_methodology`, `/en/security_overview`, `/en/obligatorytest`
  - `html lang="en"`
  - `NEXT_LOCALE=en`
  - English body copy
  - polluted by the same non-production alternate links in response headers
- Class B, historically unstable English trust URLs: `/en/about_us`, `/en/risk_methodology`, `/en/security_overview`, `/en/obligatorytest`
  - earlier snapshots showed `html lang="cs"`, `NEXT_LOCALE=cs`, and Czech body copy under English canonicals
  - the latest 2026-04-17T01:40:30Z probe and follow-up variant testing show these explicit English routes rendering English consistently across plain requests, Czech/English `Accept-Language`, and forced `NEXT_LOCALE=cs|en` cookies
  - this suggests the older defect was intermittent, changed, or previously fixed, while the stronger current defect is root-entry-specific
  - polluted by the same non-production alternate links in response headers
- Class C, status route with distinct implementation behavior: `/status`
  - no `NEXT_LOCALE` cookie in response headers
  - no alternate-link pollution in response headers
  - no `Link` header emitted in the tested responses
  - canonical resolves to `https://amlproof.ai/cs`
  - root `/status` stays public and returns `200` under plain requests, `Accept-Language: en`, and `NEXT_LOCALE=en`
  - the rendered language can still shift in-page: plain `/status` rendered Czech, while root `/status` with `NEXT_LOCALE=en` kept `html lang="cs"` but showed English visible copy (`System Status`, `All systems operational`)
  - unlike other public families, explicit locale paths `/en/status` and `/cs/status` currently redirect to `/cs/login?callbackUrl=...` instead of acting as public localized status routes
- Class D, sitemap- or robots-promoted routes that resolve to branded 404 under shared metadata: `/en/pricing_terms`, `/en/aml-identifikace`, `/en/aml-dotaznik`, `/en/aml-formular`, `/en/aml-reseni`, `/en/aml-pro-realitni-maklere`, `/en/aml-pro-ucetni`, `/en/aml-pro-advokatni-kancelare`
  - `html lang="en"`
  - `NEXT_LOCALE=en`
  - branded `Page Not Found` or homepage-adjacent fallback content
  - canonical resolves to homepage `https://amlproof.ai/en`
  - still emits the shared six alternate links instead of presenting a clean route-specific metadata state
- Class H, broken promoted routes sitting on top of locale routing: `/pricing_terms`
  - plain root request returns `404`, renders Czech not-found/homepage-adjacent content, and canonicalizes to `https://amlproof.ai/cs`
  - `Accept-Language: en` or `NEXT_LOCALE=en` on root `/pricing_terms` trigger `307` redirects to `/en/pricing_terms`
  - `/en/pricing_terms` then returns branded `404` with canonical `https://amlproof.ai/en`
  - `/cs/pricing_terms` `307` redirects back to `/pricing_terms`
  - this means `pricing_terms` is neither a healthy bifurcator nor a simple missing page, but a broken public route family still wired into the same locale-entry machinery
- Class E, Czech/root locale routes caught in redirect normalization loops: `/cs/aml-identifikace`, `/cs/aml-dotaznik`, `/cs/aml-formular`, `/cs/aml-reseni`, `/cs/aml-pro-realitni-maklere`, `/cs/aml-pro-ucetni`, `/cs/aml-pro-advokatni-kancelare`, `/cs/pricing_terms`, and live-family examples like `/cs/aml-software`, `/cs/aml-zakon`, `/cs/aml-kontrola-klienta`
  - initial `cs/...` response `307` redirects to root path without locale
  - corresponding root path `308` redirects back to `/cs/...`
  - following redirects can hit loop limits instead of resolving to content or a clean not-found state
- Class F, non-landing public pages with bifurcated root-entry behavior and English-root canonical bias: `/faq`, `/contact`, `/risks`, `/about_us`, `/howitworks`, `/data_processing`, `/risk_methodology`, `/security_overview`, `/obligatorytest`
  - root path does not have one stable outcome
  - plain requests, `Accept-Language: cs`, or `NEXT_LOCALE=cs` return `200`, render Czech content, and usually leave the request on the root path
  - `Accept-Language: en` or `NEXT_LOCALE=en` on the same root paths trigger `307` redirects to `/en/...`
  - `/cs/...` variant `307` redirects to the root path
  - explicit English path `/en/...` resolves normally with English content
  - but the root-path HTML state, when served directly, still canonicalizes to the English URL, for example `/faq` -> canonical `https://amlproof.ai/en/faq`, `/contact` -> canonical `https://amlproof.ai/en/contact`, `/risks` -> canonical `https://amlproof.ai/en/risks`, `/about_us` -> canonical `https://amlproof.ai/en/about_us`, `/howitworks` -> canonical `https://amlproof.ai/en/howitworks`, `/data_processing` -> canonical `https://amlproof.ai/en/data_processing`, `/risk_methodology` -> canonical `https://amlproof.ai/en/risk_methodology`, `/security_overview` -> canonical `https://amlproof.ai/en/security_overview`, `/obligatorytest` -> canonical `https://amlproof.ai/en/obligatorytest`
- Class G, public pages with bifurcated root-entry behavior and Czech-root canonical bias: `/`, `/screening`, `/blog`
  - root path also does not have one stable outcome
  - plain requests, `Accept-Language: cs`, or `NEXT_LOCALE=cs` return `200`, render Czech content, and keep the user on root
  - `Accept-Language: en` or `NEXT_LOCALE=en` trigger `307` redirects to `/en/...`
  - `/cs/...` variants `307` redirect back to the root path where applicable
  - explicit English paths `/en`, `/en/screening`, and `/en/blog` resolve normally with English content
  - unlike the English-biased families above, root `/` canonicalizes to `https://amlproof.ai/cs`, root `/screening` canonicalizes to `https://amlproof.ai/cs/screening`, and root `/blog` canonicalizes to `https://amlproof.ai/cs/blog`

What this likely means:

- Metadata generation is centralized and shared across most marketing/trust routes, but not all public routes.
- Content locale resolution is not centralized consistently, or it is driven by a second route-specific content source.
- `/status` now looks even more like a separate implementation path, not just a different metadata path: it avoids `Link` header pollution, ignores the root bifurcation pattern, remains public only on bare `/status`, and sends explicit locale status routes to login.
- The bug is therefore not a whole-site i18n collapse. It is more likely a split content pipeline where explicit English routes currently render correctly and robustly, many root paths bifurcate based on locale hints and then apply route-family-specific canonical policies, blog/screening share a Czech-canonical variant of that pattern, and status/ops pages are generated by a different route template altogether.
- The clean sitemap versus polluted runtime headers adds another layer to the inference: canonical route inventory appears to be maintained separately from request-time alternate-link generation.
- The `pricing_terms` mismatch adds another one: sitemap inclusion is also not tightly validated against live route availability.
- The partially deployed landing-page family adds another: robots allowlisting and public route promotion are also not tightly coupled to actual page deployment state.
- The Czech redirect-loop behavior adds another: locale canonicalization/normalization rules are also not tightly coupled to the real page registry.
- The new root-canonical inconsistency adds another: even when root routing resolves, canonical selection appears to vary by page template (`/faq`, `/contact`, `/risks`, `/about_us` prefer English canonical while `/screening` prefers Czech canonical), which suggests route-family-specific metadata defaults rather than one stable default-locale policy.
- The root trust-page probes strengthen that further: the same root URL can either serve Czech content in place or redirect to `/en/...` depending on locale hints, which suggests request-time locale gating layered on top of already inconsistent canonical defaults.
- The same bifurcation now appears on non-trust pages too (`/`, `/faq`, `/contact`, `/risks`, `/screening`, `/blog`), which raises confidence that this is a shared root-entry mechanism spanning multiple route families, not a one-template exception.
- Because `/`, `screening`, and `blog` share the bifurcation but not the same canonical preference as `faq/contact/risks/trust pages`, the site likely has at least two metadata/canonical policies sitting behind one broader locale-gating layer.
- `/pricing_terms` sharpens the split further: it is still attached to the locale-entry machinery, but both root and localized destinations are broken, which suggests route-promotion config can survive even after real page behavior has fallen out of sync.
- `/status` strengthens the architecture split further by breaking that pattern entirely: it has no public localized siblings, no `Link` header pollution, and an in-page language shift that does not line up cleanly with `html lang`.
- The fact that the same redirect loop affects several live landing pages and broken landing pages suggests the bug sits in a family-level redirect rule, not only in page deployment gaps.
- That points to a higher-confidence architecture hypothesis: AML PROOF likely has one shared marketing/trust layout or metadata helper, at least two content-source families beneath it, a separate implementation for status or operational public pages, and runtime metadata/header and redirect layers that are not using the same allowlisted domain inventory, locale policy, or route-existence checks as sitemap generation and route-promotion config.

### Header-level evidence for separate route ownership layers

Fresh public probes against the current `2026-04-17T04:20:01Z` snapshot sharpen the architecture inference beyond behavior alone.

Contrasting routes:

- healthy localized marketing page: `/en/howitworks`
- broken promoted route: `/en/pricing_terms`
- public status page: `/status`
- localized status path: `/en/status`
- root homepage: `/`

Observed header/runtime differences:

- `/` returns `200` with `x-matched-path: /[locale]`, `NEXT_LOCALE=cs`, polluted alternate-link headers, `html lang="cs"`, and canonical `https://amlproof.ai/cs`
- `/en/howitworks` returns `200` with `x-matched-path: /[locale]/howitworks`, `NEXT_LOCALE=en`, the same polluted alternate-link pattern, and canonical `https://amlproof.ai/en/howitworks`
- `/en/pricing_terms` returns `404` with `x-matched-path: /_not-found`, but still inherits the same Next.js/Vercel runtime headers, the same polluted alternate-link generation, `NEXT_LOCALE=en`, and homepage-level canonical fallback `https://amlproof.ai/en`
- `/status` returns `200` with `x-matched-path: /status`, no alternate-link `Link` header, no locale cookie, and canonical `https://amlproof.ai/cs`
- `/en/status` does not resolve through a public locale page at all, it returns `307` to `/cs/login?callbackUrl=%2Fen%2Fstatus`

What this likely means:

- The main marketing/trust surface is routed through a locale-segmented Next.js layer, likely analogous to `app/[locale]/...`, where root `/` is also being funneled through the same locale-aware entry layer.
- Broken promoted routes such as `/en/pricing_terms` are not failing outside that system. They are hitting a shared not-found handler inside the same marketing/trust runtime, while still inheriting locale cookies and alternate-link metadata. That is stronger evidence that route existence checks are decoupled from metadata generation.
- `/status` is not merely styled differently. The `x-matched-path: /status` result and the absence of alternate-link pollution suggest it sits outside the locale-segmented marketing/trust tree.
- The fact that `/en/status` redirects into login instead of resolving to a public localized status view implies the localized status path is attached to an auth-aware application router or middleware branch, not to the public status implementation used by bare `/status`.
- This is a sharper architecture split than "some pages are buggy". Public evidence now supports at least three route-ownership layers: a locale-marketing tree, a shared not-found renderer inside that tree, and a separate status/app path with different middleware behavior.

Why this matters:

- It explains why alternate-link pollution, canonical drift, and bifurcated locale entry behavior cluster on most public pages but not on `status`.
- It also explains how promoted routes can look partially alive in metadata while being functionally dead at runtime: the metadata/layout layer survives even when the page implementation does not.
- For a compliance product, this is a trust-surface governance problem as much as a routing bug. Different public-critical routes appear to be owned by different runtime contracts.

### Auth-boundary inconsistency on app-facing routes from `robots.txt`

Fresh public probes against app-facing routes listed in `robots.txt` reveal that the public/auth boundary is not consistent even inside the supposed application route inventory.

Tested route families:

- `/continue`
- `/client-form`
- `/new_case`
- `/report`
- `/training`
- `/account`

Observed behavior:

- `account`, `continue`, `new_case`, and `report` are consistent auth-gated routes across root, `/en/...`, and `/cs/...`
  - each tested variant returns `307` to `/cs/login?callbackUrl=...`
  - no `x-matched-path`, no locale cookie, no alternate-link header
- `client-form` behaves differently
  - root `/client-form` returns `200` with `x-matched-path: /[locale]/client-form`, `NEXT_LOCALE=cs`, alternate-link pollution, and Czech visible copy `Ověřování zabezpečeného odkazu...`
  - `/en/client-form` returns `200` with `x-matched-path: /[locale]/client-form`, `NEXT_LOCALE=en`, alternate-link pollution, and English visible copy `Validating your secure link...`
  - `/cs/client-form` does not render a localized page, it `307` redirects back to `/client-form`
- `training` also behaves differently
  - root `/training` returns `200` with `x-matched-path: /[locale]/training`, `NEXT_LOCALE=cs`, alternate-link pollution, and public newsletter/marketing copy
  - `/en/training` returns `200` with `x-matched-path: /[locale]/training`, `NEXT_LOCALE=en`, alternate-link pollution, and English newsletter/marketing copy
  - `/cs/training` `307` redirects back to `/training`

Why this is a concrete product/UX inconsistency:

- Routes exposed as disallowed app-facing paths in `robots.txt` do not share one stable access model.
- Some are clearly auth-gated application pages (`account`, `new_case`, `report`, `continue`), while others (`client-form`, `training`) are publicly renderable through the locale-marketing tree.
- The localized Czech variants of the public ones still do not resolve cleanly, they bounce back to root instead of serving `/cs/...` directly.
- `client-form` is especially awkward because the public route looks like an invitation or secure-link bridge page, but it inherits homepage-style metadata and alternate links rather than a clean transactional/trust surface.

What this likely means:

- The auth-aware app tree is not simply "everything from robots Disallow".
- At least some operational flows are implemented as public bridge routes inside the locale-marketing tree, while others are protected directly by login middleware.
- Route naming and robots classification are therefore not reliable indicators of ownership, access model, or page type.
- This supports a more specific architecture hypothesis: AML PROOF likely mixes public bridge pages, marketing pages, and auth-gated app pages under overlapping path conventions, with locale normalization layered on top in a way that leaves `/cs/...` handling inconsistent.

Why this matters competitively:

- In a regulated product, invitation links, client-form entry points, and training access are trust-critical moments. They should not feel like accidental side-effects of the marketing router.
- A competitor can win by making route ownership explicit: public bridge pages, authenticated workspace pages, and trust/marketing pages should each have a deliberate namespace, metadata policy, and locale policy.

### Bridge-route family splits into real completion pages vs empty marketing-shell placeholders

A second pass over disallowed app-facing routes strengthens the bridge-route inference and shows that the public non-auth bucket is not one thing.

Additional tested routes:

- `/kyc-complete`
- `/demo-micro-transfer`
- `/training_modules`
- `/old_cases`
- `/cancel_subscription`
- `/obliged_entity`
- `/oe_training`

Observed behavior:

- `demo-micro-transfer`, `old_cases`, `cancel_subscription`, `obliged_entity`, and `oe_training` are consistent auth-gated routes across root, `/en/...`, and `/cs/...`
  - all tested variants return `307` to `/cs/login?callbackUrl=...`
  - no locale cookie, no alternate-link header, no public render surface
- `kyc-complete` behaves like a real public bridge/completion page
  - root `/kyc-complete` returns `200` with `x-matched-path: /[locale]/kyc-complete`, `NEXT_LOCALE=cs`, alternate-link pollution, and visible Czech completion copy `KYC Dokončeno` plus `Ověření vaší identity bylo úspěšně dokončeno. Nyní můžete toto okno bezpečně zavřít.`
  - `/en/kyc-complete` returns `200` with `x-matched-path: /[locale]/kyc-complete`, `NEXT_LOCALE=en`, alternate-link pollution, and visible English completion copy `KYC Complete` plus `Your identity verification is finished. You can now safely close this window.`
  - `/cs/kyc-complete` does not resolve directly, it `307` redirects back to `/kyc-complete`
- `training_modules` behaves more like a public marketing-shell placeholder than a true bridge page
  - root `/training_modules` and `/en/training_modules` both return `200` through `x-matched-path: /[locale]/training_modules` with polluted alternate-link headers and locale cookies
  - but visible copy is only generic homepage/newsletter material rather than route-specific training-module content
  - `/cs/training_modules` `307` redirects back to `/training_modules`

Why this is a concrete product/UX issue:

- AML PROOF appears to have at least three access-model subtypes inside routes that are all grouped as disallowed/app-facing in `robots.txt`:
  - true auth-gated workspace pages
  - real public transactional bridge/completion pages like `client-form` and `kyc-complete`
  - route-shaped placeholders like `training` and `training_modules` that resolve publicly but collapse into generic marketing/newsletter shells
- That is worse than a simple auth inconsistency, because users can land on route names that imply a functional workflow but receive only a generic marketing shell.
- `kyc-complete` is especially telling because it confirms a real public post-verification surface exists, which supports the product inference of externally completed identity/KYC flows.
- `training_modules` is especially weak because it looks like a live operational path in robots/disallowed inventory but provides no route-specific experience at all when reached publicly.

What this likely means:

- The bridge-route family is not one deliberate subsystem. It likely mixes genuinely implemented public workflow pages with route stubs or placeholders still wired through the locale-marketing renderer.
- Public completion and invitation pages are likely being rendered inside the same shared layout/metadata layer as marketing pages, while some adjacent operational route names are only shells or dead ends until authenticated.
- This increases confidence that route inventory, access policy, and page implementation are maintained separately enough to drift.

### Direct bridge-state pages are publicly reachable without route-specific context

The refreshed `2026-04-17T05:20:38Z` snapshot confirms a more concrete external-user journey bug: some bridge-state pages render route-specific status messages even when visited directly, with no visible token, no auth requirement, and no route-specific error or guard state.

Observed public behavior:

- `/en/client-form` returns `200` and shows `Validating your secure link...`
- root `/client-form` returns `200` and shows the Czech equivalent `Ověřování zabezpečeného odkazu...`
- `/en/kyc-complete` returns `200` and shows `KYC Complete` plus `Your identity verification is finished. You can now safely close this window.`
- root `/kyc-complete` returns `200` and shows the Czech equivalent `KYC Dokončeno` plus `Ověření vaší identity bylo úspěšně dokončeno. Nyní můžete toto okno bezpečně zavřít.`
- both page families are reachable directly on their public URLs without login and without any visible route-level proof that the visitor came from a valid transaction state

Why this is a real product/UX bug:

- A completion page that states identity verification has finished should normally be bound to a real completion context, not publicly replayable as a generic success page.
- A validation page that is directly reachable without a token-aware error or fallback state leaves the user in an ambiguous loading-like state instead of clearly saying the link is invalid, expired, or incomplete.
- In regulated onboarding, state messaging matters. Publicly reachable success or validation screens without visible context weaken trust in flow integrity even if the backend still enforces the real verification.
- The problem is not just that these routes are public. It is that their direct-entry states do not appear to distinguish between valid transaction context and bare route access.

What this likely means:

- AML PROOF likely relies on client-side or hidden-state checks after route entry rather than enforcing a strong server-rendered route-state contract for external-user pages.
- The same locale-marketing shell is probably rendering bridge-state copy before transaction validity is conclusively established for the viewer.
- This is consistent with the broader pattern where route identity, metadata, and actual workflow state are not tightly coupled.

Additional reproduction from the fresh `2026-04-17T05:20:38Z` snapshot makes the bug stronger:

- `/en/client-form`
- `/en/client-form?foo=bar`
- `/en/client-form?token=invalid`
- `/en/client-form?code=invalid`

all return the same public `200` page through `x-matched-path: /[locale]/client-form` with the same visible state `Validating your secure link...`

Likewise:

- `/en/kyc-complete`
- `/en/kyc-complete?foo=bar`
- `/en/kyc-complete?token=invalid`
- `/en/kyc-complete?status=invalid`

all return the same public `200` page through `x-matched-path: /[locale]/kyc-complete` with the same visible success state `KYC Complete` and the same completion copy.

Why this sharpens the finding:

- The issue is not merely missing visible context on direct entry. Even obviously invalid-looking or irrelevant query parameters do not trigger a route-specific invalid/expired/missing-context state.
- That strongly suggests the initial server-rendered route state is insensitive to malformed or absent transaction context and defaults to generic validation/success shells.
- For `kyc-complete`, this is especially weak because a page that appears to confirm finished identity verification does not visibly distinguish plain direct entry from an invalid-looking parameterized entry.

Additional root-versus-localized probing shows the locale-normalization layer also fails to introduce any explicit guard state:

- `/cs/client-form` returns `307` to `/client-form`
- `/cs/client-form?token=invalid` returns `307` to `/client-form?token=invalid`
- `/cs/kyc-complete` returns `307` to `/kyc-complete`
- `/cs/kyc-complete?token=invalid` returns `307` to `/kyc-complete?token=invalid`
- `/client-form/` and `/kyc-complete/` return `308` to their slashless root forms
- once normalized to root, the same Czech validation/success shells render with `200`

Why this matters:

- The localized bridge entry paths are not serving explicit locale-scoped failure states, they are just normalization shims back to the same root routes.
- Bogus parameters survive that normalization untouched, which means the locale layer is preserving malformed-looking bridge context rather than rejecting it.
- This further supports the architecture inference that route normalization runs ahead of any meaningful workflow-state validation and that the first stable render state remains the generic bridge shell, not an explicit invalid-context state.

### Bridge pages ship hidden invalid-state copy and unrelated app strings, but do not SSR the guard state

Fresh page-source probes against the current `2026-04-17T06:40:01Z` snapshot sharpen the bridge-route finding from "missing visible errors" to a more specific render-contract failure.

Observed source-level evidence:

- `/en/client-form` and `/en/client-form?token=invalid` both return the same visible SSR shell `Validating your secure link...`
- `/en/kyc-complete` and `/en/kyc-complete?token=invalid` both return the same visible SSR success shell `KYC Complete` plus `Your identity verification is finished. You can now safely close this window.`
- however, the HTML payload for these pages already contains hidden bridge-state strings such as:
  - `Invalid Link`
  - `This link is invalid, expired, or has already been used.`
  - `Your original link has been invalidated for security reasons. Please close this window.`
  - `Verification failed. You can try again.`
- the same public bridge-page HTML also includes substantial unrelated workspace/app copy, for example share-link generation strings and internal account/billing text, instead of a narrowly scoped external-recipient payload
- the invalid query variant is reflected into the initial route payload, for example the source for `/en/client-form?token=invalid` includes route state equivalent to `client-form?token=invalid`, yet the first rendered HTML still shows only the generic validating shell

Why this sharpens the architecture inference:

- The problem is not that AML PROOF forgot to define invalid-link states. Those strings exist in the shipped client payload.
- The stronger inference is that bridge routes are delivered with a broad client-side state machine or translation bundle, while the server-side first render does not bind the page to a validated transaction outcome.
- In other words, the SSR contract appears to be "render the generic bridge shell first, then let the client decide later", even when the incoming route state already contains obviously malformed-looking parameters.
- Because unrelated app/workspace copy is also present in the same payload, the public bridge surface appears to be compiled from a shared application bundle rather than a minimal, purpose-built external-flow renderer.

Why this is a real product and trust issue:

- A compliance verification link should fail closed as early as possible, ideally at the first server-rendered state.
- Shipping hidden invalid-link copy while still SSR-rendering a success or validating shell makes the product feel like it knows the safe state but does not commit to it at the trust-critical moment.
- Shipping broad internal app strings to public bridge pages also suggests weak surface isolation between external-recipient pages and the operator workspace.

Additional runtime clue from the same public source dump:

- the bridge pages are delivered as Next.js App Router flight payloads, with route state embedded through `self.__next_f.push(...)`
- invalid query input is reflected directly into that route payload, for example `__PAGE__?{"token":"invalid"}` appears in the HTML source for `/en/client-form?token=invalid` and `/en/kyc-complete?token=invalid`
- despite that route-state reflection, the initial visible HTML still stays on the generic validating or success shell
- there are no obvious public `/api/...`, `trpc`, or GraphQL endpoint URLs exposed in the HTML source for these bridge pages

Why this sharpens the inference further:

- The route already knows about the malformed-looking query at first render time, so this is not just a case of the server never seeing the parameter.
- Yet the SSR output still does not select the invalid/expired/already-used state, which points away from a strong server-side decision at the route boundary.
- With no obvious public API endpoint exposed in the document HTML, the strongest public inference is that bridge-state resolution likely happens inside hydrated client code or internal fetch wiring hidden inside the shipped bundle, not as an explicit SSR contract.
- That means the first trustworthy state is probably deferred until after bundle execution, which is a weak design choice for external verification journeys.

Why this matters competitively:

- A competitor can look materially more trustworthy by making external-user journey pages explicit and route-specific: invitation accepted, verification in progress, KYC complete, training unavailable, and expired link should all be clearly distinct states.
- In compliance operations, a route-shaped placeholder is almost as bad as a broken link because it makes the workflow feel accidental and ungoverned.

### Placeholder training routes appear to ship the same oversized public-flow bundle as real bridge pages

Fresh payload comparison against the current `2026-04-17T06:40:01Z` snapshot suggests AML PROOF is not just reusing a shared layout. It appears to be shipping near-identical public-flow payloads across route types that should be meaningfully different.

Compared routes:

- real bridge routes: `/en/client-form`, `/en/kyc-complete`
- placeholder workflow routes: `/en/training`, `/en/training_modules`

Observed evidence:

- `/en/training` and `/en/training_modules` both render generic marketing/newsletter-style visible content rather than a route-specific training experience
- yet both training pages still ship bridge-specific strings such as:
  - `Validating your secure link...`
  - `KYC Complete`
  - `Invalid Link`
  - `This link is invalid, expired, or has already been used.`
  - `Verification failed. You can try again.`
- they also ship unrelated operator/app strings such as `Share as Link` and `Current Billing Period`
- asset overlap is extremely high:
  - `/en/training` shares 34 chunk asset URLs with `/en/client-form`
  - `/en/training_modules` shares 34 chunk asset URLs with `/en/client-form`
  - `/en/training` shares 35 chunk asset URLs with `/en/kyc-complete`
  - `/en/training_modules` shares 35 chunk asset URLs with `/en/kyc-complete`
- `/en/training`, `/en/training_modules`, and `/en/kyc-complete` each shipped 37 chunk asset URLs in the captured HTML, while `/en/client-form` shipped 48, suggesting one broad shared public-flow bundle plus some route-specific additions

Why this sharpens the architecture inference:

- The issue is broader than bridge routes alone. AML PROOF appears to be compiling placeholder workflow pages, public bridge pages, and generic marketing surfaces from one oversized shared client payload family.
- That means route identity is weakly expressed in the shipped public bundle: training placeholders carry KYC/secure-link states, while bridge pages carry unrelated workspace/account vocabulary.
- This is stronger evidence of a shared public-flow runtime with poor route-level isolation, rather than a few isolated bad pages.

Why this is a real product and trust issue:

- A user landing on a training route should not be served a payload full of secure-link validation and KYC completion states that do not match the visible experience.
- This kind of payload spillover increases the chance that future route bugs surface the wrong state, copy, or component for the current journey.
- For a compliance product, that makes the public workflow surface feel assembled from interchangeable fragments instead of governed, purpose-built flows.

Why this matters competitively:

- This is a product-quality issue, but it is also a maintainability issue. A buyer sees mistranslated trust pages, looping entry paths, or root pages whose canonical points to a different locale than the content they are reading, while an engineer should see inconsistent ownership of metadata vs content resolution.
- A competitor can win by making trust-surface content generation simpler, more testable, and owned by one explicit locale contract.
- It also suggests a better public-architecture pattern: treat status/ops pages as part of the same trust surface with the same release checks, not as an orphaned side-route.

### The oversized public-flow payload extends into normal public pages, while `status` remains a partial exception

After the snapshot crossed the freshness window, the refresh runner completed and produced a new `2026-04-17T07:41:06Z` summary, though the script remains degraded by repeated `rg: command not found` errors. The strongest new architecture result still comes from direct public HTML comparison across route families.

Expanded comparison set:

- marketing/trust pages: `/en/howitworks`, `/en/faq`, `/en/screening`
- real bridge routes: `/en/client-form`, `/en/kyc-complete`
- placeholder workflow routes: `/en/training`, `/en/training_modules`
- operational/status route: `/status`

Observed evidence:

- `/en/howitworks`, `/en/faq`, and `/en/screening` all ship the same bridge/app vocabulary previously seen on bridge and placeholder workflow routes, including:
  - `Validating your secure link...`
  - `KYC Complete`
  - `Invalid Link`
  - `This link is invalid, expired, or has already been used.`
  - `Verification failed. You can try again.`
  - `Share as Link`
  - `Current Billing Period`
  - `System Status`
- asset overlap with `/en/client-form` is nearly identical across those ordinary public pages:
  - `/en/howitworks` shares 34 of its 37 chunk asset URLs with `/en/client-form`
  - `/en/faq` shares 34 of its 37 chunk asset URLs with `/en/client-form`
  - `/en/screening` shares 34 of its 37 chunk asset URLs with `/en/client-form`
  - `/en/kyc-complete`, `/en/training`, and `/en/training_modules` also each share 34 of their 37 chunk asset URLs with `/en/client-form`
- by contrast, `/status` looks materially different:
  - only 28 chunk asset URLs in the captured HTML
  - only 26 overlapping chunk asset URLs with `/en/client-form`
  - none of the bridge/app vocabulary hits above were present in the captured `status` HTML

Why this sharpens the architecture inference:

- The oversized payload family is not limited to bridge routes plus a couple of broken placeholders. It appears to cover much of the main public marketing/trust surface too.
- That means ordinary public pages are shipping a broad cross-route vocabulary and client payload that includes bridge-state, training/workflow, account/billing, and status-adjacent strings even when the visible page is just a marketing/trust page.
- This raises confidence that AML PROOF has one dominant public-site runtime bundle shared across many route families, with relatively weak route-level payload isolation.
- `status` still stands out as a partial exception, which reinforces the earlier architecture split: most public pages seem to sit inside one oversized shared public-flow system, while `status` is handled by a different implementation path.

Why this is a real product and trust issue:

- Marketing/trust pages should not need to ship KYC completion, invalid-link, and account-billing vocabulary to render basic public content.
- The broader this shared payload gets, the more likely it is that an implementation slip exposes the wrong state, string set, or component on a trust-critical page.
- For a compliance product, this is not just about page weight. It suggests low isolation between public page types that should carry different trust expectations and release risk.

Additional boundary mapping on the fresh `2026-04-17T07:41:01Z` raw capture sharpens where that dominant payload family does and does not apply.

Additional tested routes:

- legal/trust: `/en/data_processing`, `/en/security_overview`
- SEO landing page: `/en/aml-software`
- blog: `/en/blog`
- broken promoted route: `/en/pricing_terms`
- control route: `/status`

Observed evidence:

- `/en/data_processing`, `/en/security_overview`, `/en/aml-software`, and `/en/blog` all still sit inside the dominant shared public-site payload family
  - each ships the same bridge/app vocabulary hits as the main public pages and bridge routes:
    - `Validating your secure link...`
    - `KYC Complete`
    - `Invalid Link`
    - `This link is invalid, expired, or has already been used.`
    - `Verification failed. You can try again.`
    - `Share as Link`
    - `Current Billing Period`
    - `System Status`
  - asset overlap with `/en/client-form` remains high and stable:
    - `/en/data_processing`: 34 of 37 chunk asset URLs shared
    - `/en/security_overview`: 34 of 37 shared
    - `/en/aml-software`: 34 of 37 shared
    - `/en/blog`: 34 of 40 shared
- `/en/pricing_terms` behaves differently
  - only 27 chunk asset URLs in the captured HTML
  - 26 overlapping with `/en/client-form`
  - none of the bridge/app vocabulary hits above appear in the captured HTML
  - visible content is branded `Page Not Found`
- `/status` remains similarly outside the dominant payload family
  - 28 chunk asset URLs in the captured HTML
  - 26 overlapping with `/en/client-form`
  - none of the bridge/app vocabulary hits appear in the captured HTML

Why this sharpens the architecture inference further:

- The dominant shared payload family now appears to cover not just marketing/trust pages, but also legal/trust content, SEO landing pages, blog content, real bridge routes, and placeholder workflow routes.
- The clearest current exceptions are the operational `status` implementation and the broken `_not-found` style public route family represented by `/en/pricing_terms`.
- That suggests AML PROOF likely has one very broad public-page runtime for "successful" public routes, plus at least one separate implementation path for status and another thinner path for branded not-found handling.
- This is more precise than the earlier split. It is no longer just "status is different". Public evidence now supports a dominant shared-site payload for most live public routes, with exceptions clustering around special operational and not-found paths.

Why this matters:

- It explains how unrelated bridge/workspace vocabulary can leak across such a wide span of the public surface without being limited to just one or two route families.
- It also suggests that route-level trust bugs may propagate broadly because many public pages appear to inherit the same oversized runtime contract.

### Unknown public URLs fall through to the localized login route with a `200`, not a clean not-found state

Fresh public probes against arbitrary nonexistent routes revealed a sharper route-ownership failure than the promoted broken pages alone.

Tested arbitrary unknown routes:

- `/en/this-route-should-not-exist-amlproof`
- `/this-route-should-not-exist-amlproof`
- `/cs/this-route-should-not-exist-amlproof`

Observed behavior on all three:

- response status is `200`, not `404`
- `X-Matched-Path: /[locale]/login`
- rendered document `html lang="cs"`
- canonical resolves to `https://amlproof.ai/cs`
- title resolves to the Czech homepage title `AML software pro povinné osoby – identifikace klientů, PEP, kontrola sankcí | AML PROOF`
- visible body includes login markers (`Přihlášení`, `Přihlásit`) rather than route-specific not-found messaging
- no visible `Page Not Found` state appears in the rendered HTML

Contrast with promoted broken routes:

- `/en/pricing_terms` and `/en/aml-dotaznik` return proper `404`
- both expose `X-Matched-Path: /_not-found`
- both render `html lang="en"`
- both canonicalize to `https://amlproof.ai/en`
- both still look weak because they inherit homepage-style title/copy, but they at least hit a not-found path instead of pretending to be a valid page

Why this is a real product/UX and trust bug:

- Arbitrary garbage URLs should never silently resolve to a login page with `200`, especially not under the wrong locale and homepage canonical.
- This makes the public surface look nondeterministic: some broken routes are branded 404s, while other nonexistent routes pretend to be a valid Czech login/homepage hybrid.
- For evaluators, buyers, or crawlers, that is worse than a simple 404 because the system misstates what page was actually requested.
- In a compliance context, serving the wrong trust surface under an arbitrary URL weakens confidence in route governance, auditability, and environment discipline.

What this sharpens in the architecture inference:

- AML PROOF now appears to have at least two distinct failure handlers inside its public/app boundary:
  - a shared `_not-found` renderer for some promoted missing routes
  - a broader catch-all that falls into `/{locale}/login` and returns `200` for arbitrary unknown paths
- This is not just a metadata problem. Route-miss handling itself appears split across different ownership layers.
- It also suggests that auth-aware route middleware or catch-all matching can override normal not-found behavior for unknown paths, which is why arbitrary garbage routes land on login while known-but-broken promoted routes land on `_not-found`.

Additional boundary mapping shows the split is more specific than “random unknown path versus known broken path”.

Additional tested variants:

- arbitrary miss: `/en/does-not-exist-boundary-test`
- typos on known public marketing/SEO routes:
  - `/en/blogx`
  - `/en/howitworksx`
  - `/en/aml-softwarex`
- typos on known broken promoted routes:
  - `/en/pricing_termsx`
  - `/en/aml-dotaznikx`
- typo on a public bridge route:
  - `/en/client-formx`
- typo on the special public status route:
  - `/en/statusx`

Observed behavior:

- Most `en/...` misses resolve through the shared `_not-found` renderer with a real `404`
  - `/en/pricing_termsx`
  - `/en/aml-dotaznikx`
  - `/en/blogx`
  - `/en/howitworksx`
  - `/en/client-formx`
  - `/en/aml-softwarex`
  - plus the already-known `/en/pricing_terms` and `/en/aml-dotaznik`
- All of those `_not-found` cases share the same pattern:
  - `status 404`
  - `X-Matched-Path: /_not-found`
  - `html lang="en"`
  - canonical `https://amlproof.ai/en`
  - visible `Page Not Found`
- The login catch-all still captures at least some arbitrary or status-adjacent misses instead:
  - `/en/does-not-exist-boundary-test`
  - `/en/statusx`
- Those login-catch-all cases share the same weaker pattern:
  - `status 200`
  - `X-Matched-Path: /[locale]/login`
  - `html lang="cs"`
  - canonical `https://amlproof.ai/cs`
  - Czech homepage/login-style title
  - visible login markers instead of a not-found state

Why this sharpens the architecture inference further:

- The boundary is not “all unknown public URLs go to login”. Most typos under the main locale-marketing tree still hit `_not-found` correctly.
- The stronger current inference is that at least one separate matcher family, likely tied to auth-aware or special-path handling, can still hijack route misses into the localized login route.
- `statusx` is especially useful here because bare `/status` is already a known special implementation outside the dominant locale-marketing payload family. Its typo falling into login instead of `_not-found` strengthens the case that special-path ownership, not just generic unknownness, influences failure behavior.
- The arbitrary miss landing on login suggests there may also be a broader catch-all sitting outside the normal marketing route registry, but the fact that most route-family typos do not do this means the public failure model is more fragmented than previously stated.

A further auth-adjacent pass makes that boundary more precise.

Additional tested typos:

- login-adjacent:
  - `/en/loginx`
  - `/loginx`
  - `/cs/loginx`
- auth-gated workspace families:
  - `/en/continuex`
  - `/en/accountx`
  - `/en/reportx`
  - `/en/new_casex`
  - `/en/oe_trainingx`
- public bridge / placeholder / admin-adjacent families:
  - `/en/kyc-completex`
  - `/en/trainingx`
  - `/en/training_modulesx`
  - `/en/adminx`

Observed behavior:

- login-adjacent typos still hit ordinary `_not-found`
  - `/en/loginx`, `/loginx`, and `/cs/loginx` all returned:
    - `404`
    - `X-Matched-Path: /_not-found`
    - `html lang="en"`
    - canonical `https://amlproof.ai/en`
- public bridge / placeholder / admin-adjacent typos also hit ordinary `_not-found`
  - `/en/kyc-completex`
  - `/en/trainingx`
  - `/en/training_modulesx`
  - `/en/adminx`
- auth-gated workspace-family typos fall into the localized login catch-all instead
  - `/en/continuex`
  - `/en/accountx`
  - `/en/reportx`
  - `/en/new_casex`
  - `/en/oe_trainingx`
- those auth-family typo cases all returned the same weaker pattern:
  - `200`
  - `X-Matched-Path: /[locale]/login`
  - `html lang="cs"`
  - canonical `https://amlproof.ai/cs`
  - Czech homepage/login-style title and visible login markers

Why this sharpens the architecture inference further:

- The misleading login fallback now looks less like a generic special-route accident and more like an auth-gated workspace matcher behavior.
- Typos on routes that are normally protected by login middleware appear to be absorbed into the same locale-login surface instead of failing as route misses.
- By contrast, login-page typos, public bridge typos, placeholder-training typos, and even `adminx` still hit `_not-found`, which suggests the catch-all is not simply “anything auth-ish” but more specifically tied to a set of protected workspace route families.
- This strengthens the public architecture hypothesis that AML PROOF has a middleware or route-ownership branch for protected workspace paths, and that branch can swallow near-miss paths into login rather than delegating to a true not-found handler.

Why this matters competitively:

- A competitor can feel much more trustworthy simply by making route misses deterministic.
- Public unknown paths should return a real not-found surface with the correct status, locale, canonical/noindex policy, and no accidental login or homepage impersonation.
- Protected workspace route families need explicit near-miss tests too, because auth middleware can quietly turn bad URLs into misleading `200` login pages even when ordinary public typos are handled correctly.

A broader pass across governance, billing, case-operation, and internal route families shows that the protected-workspace matcher is not a tiny exception. It appears to cover most of the non-public application namespace.

Additional tested typos:

- case/billing/account families:
  - `/en/old_casesx`
  - `/en/cancel_subscriptionx`
- obliged-entity / governance families:
  - `/en/obliged_entityx`
  - `/en/oe_profilex`
  - `/en/oe_aml_policyx`
  - `/en/oe_bwrax`
  - `/en/oe_cdd_kycx`
  - `/en/oe_mlrox`
  - `/en/oe_outsourcingx`
  - `/en/oe_risk_apetitex`
  - `/en/oe_str_sarx`
  - `/en/oe_internal_policyx`
- internal/dev families:
  - `/en/devx`
  - `/en/dev-testx`
  - `/en/launchx`

Observed behavior:

- Nearly all of those auth-gated or internal-family typos fall into the localized login catch-all:
  - `/en/old_casesx`
  - `/en/cancel_subscriptionx`
  - `/en/obliged_entityx`
  - `/en/oe_profilex`
  - `/en/oe_aml_policyx`
  - `/en/oe_bwrax`
  - `/en/oe_cdd_kycx`
  - `/en/oe_mlrox`
  - `/en/oe_outsourcingx`
  - `/en/oe_risk_apetitex`
  - `/en/oe_str_sarx`
  - `/en/oe_internal_policyx`
  - `/en/devx`
  - `/en/dev-testx`
- All of those share the same weak pattern:
  - `200`
  - `X-Matched-Path: /[locale]/login`
  - `html lang="cs"`
  - canonical `https://amlproof.ai/cs`
  - visible login markers instead of a not-found state
- One internal-family exception tested this turn, `/en/launchx`, still resolves through ordinary `_not-found`:
  - `404`
  - `X-Matched-Path: /_not-found`
  - `html lang="en"`
  - canonical `https://amlproof.ai/en`

Why this sharpens the architecture inference further:

- The login-catch-all behavior is not limited to a couple of isolated protected routes. It appears to span most case-operation, billing, obliged-entity governance, and dev/test route families.
- That strongly suggests these namespaces are grouped behind one auth-aware matcher or middleware branch that swallows near-miss paths into `/{locale}/login` instead of treating them as route misses.
- `launchx` is useful because it shows the internal namespace is not fully uniform. Some internal-looking routes still sit outside that protected matcher and fall to ordinary `_not-found`.
- This means AML PROOF likely has at least two separate non-public ownership branches:
  - a broad protected-workspace branch that resolves route misses into localized login
  - another branch, or thinner exception path, where misses still reach `_not-found`

A follow-up pass on the remaining operator-looking families makes that split more concrete.

Additional tested routes:

- actual operator-looking routes:
  - `/en/launch`
  - `/en/admin`
  - `/en/dev`
  - `/en/dev-test`
- versioned launch variants from the public route inventory:
  - `/en/launch-v1-92c3-0299-7c18-7eef`
  - `/en/launch-v1-92c3-0299-7c18-7eefx`
  - `/en/launch-v1-92c3`
- typo control:
  - `/en/launchxx`

Observed behavior:

- `/en/launch` is a real localized route family, not just a typo-adjacent exception
  - returns `200`
  - `X-Matched-Path: /[locale]/launch`
  - `html lang="en"`
  - canonical `https://amlproof.ai/en`
  - visible login markers are present, but the route is not going through `/{locale}/login`
- `/en/admin` behaves similarly
  - returns `200`
  - `X-Matched-Path: /[locale]/admin`
  - `html lang="en"`
  - canonical `https://amlproof.ai/en`
  - visible login markers are present, but the route is not going through `/{locale}/login`
- `/en/dev` and `/en/dev-test` do not resolve as their own route families
  - both return `200`
  - both match `X-Matched-Path: /[locale]/login`
  - both render Czech login/homepage metadata
- the versioned launch route exposed in `robots.txt` appears dead
  - `/en/launch-v1-92c3-0299-7c18-7eef` returns `404` through `/_not-found`
  - typo variants `/en/launch-v1-92c3-0299-7c18-7eefx` and `/en/launch-v1-92c3` also return `404` through `/_not-found`
- `/en/launchxx` also returns `404` through `/_not-found`

Why this sharpens the architecture inference further:

- The non-public surface is split more finely than “protected matcher versus not-found.” There are now at least three distinguishable operator-facing behaviors:
  - protected workspace families that swallow misses into `/{locale}/login`
  - real localized operator routes such as `/[locale]/launch` and `/[locale]/admin`
  - dead or retired operator-looking inventory such as the versioned `launch-v1-92c3-0299-7c18-7eef` route, which now goes straight to `_not-found`
- This suggests AML PROOF's internal/operator route inventory is not governed by one registry or one middleware policy.
- The `launch` family is especially revealing: the short `/launch` route is alive as its own localized route, while the more specific versioned `launch-v1-92c3-0299-7c18-7eef` route named in `robots.txt` appears retired or disconnected.
- That is another example of public route inventory drifting out of sync with live route ownership, similar to the SEO landing-page mismatches but now inside the operator-facing namespace.

A follow-up pass on the live `launch` and `admin` families sharpens the split again.

Additional tested routes:

- live route candidates and their root/localized forms:
  - `/en/admin`, `/admin`, `/cs/admin`
  - `/en/launch`, `/launch`, `/cs/launch`
- typo controls:
  - `/en/adminx`, `/adminx`, `/cs/adminx`
  - `/en/launchx`, `/launchx`, `/cs/launchx`

Observed behavior:

- `/en/admin` is a real localized route family
  - returns `200`
  - `X-Matched-Path: /[locale]/admin`
  - `html lang="en"`
  - canonical `https://amlproof.ai/en`
  - visible login markers are present, but the route is not going through `/{locale}/login`
- root `/admin` is the Czech/default-locale counterpart
  - returns `200`
  - `X-Matched-Path: /[locale]/admin`
  - `html lang="cs"`
  - canonical `https://amlproof.ai/cs`
- `/cs/admin` does not resolve as a stable localized page
  - returns `307`
  - redirects to `/admin`
- `/en/adminx` and root `/adminx` fail cleanly
  - both return `404`
  - both match `/_not-found`
- the `launch` family behaves the same way
  - `/en/launch` returns `200` via `/[locale]/launch`
  - root `/launch` returns `200` via `/[locale]/launch`
  - `/cs/launch` returns `307` to `/launch`
  - `/en/launchx` and root `/launchx` return clean `404` via `/_not-found`

Why this sharpens the architecture inference further:

- `admin` and `launch` are not just arbitrary path exceptions. They behave like real route families with their own localized resolver entries and ordinary typo-to-404 handling.
- That makes them meaningfully different from the protected workspace families where near-miss paths collapse into the localized login route.
- The split is now clearer:
  - protected workspace families: auth middleware absorbs typos into login
  - live operator route families: route exists as its own localized family and typos fail through `_not-found`
  - retired operator inventory: versioned launch route names remain in public inventory but no longer resolve
- The `/cs/admin` and `/cs/launch` behavior adds another layer of drift. Even when the operator family is live, the explicit Czech localized entry path is not canonical in its own right and just normalizes to the root path.
- That means operator route localization is also not governed by the same fully explicit locale contract one would expect from a carefully managed route registry.

A follow-up pass on `dev`, `dev-test`, and the retired `launch-v1-*` family makes those ownership layers more distinct.

Additional tested routes:

- protected operator/dev candidates:
  - `/en/dev`, `/dev`, `/cs/dev`
  - `/en/dev-test`, `/dev-test`, `/cs/dev-test`
- retired versioned operator inventory:
  - `/en/launch-v1-92c3-0299-7c18-7eef`
  - `/launch-v1-92c3-0299-7c18-7eef`
  - `/cs/launch-v1-92c3-0299-7c18-7eef`

Observed behavior:

- `dev` and `dev-test` are auth-first across every tested entry path
  - `/en/dev`, `/dev`, and `/cs/dev` all return `307` to `/cs/login?callbackUrl=...`
  - `/en/dev-test`, `/dev-test`, and `/cs/dev-test` all return `307` to `/cs/login?callbackUrl=...`
  - unlike live `admin` and `launch`, these families do not expose their own localized route handler and do not show ordinary `_not-found` typo behavior at the route boundary
- the retired versioned `launch-v1-*` family behaves differently again
  - `/en/launch-v1-92c3-0299-7c18-7eef` returns `404` through `/_not-found`
  - root `/launch-v1-92c3-0299-7c18-7eef` also returns `404` through `/_not-found`
  - `/cs/launch-v1-92c3-0299-7c18-7eef` does not fail directly, it returns `307` to root `/launch-v1-92c3-0299-7c18-7eef`, which then fails through `/_not-found`

Why this sharpens the architecture inference further:

- AML PROOF's operator-facing namespace now shows three clearly different ownership contracts:
  - live localized operator families, such as `admin` and `launch`, with their own route handlers and clean typo-to-404 behavior
  - auth-owned operator/dev families, such as `dev` and `dev-test`, where every entry path is intercepted before route resolution and sent to localized login
  - retired or stale operator inventory, such as `launch-v1-92c3-0299-7c18-7eef`, where `/en/...` and root fail as ordinary `_not-found` but `/cs/...` still performs locale normalization first
- That last point matters because even the dead operator inventory is still partially attached to the locale-normalization layer.
- So the drift is not only about which routes are live or dead. It is also about which route families are still registered in locale normalization, which are owned by auth middleware, and which have their own direct route handlers.
- This is stronger evidence that AML PROOF does not have one explicit registry for operator route lifecycle, locale behavior, and auth behavior. Different subsystems appear to own different pieces of that decision.

A focused pass on the obliged-entity governance routes makes the auth-owned layer even clearer.

Additional tested routes:

- apparent obliged-entity governance families:
  - `/en/oe_profile`, `/oe_profile`, `/cs/oe_profile`
  - `/en/oe_aml_policy`, `/oe_aml_policy`, `/cs/oe_aml_policy`
  - `/en/oe_internal_policy`, `/oe_internal_policy`, `/cs/oe_internal_policy`
- typo controls:
  - `/en/oe_profilex`, `/oe_profilex`
  - `/en/oe_aml_policyx`, `/oe_aml_policyx`
  - `/en/oe_internal_policyx`, `/oe_internal_policyx`

Observed behavior:

- all tested real `oe_*` governance routes are auth-first across every tested entry path
  - every `/en/...`, root, and `/cs/...` variant returns `307` to `/cs/login?callbackUrl=...`
  - this includes `oe_profile`, `oe_aml_policy`, and `oe_internal_policy`
- their typo variants are also auth-first
  - `/en/oe_profilex`, `/oe_profilex`, `/en/oe_aml_policyx`, `/oe_aml_policyx`, `/en/oe_internal_policyx`, and `/oe_internal_policyx` all return `307` to localized login as well
- unlike live `admin` and `launch`, these routes do not expose their own localized route handler at the public boundary
- unlike the retired `launch-v1-*` family, they also do not fail through ordinary `_not-found` first

Why this sharpens the architecture inference further:

- The obliged-entity governance family appears to be fully auth-owned before route validation happens.
- That matters because the behavior covers both real route names and obvious typos. At the public boundary, AML PROOF is not distinguishing "protected existing route" from "protected nonexistent near-miss" for these governance families.
- This makes the auth-owned layer broader and more aggressive than the earlier `dev` and `dev-test` examples suggested. It is not just a dev/internal corner, it includes core compliance-governance route families.
- The operator/app-facing split is now more precise:
  - live route-first families: `admin`, `launch`
  - auth-first families: `dev`, `dev-test`, `oe_profile`, `oe_aml_policy`, `oe_internal_policy`
  - stale route-first families with locale-normalization residue: `launch-v1-*`
- That is a strong public signal that route existence, route protection, and locale normalization are being decided by different subsystems with different precedence rules.

A follow-up pass on case and billing routes shows the same auth-first pattern extending beyond governance.

Additional tested routes:

- case workflow families:
  - `/en/new_case`, `/new_case`
  - `/en/old_cases`, `/old_cases`
  - `/en/report`, `/report`
- billing/account families:
  - `/en/account`, `/account`
  - `/en/cancel_subscription`, `/cancel_subscription`
- typo controls:
  - `/en/new_casex`, `/new_casex`
  - `/en/old_casesx`, `/old_casesx`
  - `/en/reportx`, `/reportx`
  - `/en/accountx`, `/accountx`
  - `/en/cancel_subscriptionx`, `/cancel_subscriptionx`

Observed behavior:

- all tested real case and billing routes are auth-first at the public boundary
  - every tested variant returns `307` to `/cs/login?callbackUrl=...`
  - this includes `new_case`, `old_cases`, `report`, `account`, and `cancel_subscription`
- their typo variants are also auth-first
  - every tested typo variant also returns `307` to localized login rather than failing through `_not-found`
- unlike live `admin` and `launch`, these route families do not expose their own localized route handlers publicly
- unlike the dead `launch-v1-*` family, they also do not preserve ordinary not-found behavior at the route boundary

Why this sharpens the architecture inference further:

- The auth-first layer is now clearly broader than governance alone. It spans core compliance-governance routes, case workflow routes, and billing/account routes.
- That means a large share of AML PROOF's authenticated workspace appears to be protected before route-existence checks are made visible at the public boundary.
- The public behavior now supports a stronger architecture model:
  - live route-first operator families: `admin`, `launch`
  - broad auth-first workspace families: `dev`, `dev-test`, `oe_profile`, `oe_aml_policy`, `oe_internal_policy`, `new_case`, `old_cases`, `report`, `account`, `cancel_subscription`
  - stale route-first inventory with locale-normalization residue: `launch-v1-*`
- This is stronger evidence that AML PROOF has no single public-facing contract for protected route misses. Different families are being intercepted at different layers, and a large protected surface currently hides route mistakes inside login redirects.

A final pass across the remaining obliged-entity setup routes suggests this auth-first behavior covers the whole visible governance block, not just a subset.

Additional tested routes:

- remaining obliged-entity setup/governance families:
  - `/en/oe_bwra`, `/oe_bwra`
  - `/en/oe_cdd_kyc`, `/oe_cdd_kyc`
  - `/en/oe_mlro`, `/oe_mlro`
  - `/en/oe_outsourcing`, `/oe_outsourcing`
  - `/en/oe_risk_apetite`, `/oe_risk_apetite`
  - `/en/oe_str_sar`, `/oe_str_sar`
  - `/en/oe_training`, `/oe_training`
  - `/en/obliged_entity`, `/obliged_entity`
- typo controls:
  - `/en/oe_bwrax`, `/oe_bwrax`
  - `/en/oe_cdd_kycx`, `/oe_cdd_kycx`
  - `/en/oe_mlrox`, `/oe_mlrox`
  - `/en/oe_outsourcingx`, `/oe_outsourcingx`
  - `/en/oe_risk_apetitex`, `/oe_risk_apetitex`
  - `/en/oe_str_sarx`, `/oe_str_sarx`
  - `/en/oe_trainingx`, `/oe_trainingx`
  - `/en/obliged_entityx`, `/obliged_entityx`

Observed behavior:

- every tested real route returns `307` to `/cs/login?callbackUrl=...`
- every tested typo variant also returns `307` to localized login
- none of these routes expose a public localized route handler
- none of these routes fail through ordinary `_not-found` at the public boundary

Why this sharpens the architecture inference further:

- The visible obliged-entity block exposed in `robots.txt` now appears uniformly auth-first.
- This is important because it means the pattern is not just hitting a few governance pages with special middleware. It likely reflects one broad protected workspace layer for obliged-entity setup and policy management.
- At the public boundary, AML PROOF currently does not distinguish route hits from route typos across the whole tested obliged-entity family.
- That strengthens the working architecture split to:
  - live route-first operator families: `admin`, `launch`
  - broad auth-first workspace families: the full tested obliged-entity block (`oe_*`, `obliged_entity`), case workflow (`new_case`, `old_cases`, `report`), billing/account (`account`, `cancel_subscription`), plus `dev` and `dev-test`
  - stale route-first inventory with locale-normalization residue: `launch-v1-*`
- Public evidence now suggests the question is no longer whether auth-first behavior is broad. It is whether any meaningful protected workspace family still preserves true miss behavior at all.

A fresh comparison against generic workspace nouns sharpens that conclusion further.

Additional tested routes:

- generic protected-looking nouns across locale entry points:
  - `/en/organizations`, `/organizations`, `/cs/organizations`
  - `/en/cases`, `/cases`, `/cs/cases`
  - `/en/clients`, `/clients`, `/cs/clients`
- obvious typo controls for the same noun families:
  - `/en/organizationz`, `/organizationz`, `/cs/organizationz`
  - `/en/casess`, `/casess`, `/cs/casess`
  - `/en/clientz`, `/clientz`, `/cs/clientz`

Observed behavior:

- every tested real-looking noun route returns `307` to `/cs/login?callbackUrl=...`
- every tested typo route also returns the same `307` to localized login
- callback preservation mirrors the input path exactly in all cases, for example:
  - `/en/organizations` -> `/cs/login?callbackUrl=%2Fen%2Forganizations`
  - `/en/organizationz` -> `/cs/login?callbackUrl=%2Fen%2Forganizationz`
  - `/cases` -> `/cs/login?callbackUrl=%2Fcases`
  - `/casess` -> `/cs/login?callbackUrl=%2Fcasess`
  - `/cs/clients` -> `/cs/login?callbackUrl=%2Fcs%2Fclients`
  - `/cs/clientz` -> `/cs/login?callbackUrl=%2Fcs%2Fclientz`

Why this sharpens the architecture inference further:

- the auth-first behavior is no longer limited to specific public route names exposed in `robots.txt`
- even generic app-workspace nouns and equally invalid near-miss variants are captured by the same login boundary before ordinary miss handling appears
- that makes a simple explicit-route allowlist less likely as the sole mechanism; the public evidence fits a broader namespace matcher or middleware rule that treats large swaths of app-like paths as protected first and unresolved second
- in practical product terms, the public boundary is leaking less information about which workspace routes actually exist than about which namespaces are considered app territory at all

A broader noun-family pass shows the same auth-first impersonation also covers more workflow-like namespaces, not just the earlier governance and case nouns.

Additional tested routes:

- more real-looking workspace nouns at root:
  - `/clients`, `/cases`, `/documents`, `/monitoring`, `/risk`
- obvious typo controls for the same noun families at root:
  - `/clientsx`, `/casesx`, `/documentsx`, `/monitoringx`, `/riskx`
- explicit English-prefixed variants for a subset of those same families:
  - `/en/clients`, `/en/cases`, `/en/documents`
  - `/en/clientsx`, `/en/casesx`, `/en/documentsx`

Observed behavior:

- every tested real-looking route returns `200` only after resolving to localized login with preserved callback state
  - `/clients` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fclients`
  - `/cases` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fcases`
  - `/documents` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments`
  - `/monitoring` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring`
  - `/risk` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk`
- every tested typo sibling also resolves through the exact same login mechanism with the typo preserved verbatim
  - `/clientsx` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fclientsx`
  - `/casesx` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fcasesx`
  - `/documentsx` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocumentsx`
  - `/monitoringx` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoringx`
  - `/riskx` -> `https://amlproof.ai/cs/login?callbackUrl=%2Friskx`
- explicit English-prefixed variants do not improve route validation
  - `/en/clients` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fclients`
  - `/en/clientsx` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fclientsx`
  - `/en/cases` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fcases`
  - `/en/casesx` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fcasesx`
  - `/en/documents` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments`
  - `/en/documentsx` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocumentsx`

Why this sharpens the architecture inference further:

- the login-as-not-found behavior now clearly spans governance nouns, case nouns, document nouns, monitoring nouns, and generic risk nouns
- that makes the protected-workspace matcher look broader than a narrow list of known app routes; it behaves more like a coarse namespace classifier for anything that resembles internal workflow vocabulary
- locale prefixing does not cause stricter validation, because `/en/...` variants of both real-looking and obviously invalid workspace nouns are preserved into `callbackUrl` just as mechanically as root variants
- from a product-trust perspective, this is worse than a plain auth gate: it teaches evaluators that large parts of the workspace namespace, including typos, are plausibly real merely because login is willing to carry them forward

A query-shape pass shows those broader workspace nouns are also preserved mechanically at the query-contract layer.

Additional tested routes:

- root workspace nouns with malformed or arbitrary query state:
  - `/documents?junk=1`
  - `/documents?next=`
  - `/documents?foo=1&foo=2`
  - `/monitoring?junk=1`
  - `/monitoring?next=`
  - `/monitoring?foo=1&foo=2`
  - `/risk?junk=1`
  - `/risk?next=`
  - `/risk?foo=1&foo=2`
- explicit English-prefixed variants with junk or path-shaped query state:
  - `/en/documents?junk=1`
  - `/en/monitoring?foo=%2Fbar&x=1`
  - `/en/risk?foo=1&foo=2`

Observed behavior:

- every tested query-bearing route resolves to localized login with the full query string preserved inside `callbackUrl`
  - `/documents?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%3Fjunk%3D1`
  - `/documents?next=` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%3Fnext%3D`
  - `/documents?foo=1&foo=2` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%3Ffoo%3D1%26foo%3D2`
  - `/monitoring?foo=1&foo=2` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%3Ffoo%3D1%26foo%3D2`
  - `/risk?next=` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%3Fnext%3D`
  - `/en/monitoring?foo=%2Fbar&x=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%3Ffoo%3D%252Fbar%26x%3D1`
  - `/en/risk?foo=1&foo=2` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk%3Ffoo%3D1%26foo%3D2`
- the preserved callback is not limited to one simple junk key
  - empty-value shapes like `?next=` survive intact
  - repeated-key shapes like `?foo=1&foo=2` survive intact
  - encoded slash-shaped values like `?foo=%2Fbar&x=1` survive intact after another layer of encoding in `callbackUrl`

Why this sharpens the architecture inference further:

- the broader protected-workspace families are query-coarse in exactly the same way earlier governance routes were query-coarse
- this makes a route-specific pre-auth query contract even less likely, because empty values, repeated keys, and path-shaped values are all being preserved rather than rejected, normalized, or stripped
- the public evidence now fits one broad login-recovery wrapper that accepts path-and-query bundles across large workflow-like namespaces, instead of validating exact route plus allowed query schema before auth handling
- in trust terms, the login boundary is not just impersonating route existence, it is also impersonating workflow-state legitimacy by carrying malformed query state forward as if it might be meaningful after login

A mixed-case query-key pass shows the broader workflow nouns are not even normalized on duplicate key naming before callback preservation.

Additional tested routes:

- root workspace nouns with mixed-case duplicate query keys:
  - `/documents?next=a&Next=b`
  - `/documents?foo=1&Foo=2`
  - `/monitoring?next=a&Next=b`
  - `/monitoring?foo=1&Foo=2`
  - `/risk?next=a&Next=b`
  - `/risk?foo=1&Foo=2`
- explicit English-prefixed variants:
  - `/en/documents?next=a&Next=b`
  - `/en/monitoring?foo=1&Foo=2`
  - `/en/risk?next=a&Next=b`

Observed behavior:

- every tested mixed-case duplicate-key variant resolves to localized login with the full original query preserved verbatim inside `callbackUrl`
  - `/documents?next=a&Next=b` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%3Fnext%3Da%26Next%3Db`
  - `/documents?foo=1&Foo=2` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%3Ffoo%3D1%26Foo%3D2`
  - `/monitoring?foo=1&Foo=2` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%3Ffoo%3D1%26Foo%3D2`
  - `/risk?next=a&Next=b` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%3Fnext%3Da%26Next%3Db`
  - `/en/monitoring?foo=1&Foo=2` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%3Ffoo%3D1%26Foo%3D2`
  - `/en/risk?next=a&Next=b` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk%3Fnext%3Da%26Next%3Db`
- there is no visible sign of canonicalization or conflict resolution before login handoff
  - `next` and `Next` survive together
  - `foo` and `Foo` survive together

Why this sharpens the architecture inference further:

- the login boundary is not only accepting arbitrary query state, it is also preserving mixed-case duplicate-key ambiguity without any visible normalization
- that makes a route-aware pre-auth query contract even less plausible, because workflows that truly model query parameters normally decide whether key names are case-sensitive, aliased, or invalid before carrying them into continuation state
- the public evidence therefore fits an even looser callback wrapper: path-and-query material is being preserved largely as received, across broader workflow namespaces, rather than being interpreted against a route-specific state schema
- in trust terms, this further weakens the boundary between legitimate workflow continuation and malformed URL garbage, because the login layer treats both as equally plausible state bundles

A punctuation-mutation pass shows the broader workflow nouns also preserve trailing-period identifier variants raw.

Additional tested routes:

- root punctuation-mutated broader workflow nouns:
  - `/documents.`
  - `/documents.?junk=1`
  - `/monitoring.`
  - `/monitoring.?junk=1`
  - `/risk.`
  - `/risk.?junk=1`
- explicit English-prefixed variants:
  - `/en/documents.?junk=1`
  - `/en/monitoring.?junk=1`
  - `/en/risk.?junk=1`

Observed behavior:

- every tested trailing-period variant resolves to localized login with the punctuation-mutated identifier preserved verbatim inside `callbackUrl`
  - `/documents.` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments.`
  - `/documents.?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments.%3Fjunk%3D1`
  - `/monitoring.` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring.`
  - `/monitoring.?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring.%3Fjunk%3D1`
  - `/risk.` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk.`
  - `/risk.?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk.%3Fjunk%3D1`
  - `/en/documents.?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments.%3Fjunk%3D1`
  - `/en/monitoring.?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring.%3Fjunk%3D1`
  - `/en/risk.?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk.%3Fjunk%3D1`
- there is no visible sign that punctuation-mutated identifiers are normalized, stripped, or rejected before auth handoff

Why this sharpens the architecture inference further:

- the broader workflow namespaces inherit the same punctuation-variant weakness already seen on core protected families like `account`, `report`, and `oe_profile`
- that makes the protected boundary look less like a narrow set of exceptions and more like one reusable auth-first callback mechanism shared across much of the internal route space
- combined with the earlier typo, query, case, and encoded-separator evidence, this further supports the conclusion that AML PROOF is preserving malformed route identity far more readily than a strict exact-route validator would
- in trust terms, punctuation-mutated workflow nouns still look endorsed as plausible post-login destinations, which makes the product boundary feel mechanically permissive rather than deliberately governed

A repeated-slash pass shows the broader workflow nouns follow the same normalize-then-preserve pattern already seen elsewhere.

Additional tested routes:

- root repeated-slash variants under broader workflow nouns:
  - `/documents///extra`
  - `/documents///extra?junk=1`
  - `/monitoring///extra`
  - `/monitoring///extra?junk=1`
  - `/risk///extra`
  - `/risk///extra?junk=1`
- explicit English-prefixed variants:
  - `/en/documents///extra?junk=1`
  - `/en/monitoring///extra?junk=1`
  - `/en/risk///extra?junk=1`

Observed behavior:

- every tested repeated-slash variant resolves to localized login with a normalized callback target rather than the raw malformed path
  - `/documents///extra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2Fextra`
  - `/documents///extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2Fextra%3Fjunk%3D1`
  - `/monitoring///extra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%2Fextra`
  - `/monitoring///extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%2Fextra%3Fjunk%3D1`
  - `/risk///extra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%2Fextra`
  - `/risk///extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%2Fextra%3Fjunk%3D1`
  - `/en/documents///extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%2Fextra%3Fjunk%3D1`
  - `/en/monitoring///extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%2Fextra%3Fjunk%3D1`
  - `/en/risk///extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk%2Fextra%3Fjunk%3D1`
- this shows repeated slash cleanup is happening before callback generation
- but the cleaned deeper destinations, such as `/documents/extra` or `/en/risk/extra?junk=1`, are still treated as plausible login return targets instead of being rejected as protected misses

Why this sharpens the architecture inference further:

- the broader workflow families now show the same two-step weakness already visible in dot-segment handling: some URL cleanup exists, but it is not followed by strict exact-route validation
- this makes the protected boundary look even more like a normalize-then-preserve wrapper than a true route registry gate
- importantly, the system is not merely echoing malformed input. It is transforming malformed input into cleaner-looking callback targets and still treating those normalized deeper paths as plausible continuation state
- in trust terms, that is arguably worse than raw preservation, because normalization can make an invalid destination look more legitimate before login without ever proving the route is real

A semicolon path-parameter pass shows the broader workflow nouns also preserve matrix-style path mutations raw.

Additional tested routes:

- root semicolon path-parameter variants under broader workflow nouns:
  - `/documents;foo=1`
  - `/documents;foo=1?junk=1`
  - `/monitoring;foo=1`
  - `/monitoring;foo=1?junk=1`
  - `/risk;foo=1`
  - `/risk;foo=1?junk=1`
- explicit English-prefixed variants:
  - `/en/documents;foo=1?junk=1`
  - `/en/monitoring;foo=1?junk=1`
  - `/en/risk;foo=1?junk=1`

Observed behavior:

- every tested semicolon variant resolves to localized login with the matrix-style path material preserved verbatim inside `callbackUrl`
  - `/documents;foo=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%3Bfoo%3D1`
  - `/documents;foo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%3Bfoo%3D1%3Fjunk%3D1`
  - `/monitoring;foo=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%3Bfoo%3D1`
  - `/monitoring;foo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%3Bfoo%3D1%3Fjunk%3D1`
  - `/risk;foo=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%3Bfoo%3D1`
  - `/risk;foo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%3Bfoo%3D1%3Fjunk%3D1`
  - `/en/documents;foo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%3Bfoo%3D1%3Fjunk%3D1`
  - `/en/monitoring;foo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%3Bfoo%3D1%3Fjunk%3D1`
  - `/en/risk;foo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk%3Bfoo%3D1%3Fjunk%3D1`
- there is no visible sign that semicolon path-parameter material is stripped, normalized away, or rejected before auth handoff

Why this sharpens the architecture inference further:

- the broader workflow namespaces now inherit the same path-parameter weakness already seen on the earlier core protected families
- that further strengthens the idea that one reusable auth-first callback mechanism is sitting in front of large parts of the internal route space, rather than a tighter family-by-family route registry
- combined with the typo, punctuation, query, repeated-slash, and encoded-separator findings, this makes the protected boundary look consistently permissive toward malformed route identity across multiple input classes
- in trust terms, matrix-style garbage still looks like plausible workflow continuation state, which makes login recovery feel far more accepting of malformed paths than a regulated workflow product should be

A follow-up pass on malformed nested subpaths makes the callback-preservation problem look even broader.

Additional tested routes:

- nested junk under known protected families:
  - `/en/account/extra`, `/account/extra`, `/cs/account/extra`
  - `/en/report/extra`, `/report/extra`, `/cs/report/extra`
  - `/en/oe_profile/extra`, `/oe_profile/extra`, `/cs/oe_profile/extra`
- nested junk under generic protected-looking nouns:
  - `/en/organizations/extra`, `/organizations/extra`, `/cs/organizations/extra`

Observed behavior:

- every tested nested subpath returns `307` to `/cs/login?callbackUrl=...`
- callback preservation again mirrors the full invalid input path exactly, for example:
  - `/en/account/extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2Fextra`
  - `/report/extra` -> `/cs/login?callbackUrl=%2Freport%2Fextra`
  - `/cs/oe_profile/extra` -> `/cs/login?callbackUrl=%2Fcs%2Foe_profile%2Fextra`
  - `/organizations/extra` -> `/cs/login?callbackUrl=%2Forganizations%2Fextra`
- this behavior is the same across billing, reporting, obliged-entity governance, and generic workspace-like namespaces

Why this sharpens the architecture inference further:

- the auth boundary is not only preserving sibling typos or plausible single-segment nouns, it is also preserving obviously invalid deeper paths as if they were legitimate post-login destinations
- that makes exact route-resolution-before-login look even less likely; the public evidence now fits a coarse namespace or prefix matcher that absorbs deeper path junk too
- in trust terms, this turns the login boundary into a route-validity impersonator, because deeply malformed workspace paths are treated as recoverable destinations rather than protected misses

A follow-up pass on malformed query strings shows the same mechanical preservation at the query layer too.

Additional tested routes:

- known protected families with junk query state:
  - `/account?junk=1`
  - `/en/account?foo=%2Fbar&x=1`
  - `/report?junk=1`
  - `/en/report?foo=%2Fbar&x=1`
  - `/oe_profile?junk=1`
  - `/en/oe_profile?foo=%2Fbar&x=1`
- generic protected-looking namespace with junk query state:
  - `/organizations?junk=1`
  - `/en/organizations?foo=%2Fbar&x=1`

Observed behavior:

- every tested query variant returns `307` to `/cs/login?callbackUrl=...`
- callback preservation includes the full query string, not just the path, for example:
  - `/account?junk=1` -> `/cs/login?callbackUrl=%2Faccount%3Fjunk%3D1`
  - `/en/account?foo=%2Fbar&x=1` -> `/cs/login?callbackUrl=%2Fen%2Faccount%3Ffoo%3D%252Fbar%26x%3D1`
  - `/report?junk=1` -> `/cs/login?callbackUrl=%2Freport%3Fjunk%3D1`
  - `/en/organizations?foo=%2Fbar&x=1` -> `/cs/login?callbackUrl=%2Fen%2Forganizations%3Ffoo%3D%252Fbar%26x%3D1`
- decoding the preserved callback yields the original malformed query-bearing destination, including slash-shaped values such as `/en/account?foo=/bar&x=1`

Why this sharpens the architecture inference further:

- the auth boundary is not just path-coarse, it is also query-coarse: arbitrary query material is being wrapped into the same endorsed post-login destination format
- that makes route-validation-before-login look weaker still, because even irrelevant or malformed-looking query state is preserved rather than dropped or normalized against a route-specific contract
- the public evidence now fits a broad login-recovery wrapper that preserves whatever path-and-query bundle it receives inside protected-looking namespaces, instead of validating exact route + query shape first

A further pass on encoded separator variants shows the same mechanical preservation after one more layer of encoding.

Additional tested routes:

- encoded slash variants:
  - `/account%2Fextra`
  - `/en/account%2Fextra`
  - `/oe_profile%2Fextra?junk=1`
  - `/organizations%2Fextra`
- encoded backslash variants:
  - `/report%5Cextra`
  - `/en/report%5Cextra`
  - `/en/oe_profile%5Cextra?junk=1`
  - `/en/organizations%5Cextra?junk=1`

Observed behavior:

- every tested encoded-separator variant returns `307` to `/cs/login?callbackUrl=...`
- callback preservation keeps the encoded form inside the redirect, for example:
  - `/account%2Fextra` -> `/cs/login?callbackUrl=%2Faccount%252Fextra`
  - `/report%5Cextra` -> `/cs/login?callbackUrl=%2Freport%255Cextra`
  - `/oe_profile%2Fextra?junk=1` -> `/cs/login?callbackUrl=%2Foe_profile%252Fextra%3Fjunk%3D1`
  - `/en/organizations%5Cextra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Forganizations%255Cextra%3Fjunk%3D1`
- decoding the preserved callback yields malformed deeper destinations such as:
  - `/account/extra`
  - `/report\extra`
  - `/oe_profile/extra?junk=1`
  - `/en/organizations\extra?junk=1`

Why this sharpens the architecture inference further:

- the auth boundary is not only preserving malformed literal paths and junk query state, it is also preserving encoded separator material that decodes into deeper invalid path forms
- that pushes the evidence further toward a wrapper that preserves input shape mechanically, rather than a route boundary that decodes, normalizes, and validates protected destinations before login
- the login callback layer therefore looks weaker not only at exact-route matching, but also at decoded-normalized path safety

A follow-up pass on dot-segment variants shows a slightly different but still problematic behavior: those paths are normalized before callback preservation, yet the normalized result is still treated as a recoverable login destination.

Additional tested routes:

- literal dot-segment variants:
  - `/account/../extra`
  - `/en/account/../extra`
  - `/report/../extra?junk=1`
  - `/en/report/../extra?junk=1`
  - `/organizations/../extra`
- encoded dot-segment variants:
  - `/oe_profile/%2e%2e/extra`
  - `/en/oe_profile/%2e%2e/extra?junk=1`
  - `/en/organizations/%2e%2e/extra?junk=1`

Observed behavior:

- every tested dot-segment variant returns `307` to `/cs/login?callbackUrl=...`
- unlike the earlier encoded-separator cases, the callback does not preserve the original malformed shape, it preserves the normalized result instead:
  - `/account/../extra` -> `/cs/login?callbackUrl=%2Fextra`
  - `/en/account/../extra` -> `/cs/login?callbackUrl=%2Fen%2Fextra`
  - `/report/../extra?junk=1` -> `/cs/login?callbackUrl=%2Fextra%3Fjunk%3D1`
  - `/oe_profile/%2e%2e/extra` -> `/cs/login?callbackUrl=%2Fextra`
  - `/en/oe_profile/%2e%2e/extra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Fextra%3Fjunk%3D1`
- this indicates dot-segment normalization is happening before the callback is emitted
- but the normalized destination, such as `/extra` or `/en/extra?junk=1`, is still treated as a valid-looking login return target rather than being rejected as a protected miss

Why this sharpens the architecture inference further:

- AML PROOF does appear to normalize some malformed input before building `callbackUrl`, so the system is not purely preserving raw input shape in every case
- however, normalization alone is not serving as a safety boundary, because the normalized result still flows into the same login-recovery contract without exact route validation
- this points to a two-step weakness: some path cleanup exists, but it is followed by a broad callback-preservation layer that still does not verify whether the normalized protected destination is actually supported

A follow-up pass on route-case mutations shows a different inconsistency again: case-mutated protected paths are preserved raw, not normalized.

Additional tested routes:

- case-mutated protected-family variants:
  - `/Account`
  - `/ACCOUNT`
  - `/en/Account`
  - `/en/ACCOUNT?junk=1`
  - `/Report`
  - `/REPORT?junk=1`
  - `/Oe_Profile`
  - `/en/OE_PROFILE?junk=1`
- case-mutated generic workspace-like variants:
  - `/Organizations`
  - `/en/ORGANIZATIONS?junk=1`

Observed behavior:

- every tested case-mutated variant returns `307` to `/cs/login?callbackUrl=...`
- unlike the dot-segment cases, the callback preserves the original case-mutated shape exactly, for example:
  - `/Account` -> `/cs/login?callbackUrl=%2FAccount`
  - `/ACCOUNT` -> `/cs/login?callbackUrl=%2FACCOUNT`
  - `/en/ACCOUNT?junk=1` -> `/cs/login?callbackUrl=%2Fen%2FACCOUNT%3Fjunk%3D1`
  - `/Oe_Profile` -> `/cs/login?callbackUrl=%2FOe_Profile`
  - `/en/ORGANIZATIONS?junk=1` -> `/cs/login?callbackUrl=%2Fen%2FORGANIZATIONS%3Fjunk%3D1`
- this indicates case canonicalization is not happening before callback generation

Why this sharpens the architecture inference further:

- the protected boundary is inconsistent about normalization: dot-segments are normalized, but case-mutated paths are preserved raw
- that inconsistency makes it look even less like a deliberate exact-route validation layer and more like a loose sequence of partial URL cleanup plus broad callback preservation
- in trust terms, login still impersonates route validity for malformed protected destinations, and it does so with inconsistent canonicalization rules depending on the shape of the malformed input

A follow-up pass on punctuation-mutated route identifiers shows the same raw-preservation behavior.

Additional tested routes:

- punctuation-mutated protected-family variants:
  - `/account.`
  - `/en/account.?junk=1`
  - `/report.`
  - `/en/report.?junk=1`
  - `/oe_profile.`
  - `/en/oe_profile.?junk=1`
- punctuation-mutated generic workspace-like variants:
  - `/organizations.`
  - `/en/organizations.?junk=1`

Observed behavior:

- every tested punctuation-mutated variant returns `307` to `/cs/login?callbackUrl=...`
- the callback preserves the malformed punctuation form exactly, for example:
  - `/account.` -> `/cs/login?callbackUrl=%2Faccount.`
  - `/en/account.?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Faccount.%3Fjunk%3D1`
  - `/report.` -> `/cs/login?callbackUrl=%2Freport.`
  - `/oe_profile.` -> `/cs/login?callbackUrl=%2Foe_profile.`
  - `/en/organizations.?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Forganizations.%3Fjunk%3D1`
- this indicates punctuation canonicalization is not happening before callback generation either

Why this sharpens the architecture inference further:

- punctuation-mutated paths behave like case-mutated ones, not like dot-segment ones: they are preserved raw into login recovery
- that strengthens the inference that AML PROOF does not have one coherent protected-route canonicalization layer, only partial special-case cleanup in front of broad callback preservation
- the more malformed identifier classes behave this way, the harder it is to interpret login redirects as evidence that a protected route is real

A follow-up pass on encoded fragment-like and query-like path material shows the same preservation pattern at another malformed-identifier layer.

Additional tested routes:

- encoded fragment-like variants:
  - `/account%23extra`
  - `/en/account%23extra?junk=1`
  - `/report/%23extra?junk=1`
  - `/organizations%23extra`
- encoded query-like variants:
  - `/oe_profile%3Fextra`
  - `/en/oe_profile%3Fextra?junk=1`
  - `/report/%3Fextra?junk=1`
  - `/en/organizations%3Fextra?junk=1`

Observed behavior:

- every tested encoded fragment-like or query-like variant returns `307` to `/cs/login?callbackUrl=...`
- the callback preserves the encoded form inside the redirect, for example:
  - `/account%23extra` -> `/cs/login?callbackUrl=%2Faccount%2523extra`
  - `/oe_profile%3Fextra` -> `/cs/login?callbackUrl=%2Foe_profile%253Fextra`
  - `/report/%23extra?junk=1` -> `/cs/login?callbackUrl=%2Freport%2F%2523extra%3Fjunk%3D1`
  - `/en/organizations%3Fextra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Forganizations%253Fextra%3Fjunk%3D1`
- decoding the preserved callback yields malformed destinations such as:
  - `/account#extra`
  - `/oe_profile?extra`
  - `/report/#extra?junk=1`
  - `/en/organizations?extra?junk=1`

Why this sharpens the architecture inference further:

- the callback layer is not only weak on path segments and ordinary query strings, it also preserves encoded symbols that decode into fragment-like and query-like path mutations
- that further supports the inference that protected destination handling is driven by broad preservation rules rather than one strict decoded-normalized route contract
- in practical terms, the login boundary continues to endorse malformed protected destinations across multiple identifier classes, which makes callbackUrl a weak proxy for real route support

A follow-up pass on encoded plus and whitespace-shaped path material shows the same preservation pattern again.

Additional tested routes:

- encoded plus variants:
  - `/account%2Bextra`
  - `/en/account%2Bextra?junk=1`
  - `/report/%2Bextra?junk=1`
  - `/organizations%2Bextra`
- encoded whitespace-shaped variants:
  - `/oe_profile%20extra`
  - `/en/oe_profile%20extra?junk=1`
  - `/report/%20extra?junk=1`
  - `/en/organizations%20extra?junk=1`

Observed behavior:

- every tested encoded plus or whitespace-shaped variant returns `307` to `/cs/login?callbackUrl=...`
- the callback preserves the encoded form inside the redirect, for example:
  - `/account%2Bextra` -> `/cs/login?callbackUrl=%2Faccount%252Bextra`
  - `/report/%2Bextra?junk=1` -> `/cs/login?callbackUrl=%2Freport%2F%252Bextra%3Fjunk%3D1`
  - `/oe_profile%20extra` -> `/cs/login?callbackUrl=%2Foe_profile%2520extra`
  - `/en/organizations%20extra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Forganizations%2520extra%3Fjunk%3D1`
- decoding the preserved callback yields malformed destinations such as:
  - `/account+extra`
  - `/report/+extra?junk=1`
  - `/oe_profile extra`
  - `/en/organizations extra?junk=1`

Why this sharpens the architecture inference further:

- the callback layer is preserving not only path separators and query-like symbols, but also opaque symbol and whitespace-shaped mutations that do not correspond to clean route identity
- that makes the public evidence fit a broad encoded-input preservation contract even more strongly, rather than a decoded-normalized allowlist of supported protected destinations
- the trust problem is therefore not limited to one quirky encoding class, it spans multiple malformed identifier families that all get turned into apparently recoverable post-login targets

A follow-up pass on semicolon path-parameter variants shows the same raw-preservation behavior on another malformed URL form.

Additional tested routes:

- semicolon variants on known protected families:
  - `/account;foo=1`
  - `/en/account;foo=1?junk=1`
  - `/report;foo=1`
  - `/oe_profile;role=admin`
  - `/en/oe_profile;role=admin?junk=1`
- semicolon variants on deeper or generic protected-looking paths:
  - `/report/extra;next=wat?junk=1`
  - `/organizations;foo=1`
  - `/en/organizations;foo=1?junk=1`

Observed behavior:

- every tested semicolon variant returns `307` to `/cs/login?callbackUrl=...`
- the callback preserves the semicolon-bearing path form exactly, for example:
  - `/account;foo=1` -> `/cs/login?callbackUrl=%2Faccount%3Bfoo%3D1`
  - `/en/account;foo=1?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Faccount%3Bfoo%3D1%3Fjunk%3D1`
  - `/report/extra;next=wat?junk=1` -> `/cs/login?callbackUrl=%2Freport%2Fextra%3Bnext%3Dwat%3Fjunk%3D1`
  - `/oe_profile;role=admin` -> `/cs/login?callbackUrl=%2Foe_profile%3Brole%3Dadmin`
  - `/en/organizations;foo=1?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Forganizations%3Bfoo%3D1%3Fjunk%3D1`
- decoding the preserved callback yields the same semicolon path-parameter material rather than a normalized or rejected route target

Why this sharpens the architecture inference further:

- semicolon path parameters are another URL form that a strict protected-route contract would typically normalize away, reject, or validate per route, yet AML PROOF preserves them as if they were meaningful workflow identity
- that reinforces the inference that protected callback handling is not registry-backed exact-route validation, but a broader wrapper that accepts many malformed path shapes inside protected-looking namespaces
- the trust issue therefore extends beyond encoded-symbol quirks into ordinary alternate path syntax too, which makes login redirects an even weaker signal of actual supported route structure

A final pass on the remaining obvious protected routes from the public inventory suggests the answer may be “not among the visible workspace families.”

Additional tested routes:

- remaining protected-flow candidates from `robots.txt`:
  - `/en/continue`, `/continue`, `/cs/continue`
  - `/en/demo-micro-transfer`, `/demo-micro-transfer`, `/cs/demo-micro-transfer`
- typo controls:
  - `/en/continuex`, `/continuex`, `/cs/continuex`
  - `/en/demo-micro-transferx`, `/demo-micro-transferx`, `/cs/demo-micro-transferx`

Observed behavior:

- every tested `continue` variant returns `307` to `/cs/login?callbackUrl=...`
- every tested `continuex` typo also returns `307` to localized login
- every tested `demo-micro-transfer` variant returns `307` to `/cs/login?callbackUrl=...`
- every tested `demo-micro-transferx` typo also returns `307` to localized login
- these families therefore behave like the broader auth-first workspace layer, not like live route-first operator families and not like stale `_not-found` inventory

Why this sharpens the architecture inference further:

- Among the currently visible protected route families from `robots.txt`, public evidence now points to a near-uniform pattern: protected routes and obvious protected typos are intercepted before route-specific miss behavior is exposed.
- That means the rare-exception search is getting narrow. The visible protected-workspace surface now looks dominated by one auth-first contract, while the route-first exceptions sit outside it in the operator namespace (`admin`, `launch`) or in stale inventory (`launch-v1-*`).
- New generic-noun probes make that contract look broader than the published protected inventory itself. The same login-first behavior now appears on plain app nouns like `organizations`, `cases`, and `clients`, plus their typo variants, which points toward a namespace-level matcher rather than a narrow route-by-route list.
- This is stronger evidence that AML PROOF's user-facing public boundary is split into at least two fundamentally different ownership models:
  - a broad auth-first workspace boundary that hides route existence behind login redirects
  - a smaller route-first namespace where misses can still surface as ordinary `_not-found`
- That is a more confident architectural conclusion than the earlier incremental route-family findings.

A direct control comparison between real protected-route names and obvious near-miss siblings shows almost no public distinction at all.

Additional tested route pairs:

- known protected families versus typo siblings:
  - `/account` vs `/accountx`
  - `/report` vs `/reportx`
  - `/oe_profile` vs `/oe_profilex`
- generic workspace-like nouns versus typo siblings:
  - `/organizations` vs `/organizationsx`
- localized pairs:
  - `/en/account` vs `/en/accountx`
  - `/en/report` vs `/en/reportx`
  - `/en/oe_profile` vs `/en/oe_profilex`
  - `/en/organizations` vs `/en/organizationsx`

Observed behavior:

- every tested route, including the plausible protected names and the obvious `x` typo siblings, returns the same `307` login redirect shape
- callback preservation mirrors the full requested path in every case, for example:
  - `/account` -> `/cs/login?callbackUrl=%2Faccount`
  - `/accountx` -> `/cs/login?callbackUrl=%2Faccountx`
  - `/en/report` -> `/cs/login?callbackUrl=%2Fen%2Freport`
  - `/en/reportx` -> `/cs/login?callbackUrl=%2Fen%2Freportx`
  - `/organizations` -> `/cs/login?callbackUrl=%2Forganizations`
  - `/organizationsx` -> `/cs/login?callbackUrl=%2Forganizationsx`
- no observed distinguishing headers surfaced between the valid-looking and malformed pairs at this public edge
- one small locale-related difference did appear, but it is family-level rather than route-validity-level:
  - non-localized probes returned `cache-control: no-store`
  - localized probes returned `cache-control: public, max-age=0, must-revalidate`
- that cache difference tracks root-vs-locale entry behavior, not real-route-vs-typo behavior

Why this sharpens the architecture inference further:

- this is stronger than merely saying protected typos also redirect to login; the public contract for plausible routes and obvious misses is nearly indistinguishable
- that means the auth boundary is not just hiding some route misses, it is collapsing route validity itself into one generic login wrapper from an external observer's point of view
- because the only visible difference in this pass was locale entry caching and not route-validity signaling, the current evidence fits a namespace-level auth gate even more strongly than an exact route registry checked before redirect generation

A follow-up locale-normalization pass shows another governance inconsistency: login entry is centralized to `/cs/login`, but callback preservation does not normalize locale-like prefixes first.

Additional tested routes:

- root and localized protected-family variants:
  - `/account`, `/en/account`, `/cs/account`, `/de/account`
  - `/report`, `/en/report`, `/cs/report`, `/de/report`
- root and localized generic workspace-like variants:
  - `/organizations`, `/en/organizations`, `/cs/organizations`, `/de/organizations`

Observed behavior:

- every tested variant returns `307` to the same login entry surface: `/cs/login?callbackUrl=...`
- callback preservation keeps the original requested locale-like prefix exactly, including unsupported-looking ones, for example:
  - `/account` -> `/cs/login?callbackUrl=%2Faccount`
  - `/en/account` -> `/cs/login?callbackUrl=%2Fen%2Faccount`
  - `/cs/account` -> `/cs/login?callbackUrl=%2Fcs%2Faccount`
  - `/de/account` -> `/cs/login?callbackUrl=%2Fde%2Faccount`
  - `/de/report` -> `/cs/login?callbackUrl=%2Fde%2Freport`
  - `/de/organizations` -> `/cs/login?callbackUrl=%2Fde%2Forganizations`
- locale-like prefixed probes share the same cache behavior regardless of whether the prefix looks supported:
  - root paths: `cache-control: no-store`
  - prefixed paths (`/en`, `/cs`, `/de`): `cache-control: public, max-age=0, must-revalidate`

Why this sharpens the architecture inference further:

- the login surface appears to have one preferred locale of its own (`/cs/login`), but protected callback preservation does not appear to validate locale ownership before storing the requested destination
- that means locale handling is also being treated mechanically at the auth boundary: unsupported-looking prefixes such as `/de/...` survive as apparently meaningful post-login destinations just like malformed route names do
- taken together with the earlier typo and malformed-path results, this fits an even broader picture of callback preservation happening before route-and-locale registry validation rather than after it

A direct pass on the login entry routes shows the locale-governance split more concretely.

Additional tested routes:

- real login candidates:
  - `/login`
  - `/cs/login`
  - `/en/login`
  - `/de/login`
- typo controls:
  - `/loginx`
  - `/cs/loginx`
  - `/en/loginx`
  - `/de/loginx`

Observed behavior:

- `/login`, `/cs/login`, and `/en/login` are real HTML login surfaces:
  - `/login`: `200`, `x-matched-path: /[locale]/login`, HTML document with `lang="cs"`
  - `/cs/login`: `200`, `x-matched-path: /[locale]/login`, HTML document with `lang="cs"`
  - `/en/login`: `200`, `x-matched-path: /[locale]/login`, HTML document with `lang="en"`
- `/de/login` is not treated as an unsupported localized login page or a localized not-found page:
  - it returns `307` to `/cs/login?callbackUrl=%2Fde%2Flogin`
  - content type is `text/plain`
  - cache control is `public, max-age=0, must-revalidate`
- typo handling is inconsistent across locales:
  - `/loginx` -> `404`, `x-matched-path: /_not-found`
  - `/en/loginx` -> `404`, `x-matched-path: /_not-found`
  - `/cs/loginx` -> `307` to `/loginx`
  - `/de/loginx` -> `307` to `/cs/login?callbackUrl=%2Fde%2Floginx`

Why this sharpens the architecture inference further:

- login is not just a generic catch-all, it is a real localized route family for at least `cs` and `en`
- but unsupported locale handling around that real route family is still inconsistent: `/de/login` is absorbed into the auth-style callback contract instead of failing as an unsupported locale or normal localized miss
- the typo behavior is even more revealing, because `/cs/loginx` and `/en/loginx` do not share the same miss contract even though both sit next to real localized login routes
- this points to locale-entry normalization and auth-entry ownership drifting apart even on the login surface itself, not only on protected workspace routes

A direct pass on `callbackUrl` handling at the login page sharpens the same trust issue one step further.

Additional tested routes:

- Czech login page:
  - `/cs/login`
  - `/cs/login?callbackUrl=%2Faccount`
  - `/cs/login?callbackUrl=%2Faccountx`
  - `/cs/login?callbackUrl=%2Fde%2Faccount`
  - `/cs/login?callbackUrl=%2Faccount%253Fextra`
  - `/cs/login?callbackUrl=%2Freport%3Bfoo%3D1`
- English login page:
  - `/en/login`
  - `/en/login?callbackUrl=%2Fen%2Faccount`
  - `/en/login?callbackUrl=%2Fen%2Faccountx`
  - `/en/login?callbackUrl=%2Fde%2Faccount`

Observed behavior:

- every tested login-page variant returns `200` with the same real localized login route match:
  - `x-matched-path: /[locale]/login`
- the first-render shell remains effectively unchanged across plain and callback-bearing variants:
  - `/cs/login` and all tested `/cs/login?callbackUrl=...` variants keep the same Czech HTML document, same Czech marketing title, same `13` observed `self.__next_f.push(...)` calls, and the same no-store cache policy
  - `/en/login` and all tested `/en/login?callbackUrl=...` variants keep the same English HTML document, same English marketing title, same `15` observed `self.__next_f.push(...)` calls, and the same no-store cache policy
- the page source clearly does see and ship the callback parameter:
  - `callbackUrl` literal is absent on plain login pages
  - `callbackUrl` literal is present in every callback-bearing tested variant
- despite that query awareness, the first-render contract does not materially distinguish among:
  - plausible protected destinations such as `/account`
  - obvious typo destinations such as `/accountx`
  - unsupported-locale destinations such as `/de/account`
  - malformed-looking destinations such as `/account%253Fextra` and `/report;foo=1`

Why this sharpens the architecture inference further:

- the login surface is not merely receiving weak callback values from upstream redirects, it is also rendering the same first-response shell after seeing them
- that means weak protected callback preservation is not being counterbalanced by an obvious first-render validation step on the login page itself
- in trust terms, the product is letting malformed, typo, and unsupported-locale destinations travel all the way into a real localized login page without producing a visibly stricter server-rendered state, which further weakens confidence that callback targets are being governed by a deliberate route registry

A closer source-level pass on the login page shows that the streamed route state appears to deserialize those callback values directly.

Additional tested routes:

- `/cs/login?callbackUrl=%2Faccount`
- `/cs/login?callbackUrl=%2Faccountx`
- `/cs/login?callbackUrl=%2Fde%2Faccount`
- `/cs/login?callbackUrl=%2Faccount%253Fextra`
- `/cs/login?callbackUrl=%2Freport%3Bfoo%3D1`

Observed source/runtime clues:

- the same real login HTML shell is returned for every tested variant, as in the previous pass
- within that HTML, the streamed route state does not only preserve the raw query string, it also appears to materialize a decoded callback prop, for example:
  - raw query visibility:
    - `"q":"?callbackUrl=%2Fde%2Faccount"`
    - `"q":"?callbackUrl=%2Faccount%253Fextra"`
    - `"q":"?callbackUrl=%2Freport%3Bfoo%3D1"`
  - decoded callback prop visibility:
    - `"callbackUrl":"/de/account"`
    - `"callbackUrl":"/account%3Fextra"`
    - `"callbackUrl":"/report;foo=1"`
- those decoded callback prop values still reflect unsupported-locale and malformed destination shapes rather than an obviously normalized or rejected contract
- the login route params remain ordinary localized login params in the same payload, for example `"params":{"locale":"cs"}`
- so the same server-rendered login route is carrying both:
  - a normal localized login route identity
  - and a callback prop whose value can still be typo-like, unsupported-locale, encoded-query-like, or semicolon-bearing

Why this sharpens the architecture inference further:

- this is stronger than saying the login page merely retains `callbackUrl` somewhere in the query string
- the streamed state suggests the login route is already being given a callback prop before the first render completes, and that prop still contains weakly governed destination shapes
- that makes it less likely that strict callback validation is happening cleanly before server-rendered login state assembly; the public evidence now fits a flow where malformed destinations are admitted into route props first and only maybe handled later, if at all

A bundle-level comparison shows no visible route-state divergence there either.

Additional tested routes:

- `/cs/login?callbackUrl=%2Faccount`
- `/cs/login?callbackUrl=%2Faccountx`
- `/cs/login?callbackUrl=%2Fde%2Faccount`
- `/cs/login?callbackUrl=%2Faccount%253Fextra`
- `/cs/login?callbackUrl=%2Freport%3Bfoo%3D1`

Observed bundle-level behavior:

- every tested variant ships the same observed login-page bundle shape:
  - `21` `_next` script chunks
  - `13` `self.__next_f.push(...)` payload pushes
  - the same first and last chunk families, including the same Turbopack runtime asset
- no tested variant surfaced a distinct error or invalid-destination bundle at the HTML/script level
- even malformed and unsupported callback targets reuse the same login-route asset set as plausible protected targets

Why this sharpens the architecture inference further:

- the lack of first-render divergence is not only visible in titles and shell structure, it extends to the script and streamed-payload bundle itself
- that makes it even less likely that AML PROOF has a separate server-rendered invalid-callback route state that activates before hydration
- taken together with the decoded callback-prop evidence, the public surface fits one login route that accepts many destination shapes into the same first-render contract rather than a governed route family with explicit invalid-destination branches

A locale comparison helps narrow that interpretation more precisely.

Additional tested routes:

- `/cs/login`
- `/en/login`
- `/cs/login?callbackUrl=%2Faccount`
- `/en/login?callbackUrl=%2Faccount`

Observed behavior:

- the `cs` and `en` login pages do appear to be genuinely localized first-render surfaces rather than one totally uniform shell
  - `/cs/login`
    - `html lang="cs"`
    - Czech marketing/login surface
    - `21` `_next` scripts
    - `13` streamed pushes
    - Czech login vocabulary observed
  - `/en/login`
    - `html lang="en"`
    - English marketing/login surface
    - `21` `_next` scripts
    - `15` streamed pushes
    - English login vocabulary observed
- callback-bearing variants stay inside those same locale-owned render contracts instead of branching into a separate invalid-destination state
  - `/cs/login?callbackUrl=%2Faccount` kept the Czech shell with the same `21` scripts and `13` pushes
  - `/en/login?callbackUrl=%2Faccount` kept the English shell with the same `21` scripts and `15` pushes
- so locale affects the login page bundle/payload shape, but callback plausibility still does not, at least in the tested public first render

Why this sharpens the architecture inference further:

- AML PROOF does appear to maintain separate locale-owned login render paths for supported locales, which is a more specific and fairer reading than saying the whole login family is one undifferentiated shell
- but within each supported locale, callback handling still looks overly broad: plausible protected destinations and malformed ones appear to share the same locale-specific login contract
- that means the core problem is not absence of localization on the login surface, it is absence of an explicit invalid-destination state within each localized login family
- competitively, this is a better diagnosis: the stronger product choice is not merely “localize login,” but “localize login while still requiring route-registry-backed invalid-destination branching inside each locale-owned auth entry surface”

A locale-ownership callback probe narrows that diagnosis further.

Additional tested routes:

- `/cs/login?callbackUrl=%2Fen%2Faccount`
- `/cs/login?callbackUrl=%2Fcs%2Faccount`
- `/cs/login?callbackUrl=%2Fde%2Faccount`
- `/en/login?callbackUrl=%2Fen%2Faccount`
- `/en/login?callbackUrl=%2Fcs%2Faccount`
- `/en/login?callbackUrl=%2Fde%2Faccount`

Observed behavior:

- each supported login locale keeps its own normal first-render contract regardless of the callback locale shape
  - all tested Czech login variants kept:
    - `html lang="cs"`
    - Czech title
    - `21` `_next` scripts
    - `13` streamed pushes
  - all tested English login variants kept:
    - `html lang="en"`
    - English title
    - `21` `_next` scripts
    - `15` streamed pushes
- the streamed route state still surfaces the decoded callback locale exactly as supplied, including unsupported locale prefixes
  - Czech login examples exposed:
    - `"callbackUrl":"/en/account"`
    - `"callbackUrl":"/cs/account"`
    - `"callbackUrl":"/de/account"`
  - English login examples exposed:
    - `"callbackUrl":"/en/account"`
    - `"callbackUrl":"/cs/account"`
    - `"callbackUrl":"/de/account"`
- so the login surface appears locale-owned at the page level, but not locale-governed at the callback-validation level

Why this sharpens the architecture inference further:

- this rules out a narrower theory where unsupported callback locales might force a different login state or a locale-specific rejection branch before render
- instead, the public evidence fits a more mechanical split:
  - page locale is chosen by the login route itself
  - callback locale is preserved separately and can remain unsupported-looking even inside a supported login locale
- that means supported login localization and callback-locale governance are effectively decoupled in the first render
- in trust terms, AML PROOF can present a polished Czech or English login shell while still carrying a callback target whose locale ownership has not been visibly validated

A route-case probe exposes another concrete governance defect.

Additional tested routes:

- protected-family case mutations:
  - `/Account`
  - `/ACCOUNT`
  - `/Oe_Profile`
  - `/Organizations`
  - `/en/Account`
  - `/en/ACCOUNT`
  - `/en/Oe_Profile`
  - `/en/Organizations`
- operator-route controls:
  - `/admin`
  - `/Admin`
  - `/en/admin`
  - `/en/Admin`

Observed behavior:

- all eight case-mutated protected-family probes redirected to login and preserved the case-mutated path exactly inside `callbackUrl`
  - `/Account` -> `/cs/login?callbackUrl=%2FAccount`
  - `/ACCOUNT` -> `/cs/login?callbackUrl=%2FACCOUNT`
  - `/Oe_Profile` -> `/cs/login?callbackUrl=%2FOe_Profile`
  - `/Organizations` -> `/cs/login?callbackUrl=%2FOrganizations`
  - `/en/Account` -> `/cs/login?callbackUrl=%2Fen%2FAccount`
  - `/en/ACCOUNT` -> `/cs/login?callbackUrl=%2Fen%2FACCOUNT`
  - `/en/Oe_Profile` -> `/cs/login?callbackUrl=%2Fen%2FOe_Profile`
  - `/en/Organizations` -> `/cs/login?callbackUrl=%2Fen%2FOrganizations`
- the operator controls expose a strong contrast:
  - real lowercase operator routes stay public HTML
    - `/admin` -> `200`
    - `/en/admin` -> `200`
  - case-mutated operator routes fall into the same generic login handling instead of a route-aware miss
    - `/Admin` -> `/cs/login?callbackUrl=%2FAdmin`
    - `/en/Admin` -> `/cs/login?callbackUrl=%2Fen%2FAdmin`

Why this sharpens the architecture inference further:

- callback preservation is not enforcing one canonical route-case policy before auth entry behavior begins
- this is not limited to already-protected families; even a live operator surface like `admin` drops out of route-aware ownership once its case changes and then inherits the generic login fallback
- that makes the boundary defect broader than a protected-prefix matcher alone
- the public evidence now fits an auth-entry layer where case-mutated routes are not normalized or rejected against canonical route identity before login fallback is chosen

Why this matters competitively:

- a compliance product should not treat `/admin` and `/Admin`, or `/account` and `/ACCOUNT`, as equally plausible recoverable post-login destinations
- canonical route identity is part of product governance, especially when auth middleware can otherwise make malformed paths look real
- a stronger competitor should enforce exact route-case policy before callback preservation and route-miss handling, so case-mutated paths fail clearly instead of being endorsed by login recovery

A punctuation-variant probe makes the family split even clearer.

Additional tested routes:

- protected families with trailing punctuation:
  - `/account.`
  - `/en/account.`
  - `/report.`
  - `/en/report.`
  - `/oe_profile.`
  - `/en/oe_profile.`
  - `/organizations.`
  - `/en/organizations.`
- operator-route controls:
  - `/admin.`
  - `/en/admin.`
  - `/launch.`
  - `/en/launch.`

Observed behavior:

- all eight trailing-dot protected-family probes redirected to login and preserved the punctuation-mutated path exactly inside `callbackUrl`
  - `/account.` -> `/cs/login?callbackUrl=%2Faccount.`
  - `/en/account.` -> `/cs/login?callbackUrl=%2Fen%2Faccount.`
  - `/report.` -> `/cs/login?callbackUrl=%2Freport.`
  - `/en/report.` -> `/cs/login?callbackUrl=%2Fen%2Freport.`
  - `/oe_profile.` -> `/cs/login?callbackUrl=%2Foe_profile.`
  - `/en/oe_profile.` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile.`
  - `/organizations.` -> `/cs/login?callbackUrl=%2Forganizations.`
  - `/en/organizations.` -> `/cs/login?callbackUrl=%2Fen%2Forganizations.`
- the operator controls reject the same punctuation form as ordinary misses instead of preserving it for login recovery
  - `/admin.` -> `404`
  - `/en/admin.` -> `404`
  - `/launch.` -> `404`
  - `/en/launch.` -> `404`

Why this sharpens the architecture inference further:

- the split is not just between exact protected families and everything else; it also persists when the route identifier is visibly punctuation-mutated
- protected-family handling still looks like a broad request-wrapper contract that preserves route-like strings mechanically, even when the identifier has a trailing punctuation mutation
- operator families remain route-aware under the same mutation and fail cleanly instead of switching to auth recovery
- that keeps pointing to inconsistent pre-auth ownership models rather than one coherent route-validation policy

Why this matters competitively:

- a compliance product should not imply that `/account.` or `/organizations.` are meaningful workflow destinations merely because they look close to real routes
- punctuation variants are simple but important trust tests, because they reveal whether login is being used as a substitute for route governance
- a stronger competitor should reject punctuation-mutated protected identifiers with protected-not-found behavior, just as strictly as operator-route misses

An encoded query-symbol probe adds another clean boundary.

Additional tested routes:

- protected families with encoded `?`-style path material:
  - `/account%3Fextra`
  - `/en/account%3Fextra`
  - `/account/%3Fextra`
  - `/en/account/%3Fextra`
  - `/report%3Fextra?junk=1`
  - `/en/report/%3Fextra?junk=1`
- operator-route controls:
  - `/admin%3Fextra`
  - `/en/admin%3Fextra`
  - `/admin/%3Fextra`
  - `/en/admin/%3Fextra`

Observed behavior:

- all six protected-family probes redirected to login and preserved the encoded query-shaped path material inside `callbackUrl`
  - `/account%3Fextra` -> `/cs/login?callbackUrl=%2Faccount%253Fextra`
  - `/en/account%3Fextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%253Fextra`
  - `/account/%3Fextra` -> `/cs/login?callbackUrl=%2Faccount%2F%253Fextra`
  - `/en/account/%3Fextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2F%253Fextra`
  - `/report%3Fextra?junk=1` -> `/cs/login?callbackUrl=%2Freport%253Fextra%3Fjunk%3D1`
  - `/en/report/%3Fextra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2F%253Fextra%3Fjunk%3D1`
- the operator controls reject the same encoded shape as ordinary misses
  - `/admin%3Fextra` -> `404`
  - `/en/admin%3Fextra` -> `404`
  - `/admin/%3Fextra` -> `404`
  - `/en/admin/%3Fextra` -> `404`

Why this sharpens the architecture inference further:

- like the earlier `%23` and `%5C` probes, `%3F` is preserved as opaque encoded material once a request falls into a protected-family branch
- this makes the protected login behavior look even less like route validation and even more like a request-wrapper contract that preserves malformed path identity mechanically
- operator families continue to apply route-aware miss handling to the same encoded shape, so the inconsistency is not a site-wide URL parser limitation
- the auth boundary is therefore still family-sensitive, but the protected-family branch is much too willing to endorse query-shaped garbage as post-login continuation state

Why this matters competitively:

- a compliance product should not imply that encoded query-like path junk is meaningful workflow identity
- query-shaped path mutations are especially revealing because they blur the boundary between path validation and state validation
- a stronger competitor should reject encoded query-symbol path material with protected-not-found behavior instead of preserving it in login recovery

An encoded plus-sign probe extends the same opaque-symbol pattern.

Additional tested routes:

- protected families with encoded `+`-style path material:
  - `/account%2Bextra`
  - `/en/account%2Bextra`
  - `/account/%2Bextra`
  - `/en/account/%2Bextra`
  - `/report%2Bextra?junk=1`
  - `/en/report/%2Bextra?junk=1`
- operator-route controls:
  - `/admin%2Bextra`
  - `/en/admin%2Bextra`
  - `/admin/%2Bextra`
  - `/en/admin/%2Bextra`

Observed behavior:

- all six protected-family probes redirected to login and preserved the encoded `+` material inside `callbackUrl`
  - `/account%2Bextra` -> `/cs/login?callbackUrl=%2Faccount%252Bextra`
  - `/en/account%2Bextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%252Bextra`
  - `/account/%2Bextra` -> `/cs/login?callbackUrl=%2Faccount%2F%252Bextra`
  - `/en/account/%2Bextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2F%252Bextra`
  - `/report%2Bextra?junk=1` -> `/cs/login?callbackUrl=%2Freport%252Bextra%3Fjunk%3D1`
  - `/en/report/%2Bextra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2F%252Bextra%3Fjunk%3D1`
- the operator controls reject the same encoded shape as ordinary misses
  - `/admin%2Bextra` -> `404`
  - `/en/admin%2Bextra` -> `404`
  - `/admin/%2Bextra` -> `404`
  - `/en/admin/%2Bextra` -> `404`

Why this sharpens the architecture inference further:

- like `%23`, `%3F`, and `%5C`, `%2B` is preserved as opaque encoded material once the request falls into a protected-family branch
- the protected auth boundary still appears to preserve malformed path identity mechanically instead of validating it as route-safe state
- operator families continue to reject the same encoded shape through route-aware miss handling, so the inconsistency remains family-specific rather than universal
- this raises confidence that the protected pre-auth branch is broadly permissive toward opaque encoded symbol variants, not just a couple of isolated cases

Why this matters competitively:

- a compliance product should not imply that encoded plus-sign path junk is meaningful workflow identity
- preserving `%2B` variants inside login callbacks further weakens confidence that callback preservation is registry-backed
- a stronger competitor should reject encoded opaque-symbol path material with protected-not-found behavior instead of preserving it in login recovery

An encoded whitespace probe extends the same pattern again.

Additional tested routes:

- protected families with encoded whitespace-style path material:
  - `/account%20extra`
  - `/en/account%20extra`
  - `/account/%20extra`
  - `/en/account/%20extra`
  - `/report%20extra?junk=1`
  - `/en/report/%20extra?junk=1`
- operator-route controls:
  - `/admin%20extra`
  - `/en/admin%20extra`
  - `/admin/%20extra`
  - `/en/admin/%20extra`

Observed behavior:

- all six protected-family probes redirected to login and preserved the encoded whitespace material inside `callbackUrl`
  - `/account%20extra` -> `/cs/login?callbackUrl=%2Faccount%2520extra`
  - `/en/account%20extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2520extra`
  - `/account/%20extra` -> `/cs/login?callbackUrl=%2Faccount%2F%2520extra`
  - `/en/account/%20extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2F%2520extra`
  - `/report%20extra?junk=1` -> `/cs/login?callbackUrl=%2Freport%2520extra%3Fjunk%3D1`
  - `/en/report/%20extra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2F%2520extra%3Fjunk%3D1`
- the operator controls reject the same encoded shape as ordinary misses
  - `/admin%20extra` -> `404`
  - `/en/admin%20extra` -> `404`
  - `/admin/%20extra` -> `404`
  - `/en/admin/%20extra` -> `404`

Why this sharpens the architecture inference further:

- `%20` behaves like `%2B`, `%3F`, `%23`, and `%5C`: once a request lands in a protected-family branch, the login layer still treats the encoded symbol as preservable callback state instead of rejecting the path as unsupported
- operator families continue to reject the same encoded shape through route-aware miss handling, so the inconsistency remains family-specific rather than universal
- this raises confidence that the protected pre-auth branch is broadly permissive toward malformed encoded-symbol variants, including ordinary whitespace-shaped junk, not just symbols that look more obviously special

Why this matters competitively:

- a compliance product should not imply that encoded whitespace-shaped path junk is meaningful workflow identity
- preserving `%20` variants inside login callbacks further weakens confidence that callback preservation is registry-backed and route-safe
- a stronger competitor should reject encoded whitespace-shaped path material with protected-not-found behavior instead of preserving it in login recovery

A lowercase-percent-encoding probe closes one remaining ambiguity in the route-parser story.

Additional tested routes:

- protected families with lowercase percent encoding:
  - `/account%2fextra`
  - `/en/account%2fextra`
  - `/report%3fextra?junk=1`
  - `/en/report/%2bextra?junk=1`
  - `/account/%20extra`
- operator-route controls:
  - `/admin%2fextra`
  - `/en/admin%2fextra`
  - `/admin%3fextra`
  - `/en/admin/%2bextra`
  - `/admin/%20extra`

Observed behavior:

- the protected-family branch keeps the same callback-preservation contract under lowercase hex encoding too
  - `/account%2fextra` -> `/cs/login?callbackUrl=%2Faccount%252fextra`
  - `/en/account%2fextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%252fextra`
  - `/report%3fextra?junk=1` -> `/cs/login?callbackUrl=%2Freport%253fextra%3Fjunk%3D1`
  - `/en/report/%2bextra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2F%252bextra%3Fjunk%3D1`
  - `/account/%20extra` -> `/cs/login?callbackUrl=%2Faccount%2F%2520extra`
- the operator controls keep the same route-aware miss handling under lowercase hex encoding
  - `/admin%2fextra` -> `404`
  - `/en/admin%2fextra` -> `404`
  - `/admin%3fextra` -> `404`
  - `/en/admin/%2bextra` -> `404`
  - `/admin/%20extra` -> `404`

Why this sharpens the architecture inference further:

- the inconsistent behavior is not a byproduct of uppercase-only encoding quirks in the probes
- the protected-vs-operator split remains stable even when the same symbol classes are sent with lowercase percent hex
- that strengthens the inference that AML PROOF's pre-auth behavior is branching by route-family ownership first, then preserving or rejecting malformed path material according to that branch, rather than merely misparsing one encoding form
- in other words, the permissive protected-family callback contract looks deliberate at the middleware/router policy level, not like a one-off encoding bug

Why this matters competitively:

- a stronger competitor should enforce one canonical decoded-normalized route-validation path regardless of percent-encoding case
- auth-entry behavior should not vary by route family once the decoded-normalized path is known, except for explicit policy differences like public route, protected route, and protected-not-found
- proving stability across lowercase and uppercase encodings makes the governance defect harder to dismiss as tooling noise and easier to treat as a real product-boundary weakness

A double-encoding probe closes another useful ambiguity.

Additional tested routes:

- protected families with double-encoded path-shape material:
  - `/account%252Fextra`
  - `/en/account%252Fextra`
  - `/report%253Fextra?junk=1`
  - `/en/report/%252Bextra?junk=1`
- operator-route controls:
  - `/admin%252Fextra`
  - `/en/admin%252Fextra`
  - `/admin%253Fextra`
  - `/en/admin/%252Bextra`

Observed behavior:

- the protected-family branch still preserves the malformed path material mechanically, now one encoding level deeper
  - `/account%252Fextra` -> `/cs/login?callbackUrl=%2Faccount%25252Fextra`
  - `/en/account%252Fextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%25252Fextra`
  - `/report%253Fextra?junk=1` -> `/cs/login?callbackUrl=%2Freport%25253Fextra%3Fjunk%3D1`
  - `/en/report/%252Bextra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2F%25252Bextra%3Fjunk%3D1`
- the operator controls still reject the same double-encoded shapes as ordinary misses
  - `/admin%252Fextra` -> `404`
  - `/en/admin%252Fextra` -> `404`
  - `/admin%253Fextra` -> `404`
  - `/en/admin/%252Bextra` -> `404`

Why this sharpens the architecture inference further:

- double encoding does not trigger a cleaner rejection path inside the protected-family branch
- instead, the same broad auth-entry contract appears to preserve the malformed target recursively, effectively wrapping already-encoded junk into `callbackUrl` again
- that makes the behavior look even less like exact route validation and even more like mechanical request-target preservation once a path has been classified into the protected-family branch
- operator families again show the contrasting route-aware miss contract, so the split remains architectural rather than incidental

Why this matters competitively:

- a compliance product should not let multiply encoded malformed route identity survive deeper into auth recovery
- a stronger competitor should decode and normalize to a canonical trust representation, enforce route validity once, and reject malformed or recursively encoded leftovers instead of preserving them further
- recursive preservation of malformed path identity is a particularly bad trust signal because it suggests the system is carrying transport artifacts forward instead of validating workflow state

A repeated-slash probe clarifies where generic normalization ends and family-specific governance begins.

Additional tested routes:

- repeated-slash probes:
  - `/account///extra`
  - `/en/account///extra`
  - `/report///extra?junk=1`
  - `/en/report///extra?junk=1`
  - `/admin///extra`
  - `/en/admin///extra`
  - `/launch///extra`
  - `/en/launch///extra`
- normalized second-hop destinations:
  - `/account/extra`
  - `/en/account/extra`
  - `/report/extra?junk=1`
  - `/en/report/extra?junk=1`
  - `/admin/extra`
  - `/en/admin/extra`
  - `/launch/extra`
  - `/en/launch/extra`

Observed behavior:

- all eight repeated-slash probes first normalize through a shared redirect step
  - `/account///extra` -> `308` to `/account/extra`
  - `/en/account///extra` -> `308` to `/en/account/extra`
  - `/report///extra?junk=1` -> `308` to `/report/extra?junk=1`
  - `/en/report///extra?junk=1` -> `308` to `/en/report/extra?junk=1`
  - `/admin///extra` -> `308` to `/admin/extra`
  - `/en/admin///extra` -> `308` to `/en/admin/extra`
  - `/launch///extra` -> `308` to `/launch/extra`
  - `/en/launch///extra` -> `308` to `/en/launch/extra`
- after normalization, the previously observed family split reappears unchanged
  - protected-family normalized destinations still feed into login recovery
    - `/account/extra` -> `/cs/login?callbackUrl=%2Faccount%2Fextra`
    - `/en/account/extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2Fextra`
    - `/report/extra?junk=1` -> `/cs/login?callbackUrl=%2Freport%2Fextra%3Fjunk%3D1`
    - `/en/report/extra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2Fextra%3Fjunk%3D1`
  - operator-family normalized destinations fail as ordinary misses
    - `/admin/extra` -> `404`
    - `/en/admin/extra` -> `404`
    - `/launch/extra` -> `404`
    - `/en/launch/extra` -> `404`

Why this sharpens the architecture inference further:

- slash-collapsing normalization itself appears generic and shared across route families
- the meaningful divergence happens after normalization, when the resulting canonical-looking path is handed to different ownership branches
- that strengthens the current model: AML PROOF does perform some generic URL cleanup first, but exact route validity still loses to family-specific pre-auth handling afterward
- in other words, normalization is not the missing piece; the missing piece is what happens after normalization for protected-family paths

Why this matters competitively:

- a stronger competitor should normalize once, then run one strict post-normalization decision: exact route, protected-not-found, public not-found, or auth challenge
- repeated-slash cleanup should never be enough to make malformed protected destinations look recoverable after login
- proving that the family split survives a shared normalization hop makes the governance defect look more like an intentional routing policy gap than a superficial URL-cleanup bug

An empty-query probe exposes another useful split between normalization and preservation.

Additional tested routes:

- protected families:
  - `/account?`
  - `/en/account?`
  - `/account?foo=`
  - `/en/account?foo=`
  - `/report?next=`
  - `/en/report?next=`
- operator-route controls:
  - `/admin?`
  - `/en/admin?`
  - `/admin?foo=`
  - `/en/admin?foo=`

Observed behavior:

- bare trailing-query forms are normalized away in protected families
  - `/account?` -> `/cs/login?callbackUrl=%2Faccount`
  - `/en/account?` -> `/cs/login?callbackUrl=%2Fen%2Faccount`
- but explicit empty-value query shapes are preserved mechanically inside protected-family callbacks
  - `/account?foo=` -> `/cs/login?callbackUrl=%2Faccount%3Ffoo%3D`
  - `/en/account?foo=` -> `/cs/login?callbackUrl=%2Fen%2Faccount%3Ffoo%3D`
  - `/report?next=` -> `/cs/login?callbackUrl=%2Freport%3Fnext%3D`
  - `/en/report?next=` -> `/cs/login?callbackUrl=%2Fen%2Freport%3Fnext%3D`
- operator-route controls keep behaving like ordinary real pages rather than callback-preserving auth entries
  - `/admin?` -> `200`
  - `/en/admin?` -> `200`
  - `/admin?foo=` -> `200`
  - `/en/admin?foo=` -> `200`

Why this sharpens the architecture inference further:

- the pre-auth boundary is not simply preserving every raw query string verbatim, because a bare trailing `?` collapses away
- but once a query has key/value structure, even with an empty value, the protected-family branch still treats it as preservable callback state instead of validating whether that query shape is meaningful for the route
- operator routes again provide the contrast: harmless empty queries stay on the real route rather than being wrapped into auth recovery
- this makes the current model more specific: AML PROOF appears to have some lightweight normalization of empty query syntax, but still lacks route-specific query validation once a protected-family request crosses into login preservation

Why this matters competitively:

- a stronger competitor should distinguish harmless URL normalization from meaningful workflow state validation
- empty-value query shapes like `?foo=` or `?next=` should not survive auth recovery unless that exact route explicitly allows them
- in a compliance product, preserving empty or structurally meaningless query state as if it were valid continuation context is another subtle signal that auth-entry behavior is too permissive

A repeated-query-key probe exposes the same problem from another angle.

Additional tested routes:

- protected families:
  - `/account?foo=1&foo=2`
  - `/en/account?foo=1&foo=2`
  - `/report?next=a&next=b`
  - `/en/report?next=a&next=b`
- operator-route controls:
  - `/admin?foo=1&foo=2`
  - `/en/admin?foo=1&foo=2`
  - `/admin?next=a&next=b`
  - `/en/admin?next=a&next=b`

Observed behavior:

- protected-family routes preserve repeated query keys wholesale inside `callbackUrl`
  - `/account?foo=1&foo=2` -> `/cs/login?callbackUrl=%2Faccount%3Ffoo%3D1%26foo%3D2`
  - `/en/account?foo=1&foo=2` -> `/cs/login?callbackUrl=%2Fen%2Faccount%3Ffoo%3D1%26foo%3D2`
  - `/report?next=a&next=b` -> `/cs/login?callbackUrl=%2Freport%3Fnext%3Da%26next%3Db`
  - `/en/report?next=a&next=b` -> `/cs/login?callbackUrl=%2Fen%2Freport%3Fnext%3Da%26next%3Db`
- operator-route controls stay on the real route rather than entering callback-preserving auth handling
  - `/admin?foo=1&foo=2` -> `200`
  - `/en/admin?foo=1&foo=2` -> `200`
  - `/admin?next=a&next=b` -> `200`
  - `/en/admin?next=a&next=b` -> `200`

Why this sharpens the architecture inference further:

- the protected-family branch is not only preserving query strings mechanically, it is also preserving structurally ambiguous repeated-key state without any visible route-specific validation
- repeated parameters are a stronger signal than a single empty key because they introduce ordering and merge semantics that real workflow routes usually need to define explicitly
- operator routes again demonstrate the cleaner contract: harmless repeated query state can remain attached to the real page without being transformed into auth recovery context
- this strengthens the inference that AML PROOF lacks per-route query-shape governance once protected-family requests enter the callback-preservation path

Why this matters competitively:

- a stronger competitor should define whether a route permits repeated keys at all, and if so, which keys and with what semantics
- repeated query parameters should not survive auth recovery unless the destination route explicitly models them
- in a compliance product, preserving ambiguous repeated-key state as apparently valid continuation context makes the auth boundary feel much less governed than it should

A mixed-case query-key probe extends the same gap into query-name normalization.

Additional tested routes:

- protected families:
  - `/account?next=a&Next=b`
  - `/en/account?next=a&Next=b`
  - `/report?foo=1&Foo=2`
  - `/en/report?foo=1&Foo=2`
- operator-route controls:
  - `/admin?next=a&Next=b`
  - `/en/admin?next=a&Next=b`
  - `/admin?foo=1&Foo=2`
  - `/en/admin?foo=1&Foo=2`

Observed behavior:

- protected-family routes preserve mixed-case query keys wholesale inside `callbackUrl`
  - `/account?next=a&Next=b` -> `/cs/login?callbackUrl=%2Faccount%3Fnext%3Da%26Next%3Db`
  - `/en/account?next=a&Next=b` -> `/cs/login?callbackUrl=%2Fen%2Faccount%3Fnext%3Da%26Next%3Db`
  - `/report?foo=1&Foo=2` -> `/cs/login?callbackUrl=%2Freport%3Ffoo%3D1%26Foo%3D2`
  - `/en/report?foo=1&Foo=2` -> `/cs/login?callbackUrl=%2Fen%2Freport%3Ffoo%3D1%26Foo%3D2`
- operator-route controls stay on the real route rather than entering callback-preserving auth handling
  - `/admin?next=a&Next=b` -> `200`
  - `/en/admin?next=a&Next=b` -> `200`
  - `/admin?foo=1&Foo=2` -> `200`
  - `/en/admin?foo=1&Foo=2` -> `200`

Why this sharpens the architecture inference further:

- the protected-family branch is not visibly normalizing or rejecting semantically similar query keys before preservation, even when they differ only by case
- mixed-case duplicates are a stronger governance test because real route state usually needs an explicit policy on whether key names are case-sensitive, canonicalized, or forbidden in duplicate form
- operator routes again show the safer baseline: arbitrary query shapes can remain inert on the real page without being reinterpreted as endorsed continuation state
- this strengthens the inference that AML PROOF lacks canonical query-name validation before protected callback preservation, not just repeated-value validation

Why this matters competitively:

- a stronger competitor should define one canonical query-key contract per route, including whether keys are case-sensitive and whether aliases are accepted at all
- mixed-case duplicates like `next` and `Next`, or `foo` and `Foo`, should fail unless the destination route explicitly models them
- in a compliance product, preserving mixed-case query ambiguity inside auth recovery makes the callback boundary feel transport-driven rather than schema-driven

A semicolon-style path-parameter probe extends the same gap into path-state normalization.

Additional tested routes:

- protected families:
  - `/account;foo=1`
  - `/en/account;foo=1`
  - `/account/;foo=1`
  - `/en/account/;foo=1`
  - `/report;next=a?junk=1`
  - `/en/report/;next=a?junk=1`
- operator-route controls:
  - `/admin;foo=1`
  - `/en/admin;foo=1`
  - `/admin/;foo=1`
  - `/en/admin/;foo=1`

Observed behavior:

- protected-family routes preserve semicolon-style path-parameter material wholesale inside `callbackUrl`
  - `/account;foo=1` -> `/cs/login?callbackUrl=%2Faccount%3Bfoo%3D1`
  - `/en/account;foo=1` -> `/cs/login?callbackUrl=%2Fen%2Faccount%3Bfoo%3D1`
  - `/account/;foo=1` -> `/cs/login?callbackUrl=%2Faccount%2F%3Bfoo%3D1`
  - `/en/account/;foo=1` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2F%3Bfoo%3D1`
  - `/report;next=a?junk=1` -> `/cs/login?callbackUrl=%2Freport%3Bnext%3Da%3Fjunk%3D1`
  - `/en/report/;next=a?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2F%3Bnext%3Da%3Fjunk%3D1`
- operator-route controls reject the same shape as ordinary misses
  - `/admin;foo=1` -> `404`
  - `/en/admin;foo=1` -> `404`
  - `/admin/;foo=1` -> `404`
  - `/en/admin/;foo=1` -> `404`

Why this sharpens the architecture inference further:

- the protected-family branch is not only lax about query normalization, it is also willing to preserve path-parameter syntax as though it were meaningful route identity
- semicolon path parameters are a useful governance test because many stacks either strip, normalize, or explicitly reject them unless a route schema allows matrix-style parameters
- operator routes again provide the cleaner baseline: the same malformed path-state shape is treated as a route miss rather than an auth-recoverable continuation target
- this strengthens the inference that AML PROOF lacks route-specific path-parameter validation before protected callback preservation

Why this matters competitively:

- a stronger competitor should define whether path parameters are supported at all, and reject them by default when a route schema does not explicitly allow them
- semicolon-style path state should not survive auth recovery unless the destination route intentionally models it
- in a compliance product, preserving path-parameter ambiguity inside login callbacks is another sign that the auth boundary is carrying transport artifacts farther than it should

A source-level pass on the public bridge routes sharpens the bridge-flow inference too.

Additional tested pages:

- `client-form`
  - `/en/client-form`
  - `/en/client-form?token=invalid`
  - `/en/client-form?foo=bar`
- `kyc-complete`
  - `/en/kyc-complete`
  - `/en/kyc-complete?token=invalid`
  - `/en/kyc-complete?status=invalid`

Observed source/runtime clues:

- these pages do expose Next.js app-router streamed payload markers via inline `self.__next_f.push(...)` scripts
- none of these pages expose `__NEXT_DATA__` in the HTML
- `client-form` ships the same observed chunk set and count across all tested parameter variants
  - `26` `_next` script chunks in each tested variant
  - `17` `self.__next_f.push(...)` payload pushes in each tested variant
  - `18` inline scripts and `2` extracted streamed data blobs in each tested variant
- `kyc-complete` also ships the same observed chunk set and count across all tested parameter variants
  - `21` `_next` script chunks in each tested variant
  - `15` `self.__next_f.push(...)` payload pushes in each tested variant
  - `16` inline scripts and `2` extracted streamed data blobs in each tested variant
- page metadata stays generic across all tested variants
  - title remains the global marketing title `AML Compliance Software for Obliged Entities – Client Identification, PEP Checks & Sanctions | AML PROOF`
- the route-state blob records the pathname and raw query string, for example:
  - `client-form` plain: `"c":["","en","client-form"]`, `"q":""`
  - `client-form?token=invalid`: `"c":["","en","client-form?token=invalid"]`, `"q":"?token=invalid"`
  - `kyc-complete` plain: `"c":["","en","kyc-complete"]`, `"q":""`
  - `kyc-complete?token=invalid`: `"c":["","en","kyc-complete?token=invalid"]`, `"q":"?token=invalid"`
- despite that query visibility in the streamed route-state payload, the payload counts, chunk families, and first-render route behavior remain effectively the same between plain and invalid-looking variants
- `client-form` streamed payload includes bridge-specific translation copy such as:
  - `Secure KYC Information Portal`
  - `End-to-End Encrypted Secure Submission`
  - `Powered by AML PROOF • Secure KYC Platform`
- `kyc-complete` streamed payload includes a long unrelated educational/legal-style text block beginning:
  - `As a real estate broker, you have these legal obligations:`
  - then `Internal policies (SVZ) and risk assessment (§ 21, § 21a)`
- `kyc-complete` keeps the same server-rendered heading `KYC Complete` across plain and invalid-looking parameterized variants

Why this sharpens the architecture inference further:

- The public bridge pages are not just generic HTML shells. They are shipping app-router streamed payloads, and those payloads already know the route path and raw query string.
- Because the streamed route-state payload clearly sees `?token=invalid` while still not changing the first-render outcome in any meaningful visible way, the weak state discrimination is less likely to be caused by total server ignorance of the query and more likely to reflect a deliberate late-binding or under-validated bridge-flow design.
- That is a stronger architectural inference than the earlier one: the server stream appears route-aware and query-aware, yet the product still ships nearly the same bridge payload and success-oriented shell for invalid-looking variants.
- `client-form` appears to have a dedicated bridge-message bundle, which is sensible in isolation.
- The earlier suspicion that `kyc-complete` alone was contaminated is now too narrow.
- A control-set comparison across ordinary public routes shows the same unrelated educational/legal text block being streamed far beyond `kyc-complete`.

Additional control-set evidence from public routes:

Tested pages:

- bridge routes
  - `/en/client-form`
  - `/en/kyc-complete`
- ordinary public pages
  - `/en/howitworks`
  - `/en/about_us`
  - `/en/risk_methodology`
  - `/en/screening`

Observed streamed-payload pattern:

- all six tested routes expose inline `self.__next_f.push(...)` app-router payloads
- the real-estate-broker obligations block appears in the streamed payload of all six tested routes, not just `kyc-complete`
  - `As a real estate broker, you have these legal obligations:`
  - `Internal policies (SVZ) and risk assessment (§ 21, § 21a)`
- the term `KYC Complete` also appears in the streamed payload across all six tested routes, including ordinary public pages like `/en/about_us` and `/en/risk_methodology`
- `client-form` is the one tested route that additionally carries bridge-specific secure-portal copy such as:
  - `Secure KYC Information Portal`
  - `End-to-End Encrypted Secure Submission`
- the ordinary public pages did not appear to carry that bridge-specific secure-portal copy, but they still inherited the broader educational/compliance block and `KYC Complete` vocabulary
- payload counts remain small and stable per route family, which suggests this is not random page noise but a systematic shared streamed payload or shared layout-level content injection

Why this sharpens the architecture inference further:

- The payload-boundary problem is broader than bridge-route contamination.
- AML PROOF appears to stream a shared public-route payload that includes content and vocabulary from route families that should be isolated from one another.
- Because ordinary public trust pages such as `about_us` and `risk_methodology` still receive `KYC Complete` vocabulary and the same real-estate-broker obligations block in the app-router stream, the issue likely sits in a shared layout, message catalog, or route-group payload layer rather than in one miswired page component.
- That means the earlier bridge-flow concern now generalizes into a stronger architecture concern: public route families may not have clean payload ownership at all.
- This also weakens confidence in source-level audits, because the first response contains route-irrelevant workflow language that can blur what content actually belongs to the page contract.

Broader route-matrix evidence now narrows the scope of that shared payload more precisely.

Additional tested public routes:

- homepage: `/en`
- operational/status: `/en/status`
- trust/legal/commercial: `/en/faq`, `/en/contact`, `/en/pricing_terms`, `/en/security_overview`
- SEO landing pages: `/en/aml-software`, `/en/aml-zakon`
- bridge flows: `/en/client-form`, `/en/kyc-complete`

Observed route-group pattern:

- the shared public payload markers are present on:
  - `/en`
  - `/en/faq`
  - `/en/contact`
  - `/en/security_overview`
  - `/en/aml-software`
  - `/en/aml-zakon`
  - `/en/client-form`
  - `/en/kyc-complete`
- on all of those routes, the streamed app-router payload contains at least:
  - `As a real estate broker, you have these legal obligations:`
  - `Internal policies (SVZ) and risk assessment (§ 21, § 21a)`
  - `KYC Complete`
- `client-form` remains a special case on top of that shared payload, because it also contains bridge-specific messages:
  - `Secure KYC Information Portal`
  - `End-to-End Encrypted Secure Submission`
- two tested routes behave differently and currently look like exceptions:
  - `/en/status`: no observed `self.__next_f.push(...)` stream payload at all in the tested response
  - `/en/pricing_terms`: only `10` pushes and `1` extracted blob, with none of the leaked broker-block / `KYC Complete` markers present

Why this sharpens the architecture inference further:

- The leakage is not universal across every public route, so it is probably not one unavoidable whole-site transport artifact.
- Instead, the evidence now fits a narrower but still serious hypothesis: most ordinary public pages and bridge flows share one app-router public route-group/layout stream, while some special surfaces such as `status` and `pricing_terms` are implemented through a different rendering path or a more isolated payload contract.
- That makes the bug more actionable architecturally: the product likely has at least two public-surface implementations, one broad shared-stream path with weak payload boundaries and one smaller exception path with tighter isolation.
- This split is useful competitively, because it suggests AML PROOF already has precedent for narrower payload contracts on some pages, but applies them inconsistently.

A closer source/response comparison now refines those exceptions further.

Additional direct comparison pages:

- main shared-stream pages:
  - `/en`
  - `/en/security_overview`
  - `/en/client-form`
- exception candidates:
  - `/en/pricing_terms`
  - `/en/status`

Observed rendering-path differences:

- `/en`, `/en/security_overview`, and `/en/client-form` all behave like the same core public app-router HTML path:
  - `200` responses
  - `content-type: text/html; charset=utf-8`
  - `vary: rsc, next-router-state-tree, next-router-prefetch, next-router-segment-prefetch`
  - `cache-control: private, no-cache, no-store, max-age=0, must-revalidate`
  - inline `self.__next_f.push(...)` streams present
  - same early shared script family, including identical top chunk prefixes and Turbopack runtime
- `/en/pricing_terms` is not a clean isolated page implementation after all:
  - returns `404`
  - `x-matched-path: /_not-found`
  - still uses the same broad app-router HTML path characteristics as the main public pages
  - same `text/html` content type
  - same app-router `vary` pattern
  - same no-store cache policy
  - still includes `self.__next_f.push(...)` payloads, just fewer of them (`10` pushes)
  - still includes the same generic marketing title/description and schema/gtag shell, but without the leaked broker-block / `KYC Complete` markers
- `/en/status` is the real exception path:
  - returns `307`
  - `content-type: text/plain`
  - no `x-matched-path`
  - no HTML body, no schema, no gtag, no scripts, no RSC markers, no `self.__next_f.push(...)`
  - `cache-control: public, max-age=0, must-revalidate`

Why this sharpens the architecture inference further:

- `pricing_terms` is not evidence of a cleaner, intentionally isolated public page contract. It is better explained as a branded not-found response traveling through the same main app-router shell, but landing on a smaller `_not-found` payload branch.
- That means the earlier apparent `pricing_terms` cleanliness was misleading. It is probably not a healthy special-case implementation, just a missing route that avoids the leaked payload markers because `_not-found` has a narrower stream.
- `status`, by contrast, really does appear to sit outside the main HTML/RSC public page path entirely, likely as a redirect or externalized operational surface.
- So the public boundary is now clearer:
  - one main app-router HTML/RSC path covering homepage, trust pages, SEO pages, and bridge flows, with over-shared payloads
  - one special redirect-style operational path for `status`
  - one `_not-found` branch inside the main public app-router path, which can look cleaner simply because it is missing the heavier shared stream
- This is a stronger architecture inference than the previous turn because it explains the exceptions without overstating them as deliberate clean implementations.

New direct probes sharpen the status and missing-page story further.

Additional tested routes:

- `status`
  - `/status`
  - `/en/status`
- missing SEO/legal candidates
  - `/en/aml-identifikace`
  - `/en/aml-dotaznik`
  - `/en/aml-formular`
  - `/en/aml-pro-ucetni`

Observed behavior:

- `/status` is a real public page on the main HTML/RSC surface
  - `200`
  - `x-matched-path: /status`
  - `text/html; charset=utf-8`
  - `39` observed `self.__next_f.push(...)` calls
  - title: `Stav systémů | AML PROOF | AML PROOF`
- `/en/status` is not a public localized status page at all
  - `307`
  - `location: /cs/login?callbackUrl=%2Fen%2Fstatus`
  - `text/plain`
  - no HTML shell, no scripts, no RSC markers
- the questionable SEO/legal candidates all behave like the same branded `_not-found` branch inside the main public shell:
  - `/en/aml-identifikace` -> `404`, `x-matched-path: /_not-found`, `10` pushes
  - `/en/aml-dotaznik` -> `404`, `x-matched-path: /_not-found`, `10` pushes
  - `/en/aml-formular` -> `404`, `x-matched-path: /_not-found`, `10` pushes
  - `/en/aml-pro-ucetni` -> `404`, `x-matched-path: /_not-found`, `10` pushes
  - all of them keep the generic marketing title and avoid the leaked broker-block / `KYC Complete` markers, just like `pricing_terms`

Why this sharpens the architecture inference further:

- The `_not-found` pattern is now reproducible across multiple missing public routes, not just `pricing_terms`. That makes the smaller 404 payload shape look like a stable branch of the main public app-router shell rather than a page-specific anomaly.
- The operational/status surface is also clearer now: root `/status` is a live public page on the main shell, but `/en/status` is routed into auth/login instead of a localized public equivalent.
- That means AML PROOF is not merely using a separate operational redirect path. It has a more specific inconsistency: the conceptual status surface is split between a public root page and an auth-gated localized variant.
- This is a concrete route-ownership bug, not just an architectural curiosity, because the same conceptual public surface behaves differently depending on locale prefix.

A broader route-matrix check now shows that this split is not the normal public-page pattern.

Additional conceptual public surfaces tested:

- trust / utility pages:
  - `about_us`
  - `security_overview`
  - `risk_methodology`
  - `obligatorytest`
  - `faq`
  - `contact`
  - `screening`
- each tested at:
  - root path
  - `/en/...`
  - `/cs/...`

Observed pattern across all seven tested conceptual pages:

- root path is public HTML
  - `200`
  - `x-matched-path: /[locale]/...`
- `/en/...` is also public HTML
  - `200`
  - `x-matched-path: /[locale]/...`
- `/cs/...` does not fall into auth
  - `307`
  - `location: /<root-path>`
  - `text/plain`

Examples:

- `/about_us` -> `200`, `/en/about_us` -> `200`, `/cs/about_us` -> `307` to `/about_us`
- `/faq` -> `200`, `/en/faq` -> `200`, `/cs/faq` -> `307` to `/faq`
- `/screening` -> `200`, `/en/screening` -> `200`, `/cs/screening` -> `307` to `/screening`

Why this sharpens the architecture inference further:

- The root-public versus localized-auth split is not a general public-route rule.
- For the tested trust and utility pages, AML PROOF uses one consistent ownership model:
  - root and `/en/...` stay public
  - `/cs/...` normalizes back to root without entering auth middleware
- That makes the status behavior look more isolated and more clearly buggy, not just one instance of a broader locale policy.
- In other words, the site already demonstrates a stable public-locale normalization pattern on multiple conceptual pages, which makes the `/en/status` login interception harder to excuse as intentional design.
- This is useful competitively because it identifies a sharper defect class: not generic locale instability, but conceptual-page ownership drift on a specific operational surface.

Additional special-path comparison now makes that isolation stronger.

Additional conceptual pages tested at root, `/en/...`, and `/cs/...`:

- `blog`
- `risks`
- `pricing_terms`
- `status`

Observed pattern:

- `blog` follows the normal public ownership pattern
  - `/blog` -> `200`, `x-matched-path: /[locale]/blog`
  - `/en/blog` -> `200`, `x-matched-path: /[locale]/blog`
  - `/cs/blog` -> `307` to `/blog`
- `risks` also follows the normal public ownership pattern
  - `/risks` -> `200`, `x-matched-path: /[locale]/risks`
  - `/en/risks` -> `200`, `x-matched-path: /[locale]/risks`
  - `/cs/risks` -> `307` to `/risks`
- `pricing_terms` follows the stable branded `_not-found` pattern rather than a public/live pattern
  - `/pricing_terms` -> `404`, `x-matched-path: /_not-found`
  - `/en/pricing_terms` -> `404`, `x-matched-path: /_not-found`
  - `/cs/pricing_terms` -> `307` to `/pricing_terms`
- `status` remains the outlier
  - `/status` -> `200`, `x-matched-path: /status`
  - `/en/status` -> `307` to `/cs/login?callbackUrl=%2Fen%2Fstatus`
  - `/cs/status` -> `307` to `/cs/login?callbackUrl=%2Fcs%2Fstatus`

Why this sharpens the architecture inference further:

- The status split is now the only reproduced case in this route family sample where a conceptual public surface changes ownership class from public at root to auth-gated under locale-prefixed variants.
- `blog` and `risks` show that utility/editorial or educational pages can follow the normal public normalization contract just fine.
- `pricing_terms` shows a different, still-consistent failure mode: missing route inventory that resolves through branded `_not-found` rather than auth.
- So the evidence now supports a cleaner three-way classification:
  - normal public conceptual pages: root + `/en/...` public, `/cs/...` normalizes to root
  - missing public pages: root and `/en/...` fall into branded `_not-found`, `/cs/...` normalizes to the missing root path
  - status-like ownership bug: root public, but locale-prefixed variants are intercepted by auth middleware
- That is a tighter architecture inference than the previous turn because it isolates `status` as a distinct governance defect rather than just an arbitrary special path.

Why this matters competitively:

- Status and incident pages are trust-critical. A competitor should never let a public status page exist at root while the localized variant of the same page falls into login middleware.
- Missing public acquisition pages resolving through one consistent branded `_not-found` branch is at least predictable, even if still sloppy. But a public status surface that flips from public to auth-gated by locale prefix feels much worse, because it makes operational trust information look accidentally hidden.
- The broader route matrix makes the contrast stronger: AML PROOF already knows how to keep conceptual public pages public across root and English entry paths, so the status split looks like governance drift rather than a product-wide limitation.
- The refined model now separates three issues clearly:
  - predictable but undesirable branded `_not-found` behavior for missing public pages
  - a normal public normalization pattern on many trust and editorial pages
  - a more serious ownership split on the status surface itself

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

### Protected workspace typos are treated as valid login targets instead of route misses

Fresh public probes against protected route families and obvious near-miss variants show that AML PROOF currently uses login as a substitute for not-found handling across much of the authenticated workspace namespace.

Tested live protected routes and near-miss variants:

- account family
  - `/account`, `/en/account`
  - `/accountx`, `/en/accountx`
- obliged-entity governance family
  - `/oe_profile`, `/en/oe_profile`
  - `/oe_profilex`, `/en/oe_profilex`
- case-operation family
  - `/new_case`, `/en/new_case`
  - `/new_casex`, `/en/new_casex`

Observed behavior:

- all real protected routes redirect to login, which is expected for a public unauthenticated probe
  - `/account` -> `307` to `/cs/login?callbackUrl=%2Faccount`
  - `/en/account` -> `307` to `/cs/login?callbackUrl=%2Fen%2Faccount`
  - `/oe_profile` -> `307` to `/cs/login?callbackUrl=%2Foe_profile`
  - `/en/oe_profile` -> `307` to `/cs/login?callbackUrl=%2Fen%2Foe_profile`
  - `/new_case` -> `307` to `/cs/login?callbackUrl=%2Fnew_case`
  - `/en/new_case` -> `307` to `/cs/login?callbackUrl=%2Fen%2Fnew_case`
- but the obvious typo variants behave exactly the same way instead of failing as route misses
  - `/accountx` -> `307` to `/cs/login?callbackUrl=%2Faccountx`
  - `/en/accountx` -> `307` to `/cs/login?callbackUrl=%2Fen%2Faccountx`
  - `/oe_profilex` -> `307` to `/cs/login?callbackUrl=%2Foe_profilex`
  - `/en/oe_profilex` -> `307` to `/cs/login?callbackUrl=%2Fen%2Foe_profilex`
  - `/new_casex` -> `307` to `/cs/login?callbackUrl=%2Fnew_casex`
  - `/en/new_casex` -> `307` to `/cs/login?callbackUrl=%2Fen%2Fnew_casex`
- all twelve tested responses shared the same pattern:
  - `HTTP/2 307`
  - `location: /cs/login?callbackUrl=<original path>`
  - no `x-matched-path`
  - `content-type: text/plain`

Why this is a concrete product and UX bug:

- The product is publicly asserting that a typo like `/en/accountx` is a valid destination worth preserving as a post-login callback.
- That hides route validity from evaluators and operators, because login challenge and route existence are being conflated.
- It is worse than a simple auth gate: the system preserves an invalid path as though it were meaningful application state.
- For a compliance product, that makes the authenticated surface feel loosely governed. A user cannot tell whether they hit a real protected page or just a typo that middleware swallowed.

Why this sharpens the architecture inference:

- AML PROOF appears to resolve auth challenge before route existence for a broad protected-workspace matcher.
- This is different from the normal public route families, where many typos correctly resolve through `/_not-found`.
- It also differs from live operator families like `admin` and `launch`, whose own typos fall cleanly to `/_not-found` rather than into login.
- So the current model gets sharper again:
  - public live route families: route existence checked normally
  - public missing routes: branded `/_not-found`
  - special operational drift: `status` locale variants collapse into login
  - protected workspace families: both valid routes and obvious typos are absorbed by auth middleware before not-found resolution

Broader reproduction now shows this is the normal behavior across most core workspace namespaces, not a small subset.

Additional protected families tested at both root and `/en/...`, along with obvious `...x` near-miss variants:

- workflow/account families:
  - `continue`
  - `report`
  - `old_cases`
  - `cancel_subscription`
- obliged-entity governance families:
  - `obliged_entity`
  - `oe_aml_policy`
  - `oe_bwra`
  - `oe_cdd_kyc`
  - `oe_mlro`
  - `oe_outsourcing`
  - `oe_risk_apetite`
  - `oe_str_sar`
  - `oe_internal_policy`
  - `oe_training`

Observed pattern across all 56 additional requests:

- every real protected route redirected to login with a preserved callback target
- every typo variant did exactly the same thing
- there were no observed family-level exceptions in this sample
- all responses shared the same public signature:
  - `HTTP/2 307`
  - `location: /cs/login?callbackUrl=<original path>`
  - no `x-matched-path`
  - `content-type: text/plain`

Representative examples:

- `/continue` -> `/cs/login?callbackUrl=%2Fcontinue`
- `/continuex` -> `/cs/login?callbackUrl=%2Fcontinuex`
- `/en/report` -> `/cs/login?callbackUrl=%2Fen%2Freport`
- `/en/reportx` -> `/cs/login?callbackUrl=%2Fen%2Freportx`
- `/oe_bwra` -> `/cs/login?callbackUrl=%2Foe_bwra`
- `/oe_bwrax` -> `/cs/login?callbackUrl=%2Foe_bwrax`
- `/en/oe_internal_policy` -> `/cs/login?callbackUrl=%2Fen%2Foe_internal_policy`
- `/en/oe_internal_policyx` -> `/cs/login?callbackUrl=%2Fen%2Foe_internal_policyx`

Why this sharpens the architecture inference further:

- The auth-first matcher appears to span most of the core authenticated product surface exposed in `robots.txt`, including case workflow, reporting, billing/account, obliged-entity governance, and training-governance pages.
- The callback-preservation logic is not selective. It preserves invalid route strings just as readily as real routes, which suggests it is operating on a coarse path-family matcher rather than a registry of actual route definitions.
- The product therefore appears to have two very different standards for route validity:
  - public route families often distinguish route misses from real pages
  - protected workspace families largely do not, at least before login
- This makes the boundary clearer than before: the protected-workspace namespace behaves like one broad auth-owned surface that validates membership in a family prefix, not actual route existence.

Why this matters competitively:

- A stronger competitor should treat protected route validity as part of trust, not as an invisible middleware concern.
- Users should only be asked to log in for routes that actually exist and are supported.
- Invalid protected URLs should fail as protected-not-found states, not as generic login redirects carrying bogus callback targets.
- The fact that this behavior spans so many compliance-critical route families raises the issue from a routing quirk to a product-governance weakness.

A follow-up path-shape probe makes the matcher look even coarser.

Additional tested invalid subpaths:

- protected workspace families:
  - `/account/extra`, `/en/account/extra`
  - `/oe_profile/extra`, `/en/oe_profile/extra`
  - `/new_case/extra`, `/en/new_case/extra`
  - `/report/extra`, `/en/report/extra`
- real operator-route controls:
  - `/admin/extra`, `/en/admin/extra`
  - `/launch/extra`, `/en/launch/extra`

Observed behavior:

- all eight protected-family subpaths still redirected to login with the full invalid path preserved inside `callbackUrl`
  - `/account/extra` -> `/cs/login?callbackUrl=%2Faccount%2Fextra`
  - `/en/account/extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2Fextra`
  - `/oe_profile/extra` -> `/cs/login?callbackUrl=%2Foe_profile%2Fextra`
  - `/en/oe_profile/extra` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%2Fextra`
  - `/new_case/extra` -> `/cs/login?callbackUrl=%2Fnew_case%2Fextra`
  - `/en/new_case/extra` -> `/cs/login?callbackUrl=%2Fen%2Fnew_case%2Fextra`
  - `/report/extra` -> `/cs/login?callbackUrl=%2Freport%2Fextra`
  - `/en/report/extra` -> `/cs/login?callbackUrl=%2Fen%2Freport%2Fextra`
- by contrast, extra segments under real operator-route families fail cleanly as route misses
  - `/admin/extra` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin/extra` -> `404`, `x-matched-path: /_not-found`
  - `/launch/extra` -> `404`, `x-matched-path: /_not-found`
  - `/en/launch/extra` -> `404`, `x-matched-path: /_not-found`

Why this sharpens the architecture inference further:

- The protected-workspace matcher is not just forgiving about near-miss leaf names. It appears to absorb arbitrary deeper subpaths under those namespaces too.
- That makes the current best explanation a prefix-style auth matcher or middleware rule, not a route-definition-aware redirect layer.
- The contrast with `admin` and `launch` is useful because those route families still behave like normal routed pages with ordinary nested-path misses.
- So the product likely has two different non-public ownership models:
  - route-definition-aware operator families that miss cleanly
  - broad protected workspace families that hand any matching prefix to login before validating the rest of the path

Why this matters competitively:

- This deepens the trust problem. The system is not only endorsing typo paths, it is effectively endorsing arbitrary nested junk under core compliance workflows as plausible post-login destinations.
- A stronger competitor should require exact route allowlisting before callback preservation, not just family-prefix matching.
- Exact protected-route matching makes login recovery safer, easier to reason about, and much less misleading during evaluation or support.

A query-shape probe makes the callback-preservation problem even broader.

Additional tested URLs:

- protected workspace routes with extra query state:
  - `/account?junk=1`
  - `/accountx?junk=1`
  - `/account/extra?junk=1`
  - `/en/account?foo=%2Fbar&x=1`
  - `/en/accountx?foo=%2Fbar&x=1`
  - `/en/account/extra?foo=%2Fbar&x=1`
  - `/report?next=wat`
  - `/reportx?next=wat`
  - `/en/report/extra?next=wat`
- operator-route controls:
  - `/admin?junk=1`
  - `/admin/extra?junk=1`

Observed behavior:

- all nine protected-route probes redirected to login and preserved the entire invalid path plus query string inside `callbackUrl`
  - `/account?junk=1` -> `/cs/login?callbackUrl=%2Faccount%3Fjunk%3D1`
  - `/accountx?junk=1` -> `/cs/login?callbackUrl=%2Faccountx%3Fjunk%3D1`
  - `/account/extra?junk=1` -> `/cs/login?callbackUrl=%2Faccount%2Fextra%3Fjunk%3D1`
  - `/en/account?foo=%2Fbar&x=1` -> `/cs/login?callbackUrl=%2Fen%2Faccount%3Ffoo%3D%252Fbar%26x%3D1`
  - `/en/accountx?foo=%2Fbar&x=1` -> `/cs/login?callbackUrl=%2Fen%2Faccountx%3Ffoo%3D%252Fbar%26x%3D1`
  - `/en/account/extra?foo=%2Fbar&x=1` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2Fextra%3Ffoo%3D%252Fbar%26x%3D1`
  - `/report?next=wat` -> `/cs/login?callbackUrl=%2Freport%3Fnext%3Dwat`
  - `/reportx?next=wat` -> `/cs/login?callbackUrl=%2Freportx%3Fnext%3Dwat`
  - `/en/report/extra?next=wat` -> `/cs/login?callbackUrl=%2Fen%2Freport%2Fextra%3Fnext%3Dwat`
- control behavior stayed cleaner on the operator family:
  - `/admin?junk=1` stayed on the real `/[locale]/admin` route with `200`
  - `/admin/extra?junk=1` failed as `404` via `/_not-found`

Why this sharpens the architecture inference further:

- The protected matcher is not merely preserving bad paths. It is preserving whole raw request targets, including irrelevant or malformed query context.
- That makes the current behavior look even less like a deliberate login-recovery mechanism and more like a coarse "take whatever matched the protected prefix and wrap it in `callbackUrl`" rule.
- The double-encoded `%252Fbar` example strengthens that inference, because it shows the system is forwarding raw query state mechanically rather than validating it as meaningful workflow context.
- The contrast with `admin` remains useful: real operator routes still behave like normal pages that tolerate harmless query strings but reject invalid nested paths.

Why this matters competitively:

- A compliance product should not imply that arbitrary query junk is part of a supported post-login workflow.
- Callback preservation should be based on validated route state, not on whatever request string happened to arrive before auth.
- Exact route validation should be paired with query allowlists or route-specific state schemas, so only meaningful workflow context survives a login redirect.

A normalization-boundary probe makes the callback behavior more precise.

Additional tested path shapes:

- protected families:
  - `/account%2Fextra`
  - `/en/account%2Fextra`
  - `/account//extra`
  - `/en/account//extra`
  - `/report%2Fextra?junk=1`
  - `/en/report//extra?junk=1`
- operator-route controls:
  - `/admin%2Fextra`
  - `/en/admin%2Fextra`
  - `/admin//extra`
  - `/en/admin//extra`

Observed behavior:

- encoded-slash variants under protected families still redirect to login and preserve the encoded junk inside `callbackUrl`
  - `/account%2Fextra` -> `/cs/login?callbackUrl=%2Faccount%252Fextra`
  - `/en/account%2Fextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%252Fextra`
  - `/report%2Fextra?junk=1` -> `/cs/login?callbackUrl=%2Freport%252Fextra%3Fjunk%3D1`
- doubled-slash variants normalize first, then continue into the already-known invalid-subpath behavior
  - `/account//extra` -> `308` to `/account/extra`
  - `/en/account//extra` -> `308` to `/en/account/extra`
  - `/en/report//extra?junk=1` -> `308` to `/en/report/extra?junk=1`
- operator-route controls remain stricter
  - encoded-slash variants fail cleanly as `404` via `/_not-found`
    - `/admin%2Fextra`
    - `/en/admin%2Fextra`
  - doubled-slash variants normalize first
    - `/admin//extra` -> `308` to `/admin/extra`
    - `/en/admin//extra` -> `308` to `/en/admin/extra`
  - and from the earlier probe, those normalized operator subpaths then fail cleanly through `/_not-found`

Why this sharpens the architecture inference further:

- The protected matcher sits after some generic URL normalization like slash collapsing, but before exact route validation.
- Encoded slash content is not decoded into a strict route check. Instead it is preserved as raw request material and forwarded into `callbackUrl`.
- That makes the protected auth boundary look even more mechanical: normalize a little, match a broad protected prefix, then wrap the remaining request target into login state.
- The operator controls again show a different ownership model, where the path is normalized but still subjected to route-aware miss handling.

Why this matters competitively:

- Good auth-entry behavior needs both normalization discipline and exact route validation.
- A competitor should normalize equivalent URLs consistently, then validate the normalized result against a strict route registry before preserving any callback.
- Preserving encoded path junk inside login callbacks makes the product feel careless about workflow identity, which is especially bad in a compliance context.

A dot-segment probe sharpens the normalization story further.

Additional tested paths, using `curl --path-as-is` so the request keeps raw dot segments:

- protected families:
  - `/account/./extra`
  - `/en/account/./extra`
  - `/account/../extra`
  - `/en/account/../extra`
  - `/report/./extra?junk=1`
  - `/en/report/../extra?junk=1`
- operator-route controls:
  - `/admin/./extra`
  - `/en/admin/./extra`
  - `/admin/../extra`
  - `/en/admin/../extra`

Observed behavior:

- `.` segments are normalized away before callback handling
  - `/account/./extra` -> `/cs/login?callbackUrl=%2Faccount%2Fextra`
  - `/en/account/./extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2Fextra`
  - `/report/./extra?junk=1` -> `/cs/login?callbackUrl=%2Freport%2Fextra%3Fjunk%3D1`
- `..` segments are also normalized, but the resulting path can escape the protected family and still fall into login handling
  - `/account/../extra` -> `/cs/login?callbackUrl=%2Fextra`
  - `/en/account/../extra` -> `/cs/login?callbackUrl=%2Fen%2Fextra`
  - `/en/report/../extra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Fextra%3Fjunk%3D1`
- operator controls split in an important way
  - `/admin/./extra` and `/en/admin/./extra` fail cleanly as `404` via `/_not-found`
  - but `/admin/../extra` -> `/cs/login?callbackUrl=%2Fextra`
  - and `/en/admin/../extra` -> `/cs/login?callbackUrl=%2Fen%2Fextra`

Why this sharpens the architecture inference further:

- The system is doing at least some path normalization before deciding what to do next. `.` and `..` are not preserved verbatim.
- But normalization is still not followed by a consistent route-existence decision.
- In protected families, normalized results are still wrapped into login callbacks.
- More importantly, an operator-family path like `/admin/../extra` can normalize out of the operator namespace and then fall into the broader login catch-all for `/extra`, which links the protected-workspace problem to the already-seen arbitrary-unknown-path login behavior.
- So the current best model gets sharper again:
  - some generic path normalization happens first
  - then different ownership branches compete over the normalized result
  - exact route validation is still not the decisive gate before login fallback or callback preservation

Why this matters competitively:

- A stronger competitor should normalize first, then make one explicit decision from a strict route registry: real route, protected-not-found, public not-found, or auth challenge.
- Normalization should never let a request escape one route family and quietly inherit a different fallback contract like generic login.
- In a compliance product, route-family escape via normalized dot segments makes the platform feel much less governed than it should.

A path-parameter probe shows the same raw-target preservation pattern.

Additional tested URLs, using `curl --path-as-is` so semicolon path parameters are sent literally:

- protected families:
  - `/account;foo=1`
  - `/en/account;foo=1`
  - `/account/extra;foo=1`
  - `/en/account/extra;foo=1`
  - `/report;next=wat?junk=1`
  - `/en/report/extra;next=wat?junk=1`
- operator-route controls:
  - `/admin;foo=1`
  - `/en/admin;foo=1`
  - `/admin/extra;foo=1`
  - `/en/admin/extra;foo=1`

Observed behavior:

- all six protected-family probes redirected to login and preserved the semicolon path material inside `callbackUrl`
  - `/account;foo=1` -> `/cs/login?callbackUrl=%2Faccount%3Bfoo%3D1`
  - `/en/account;foo=1` -> `/cs/login?callbackUrl=%2Fen%2Faccount%3Bfoo%3D1`
  - `/account/extra;foo=1` -> `/cs/login?callbackUrl=%2Faccount%2Fextra%3Bfoo%3D1`
  - `/en/account/extra;foo=1` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2Fextra%3Bfoo%3D1`
  - `/report;next=wat?junk=1` -> `/cs/login?callbackUrl=%2Freport%3Bnext%3Dwat%3Fjunk%3D1`
  - `/en/report/extra;next=wat?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2Fextra%3Bnext%3Dwat%3Fjunk%3D1`
- all four operator-route controls failed cleanly through `/_not-found`
  - `/admin;foo=1`
  - `/en/admin;foo=1`
  - `/admin/extra;foo=1`
  - `/en/admin/extra;foo=1`

Why this sharpens the architecture inference further:

- The protected matcher is not merely permissive about slashes, dot segments, or query strings. It also treats semicolon path parameters as preservable callback state.
- That further supports the same mechanical model: if the request lands in a protected-family branch, much of the raw path target is simply wrapped into `callbackUrl` instead of being validated as route-safe state.
- The contrast with `admin` stays strong. Operator routes treat the semicolon form as a route miss, not as something worth preserving for post-login recovery.
- This makes the split between the broad protected-family matcher and the route-aware operator families even harder to explain as intentional product design.

Why this matters competitively:

- A stronger competitor should validate callback state against a structured route schema, not preserve ad hoc URL path parameters as if they were meaningful workflow identity.
- Protected login recovery should only survive explicitly supported path and query forms.
- In a compliance product, preserving semicolon path junk as workflow state makes the auth boundary look improvised instead of governed.

An encoded-dot-segment probe tightens the normalization model even further.

Additional tested paths, again with `curl --path-as-is`:

- protected families:
  - `/account/%2e%2e/extra`
  - `/en/account/%2e%2e/extra`
  - `/account/%2e/extra`
  - `/en/account/%2e/extra`
  - `/report/%2e%2e/extra?junk=1`
  - `/en/report/%2e/extra?junk=1`
- operator-route controls:
  - `/admin/%2e%2e/extra`
  - `/en/admin/%2e%2e/extra`
  - `/admin/%2e/extra`
  - `/en/admin/%2e/extra`

Observed behavior:

- encoded `%2e` is decoded and normalized like a normal `.` segment
  - `/account/%2e/extra` -> `/cs/login?callbackUrl=%2Faccount%2Fextra`
  - `/en/account/%2e/extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2Fextra`
  - `/en/report/%2e/extra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2Fextra%3Fjunk%3D1`
- encoded `%2e%2e` is decoded and normalized like a normal `..` segment
  - `/account/%2e%2e/extra` -> `/cs/login?callbackUrl=%2Fextra`
  - `/en/account/%2e%2e/extra` -> `/cs/login?callbackUrl=%2Fen%2Fextra`
  - `/report/%2e%2e/extra?junk=1` -> `/cs/login?callbackUrl=%2Fextra%3Fjunk%3D1`
- operator controls again split by the normalized result
  - `%2e` forms fail cleanly after normalization
    - `/admin/%2e/extra` -> `404`, `x-matched-path: /_not-found`
    - `/en/admin/%2e/extra` -> `404`, `x-matched-path: /_not-found`
  - but `%2e%2e` forms normalize out of the operator family and then fall into login handling
    - `/admin/%2e%2e/extra` -> `/cs/login?callbackUrl=%2Fextra`
    - `/en/admin/%2e%2e/extra` -> `/cs/login?callbackUrl=%2Fen%2Fextra`

Why this sharpens the architecture inference further:

- The router is not treating `%2e` and `%2e%2e` as opaque encoded junk. It is decoding and normalizing them before ownership resolution.
- That means the problem is not just raw-target preservation. It is also the lack of a strict route-family-aware decision after normalization has already happened.
- Encoded `..` behaves just like raw `..`: it can escape an intended family and still inherit the broader login fallback instead of a clean route miss.
- This strengthens the current best model:
  - decode and normalize path syntax first
  - then choose among competing ownership branches
  - but still fail to enforce exact route validity or family-safe fallback after normalization

Why this matters competitively:

- A stronger competitor should treat decoded-normalized paths as the only canonical input to route validation.
- After normalization, the system should re-check both exact route existence and allowed route family, rather than letting escaped results fall into a generic login catch-all.
- In a compliance product, the fact that encoded `..` can still escape one namespace and inherit another fallback contract is a real governance smell.

A backslash-shape probe adds one more useful boundary.

Additional tested paths, again with `curl --path-as-is`:

- protected families:
  - `/account%5Cextra`
  - `/en/account%5Cextra`
  - `/account/%5Cextra`
  - `/en/account/%5Cextra`
  - `/report%5Cextra?junk=1`
  - `/en/report/%5Cextra?junk=1`
- operator-route controls:
  - `/admin%5Cextra`
  - `/en/admin%5Cextra`
  - `/admin/%5Cextra`
  - `/en/admin/%5Cextra`

Observed behavior:

- protected-family probes again redirect to login and preserve the backslash-shaped material inside `callbackUrl`
  - `/account%5Cextra` -> `/cs/login?callbackUrl=%2Faccount%255Cextra`
  - `/en/account%5Cextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%255Cextra`
  - `/account/%5Cextra` -> `/cs/login?callbackUrl=%2Faccount%2F%255Cextra`
  - `/en/account/%5Cextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2F%255Cextra`
  - `/report%5Cextra?junk=1` -> `/cs/login?callbackUrl=%2Freport%255Cextra%3Fjunk%3D1`
  - `/en/report/%5Cextra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2F%255Cextra%3Fjunk%3D1`
- operator-route controls reject the same shape as ordinary misses
  - `/admin%5Cextra` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin%5Cextra` -> `404`, `x-matched-path: /_not-found`
  - `/admin/%5Cextra` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin/%5Cextra` -> `404`, `x-matched-path: /_not-found`

Why this sharpens the architecture inference further:

- Unlike `%2e` and `%2e%2e`, `%5C` is not being normalized into a route-aware separator before ownership resolution. It is preserved as opaque encoded material.
- But the important split remains the same: once a request lands in a protected-family branch, even opaque encoded junk is treated as preservable callback state rather than as a route miss.
- That makes the protected login behavior look less like route validation and more like a coarse prefix-owned request wrapper: if the leading family matches, preserve most of the remaining raw target mechanically.
- The operator controls again show a different contract, where the same encoded-shape junk is rejected by route-aware miss handling.

Why this matters competitively:

- A stronger competitor should define one callback-state contract for malformed encoded separators too, not only for slash, dot-segment, and query cases.
- Unsupported encoded path material should fail into protected-not-found states instead of being preserved as if it were meaningful workflow identity.
- In a compliance product, preserving encoded backslash junk inside login callbacks is another sign that auth-entry behavior is being driven by a broad matcher instead of a governed route registry.

A case-variant probe broadens the login-catch-all problem beyond the originally mapped exact lowercase families.

Additional tested paths:

- protected-family names with case changes:
  - `/Account`
  - `/en/Account`
  - `/ACCOUNT`
  - `/en/ACCOUNT`
  - `/Report`
  - `/en/Report`
- operator-family names with case changes:
  - `/Admin`
  - `/en/Admin`
  - `/ADMIN`
  - `/en/ADMIN`

Observed behavior:

- all ten case-variant probes redirect to login and preserve the mixed-case path inside `callbackUrl`
  - `/Account` -> `/cs/login?callbackUrl=%2FAccount`
  - `/en/Account` -> `/cs/login?callbackUrl=%2Fen%2FAccount`
  - `/ACCOUNT` -> `/cs/login?callbackUrl=%2FACCOUNT`
  - `/en/ACCOUNT` -> `/cs/login?callbackUrl=%2Fen%2FACCOUNT`
  - `/Report` -> `/cs/login?callbackUrl=%2FReport`
  - `/en/Report` -> `/cs/login?callbackUrl=%2Fen%2FReport`
  - `/Admin` -> `/cs/login?callbackUrl=%2FAdmin`
  - `/en/Admin` -> `/cs/login?callbackUrl=%2Fen%2FAdmin`
  - `/ADMIN` -> `/cs/login?callbackUrl=%2FADMIN`
  - `/en/ADMIN` -> `/cs/login?callbackUrl=%2Fen%2FADMIN`
- these responses again share the same public signature:
  - `HTTP/2 307`
  - `location: /cs/login?callbackUrl=<original path>`
  - no `x-matched-path`
  - `content-type: text/plain`

Why this sharpens the architecture inference further:

- The current login catch-all is not limited to exact lowercase route-family names already exposed in `robots.txt`.
- Mixed-case variants of both protected families and operator-family names also collapse into the same login preservation path.
- That suggests the public pre-auth boundary is likely classifying a broader unknown-path space as login-recoverable, not simply matching a narrow allowlist of exact route identifiers.
- This is a stronger result than the earlier operator controls, because lowercase operator subpaths like `/admin/extra` cleanly 404, while case-shifted operator roots like `/Admin` now fall into login handling.
- The best current model is therefore broader than "coarse protected prefix matcher" alone:
  - some route-shape checks still produce clean `/_not-found` misses
  - but a wider catch-all login branch appears to absorb many route-like first segments, including case-variant protected names and even case-variant operator names
  - exact route existence is still not the decisive gate before auth challenge behavior

Why this matters competitively:

- A stronger competitor should make case policy explicit and deterministic: either routes are canonicalized to one case before exact validation, or non-canonical case variants fail as true misses.
- Login recovery should never imply that `/Admin`, `/ACCOUNT`, or other case-mutated paths are valid application destinations.
- In a compliance product, treating case-mutated operator and workspace paths as apparently recoverable workflow state makes the route boundary look much less governed than ordinary users would expect.

A trailing-dot probe helps bound that catch-all more precisely.

Additional tested paths:

- protected families with trailing punctuation:
  - `/account.`
  - `/en/account.`
  - `/report.`
  - `/en/report.`
- operator-family controls with trailing punctuation:
  - `/admin.`
  - `/en/admin.`
  - `/launch.`
  - `/en/launch.`

Observed behavior:

- the protected-family variants again redirect to login and preserve the dotted path inside `callbackUrl`
  - `/account.` -> `/cs/login?callbackUrl=%2Faccount.`
  - `/en/account.` -> `/cs/login?callbackUrl=%2Fen%2Faccount.`
  - `/report.` -> `/cs/login?callbackUrl=%2Freport.`
  - `/en/report.` -> `/cs/login?callbackUrl=%2Fen%2Freport.`
- the operator-family controls reject the same shape as ordinary misses
  - `/admin.` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin.` -> `404`, `x-matched-path: /_not-found`
  - `/launch.` -> `404`, `x-matched-path: /_not-found`
  - `/en/launch.` -> `404`, `x-matched-path: /_not-found`

Why this sharpens the architecture inference further:

- The login catch-all is still not just preserving exact known route names. It is willing to preserve simple punctuation-mutated protected-family names as apparently valid callback state.
- But unlike the mixed-case probe, this trailing-dot shape does not pull operator families into the same catch-all. Operator roots with a trailing dot still fail cleanly.
- That means the broader pre-auth behavior is not one totally uniform rule for all route-like first segments. It still appears to have family-sensitive branches, but the protected-workspace branch remains much too permissive about invalid variants.
- This makes the current best model a bit sharper:
  - protected workspace families accept a wide range of mutated first-segment targets and wrap them into login callbacks
  - operator families still reject some punctuation-mutated variants cleanly
  - mixed-case operator roots are a special exception that also fall into login handling
  - exact route existence remains subordinate to pre-auth branching in several route families

Why this matters competitively:

- A stronger competitor should reject punctuation-mutated protected routes the same way it rejects operator misses.
- If route canonicalization is supported at all, it should be explicit, documented, and applied before exact allowlist validation rather than silently preserved in callback state.
- In a compliance product, preserving `/account.` or `/report.` as plausible post-login destinations is another avoidable signal that route governance is looser than the domain demands.

An encoded-hash probe adds another clean boundary.

Additional tested paths, again with `curl --path-as-is`:

- protected families:
  - `/account%23extra`
  - `/en/account%23extra`
  - `/account/%23extra`
  - `/en/account/%23extra`
  - `/report%23extra?junk=1`
  - `/en/report/%23extra?junk=1`
- operator-family controls:
  - `/admin%23extra`
  - `/en/admin%23extra`
  - `/admin/%23extra`
  - `/en/admin/%23extra`

Observed behavior:

- protected-family probes redirect to login and preserve the encoded `#` material inside `callbackUrl`
  - `/account%23extra` -> `/cs/login?callbackUrl=%2Faccount%2523extra`
  - `/en/account%23extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2523extra`
  - `/account/%23extra` -> `/cs/login?callbackUrl=%2Faccount%2F%2523extra`
  - `/en/account/%23extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2F%2523extra`
  - `/report%23extra?junk=1` -> `/cs/login?callbackUrl=%2Freport%2523extra%3Fjunk%3D1`
  - `/en/report/%23extra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2F%2523extra%3Fjunk%3D1`
- operator-family controls reject the same shape as ordinary misses
  - `/admin%23extra` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin%23extra` -> `404`, `x-matched-path: /_not-found`
  - `/admin/%23extra` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin/%23extra` -> `404`, `x-matched-path: /_not-found`

Why this sharpens the architecture inference further:

- Like the earlier `%5C` result, `%23` is preserved as opaque encoded material rather than normalized into a route-aware boundary.
- Once a request lands in a protected-family branch, even fragment-shaped encoded junk is treated as preservable callback state rather than as a route miss.
- Operator families continue to apply route-aware miss handling to the same encoded shape.
- This strengthens the current model that the protected login branch is mechanically preserving a broad set of opaque encoded path material, not validating whether the remaining target still corresponds to a supported workflow route.

Why this matters competitively:

- A stronger competitor should reject unsupported encoded fragment-like path material the same way it rejects unsupported encoded separators and malformed path parameters.
- Login recovery should preserve only route-safe, schema-backed state, not arbitrary opaque encoded symbols that happen to arrive inside the path.
- In a compliance product, preserving `%23`-shaped junk inside login callbacks is another clear sign that auth-entry behavior is too permissive to be trusted as evidence of route validity.

An encoded-question-mark probe reinforces the same opaque-symbol boundary.

Additional tested paths, again with `curl --path-as-is`:

- protected families:
  - `/account%3Fextra`
  - `/en/account%3Fextra`
  - `/account/%3Fextra`
  - `/en/account/%3Fextra`
  - `/report%3Fextra?junk=1`
  - `/en/report/%3Fextra?junk=1`
- operator-family controls:
  - `/admin%3Fextra`
  - `/en/admin%3Fextra`
  - `/admin/%3Fextra`
  - `/en/admin/%3Fextra`

Observed behavior:

- protected-family probes redirect to login and preserve the encoded `?` material inside `callbackUrl`
  - `/account%3Fextra` -> `/cs/login?callbackUrl=%2Faccount%253Fextra`
  - `/en/account%3Fextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%253Fextra`
  - `/account/%3Fextra` -> `/cs/login?callbackUrl=%2Faccount%2F%253Fextra`
  - `/en/account/%3Fextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2F%253Fextra`
  - `/report%3Fextra?junk=1` -> `/cs/login?callbackUrl=%2Freport%253Fextra%3Fjunk%3D1`
  - `/en/report/%3Fextra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2F%253Fextra%3Fjunk%3D1`
- operator-family controls reject the same shape as ordinary misses
  - `/admin%3Fextra` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin%3Fextra` -> `404`, `x-matched-path: /_not-found`
  - `/admin/%3Fextra` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin/%3Fextra` -> `404`, `x-matched-path: /_not-found`

Why this sharpens the architecture inference further:

- `%3F` behaves like `%23` and `%5C`: it is preserved as opaque encoded material rather than being interpreted as a real route boundary.
- Once a request lands in a protected-family branch, the login layer still treats that opaque symbol as preservable callback state instead of rejecting the path as unsupported.
- Operator families continue to reject the same encoded shape via ordinary route-miss handling.
- This increases confidence that the protected pre-auth branch is preserving a broad family of opaque encoded-symbol variants, not just a couple of one-off edge cases.

Why this matters competitively:

- A stronger competitor should reject unsupported encoded query-like path material the same way it rejects unsupported encoded fragment-like and separator-like material.
- Callback preservation should keep only schema-backed state that survives exact route validation, not arbitrary encoded symbols embedded in path segments.
- In a compliance product, preserving `%3F`-shaped junk inside login callbacks is another signal that auth-entry behavior is endorsing malformed route state too readily.

An encoded-plus probe extends the same opaque-symbol pattern.

Additional tested paths, again with `curl --path-as-is`:

- protected families:
  - `/account%2Bextra`
  - `/en/account%2Bextra`
  - `/account/%2Bextra`
  - `/en/account/%2Bextra`
  - `/report%2Bextra?junk=1`
  - `/en/report/%2Bextra?junk=1`
- operator-family controls:
  - `/admin%2Bextra`
  - `/en/admin%2Bextra`
  - `/admin/%2Bextra`
  - `/en/admin/%2Bextra`

Observed behavior:

- protected-family probes redirect to login and preserve the encoded `+` material inside `callbackUrl`
  - `/account%2Bextra` -> `/cs/login?callbackUrl=%2Faccount%252Bextra`
  - `/en/account%2Bextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%252Bextra`
  - `/account/%2Bextra` -> `/cs/login?callbackUrl=%2Faccount%2F%252Bextra`
  - `/en/account/%2Bextra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2F%252Bextra`
  - `/report%2Bextra?junk=1` -> `/cs/login?callbackUrl=%2Freport%252Bextra%3Fjunk%3D1`
  - `/en/report/%2Bextra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2F%252Bextra%3Fjunk%3D1`
- operator-family controls reject the same shape as ordinary misses
  - `/admin%2Bextra` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin%2Bextra` -> `404`, `x-matched-path: /_not-found`
  - `/admin/%2Bextra` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin/%2Bextra` -> `404`, `x-matched-path: /_not-found`

Why this sharpens the architecture inference further:

- `%2B` behaves like `%3F`, `%23`, and `%5C`: it is preserved as opaque encoded material rather than being interpreted as a meaningful route boundary.
- Once a request lands in a protected-family branch, the login layer still treats that opaque symbol as preservable callback state instead of rejecting the path as unsupported.
- Operator families continue to reject the same encoded shape via ordinary route-miss handling.
- This increases confidence that the protected pre-auth branch is preserving a wide class of opaque encoded-symbol variants, not just symbols that resemble URL separators.

Why this matters competitively:

- A stronger competitor should reject unsupported encoded symbol material consistently, not only the symbols that look most like separators or fragment/query boundaries.
- Callback preservation should keep only route-safe, schema-backed state that survives exact route validation and per-route state checks.
- In a compliance product, preserving `%2B`-shaped junk inside login callbacks is another sign that auth-entry behavior is treating malformed route state too generously.

An encoded-space probe extends the same pattern again.

Additional tested paths, again with `curl --path-as-is`:

- protected families:
  - `/account%20extra`
  - `/en/account%20extra`
  - `/account/%20extra`
  - `/en/account/%20extra`
  - `/report%20extra?junk=1`
  - `/en/report/%20extra?junk=1`
- operator-family controls:
  - `/admin%20extra`
  - `/en/admin%20extra`
  - `/admin/%20extra`
  - `/en/admin/%20extra`

Observed behavior:

- protected-family probes redirect to login and preserve the encoded space material inside `callbackUrl`
  - `/account%20extra` -> `/cs/login?callbackUrl=%2Faccount%2520extra`
  - `/en/account%20extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2520extra`
  - `/account/%20extra` -> `/cs/login?callbackUrl=%2Faccount%2F%2520extra`
  - `/en/account/%20extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2F%2520extra`
  - `/report%20extra?junk=1` -> `/cs/login?callbackUrl=%2Freport%2520extra%3Fjunk%3D1`
  - `/en/report/%20extra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Freport%2F%2520extra%3Fjunk%3D1`
- operator-family controls reject the same shape as ordinary misses
  - `/admin%20extra` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin%20extra` -> `404`, `x-matched-path: /_not-found`
  - `/admin/%20extra` -> `404`, `x-matched-path: /_not-found`
  - `/en/admin/%20extra` -> `404`, `x-matched-path: /_not-found`

Why this sharpens the architecture inference further:

- `%20` behaves like `%2B`, `%3F`, `%23`, and `%5C`: it is preserved as opaque encoded material rather than being interpreted as a supported route-state boundary.
- Once a request lands in a protected-family branch, the login layer still treats that encoded symbol as preservable callback state instead of rejecting the path as unsupported.
- Operator families continue to reject the same encoded shape via ordinary route-miss handling.
- This increases confidence that the protected pre-auth branch is preserving a broad class of malformed encoded-symbol variants, including ordinary whitespace-shaped junk, not just symbols that look unusual or control-like.

Why this matters competitively:

- A stronger competitor should reject unsupported encoded whitespace the same way it rejects unsupported encoded separators, fragment-like symbols, query-like symbols, and punctuation variants.
- Callback preservation should keep only exact-route, schema-backed continuation state, not arbitrary encoded path material that happens to survive transport.
- In a compliance product, preserving `%20`-shaped junk inside login callbacks is another sign that auth-entry behavior is too tolerant of malformed route identity.

A wider protected-family fragment-shaped probe shows this is not limited to the first sampled workspace routes.

Additional tested paths, again with `curl --path-as-is` behavior replicated:

- deeper protected families:
  - `/oe_profile%23extra`
  - `/en/oe_profile%23extra`
  - `/oe_profile/%23extra`
  - `/en/oe_profile/%23extra`
  - `/organizations%23extra?junk=1`
  - `/en/organizations/%23extra?junk=1`
- operator-family controls:
  - `/launch%23extra`
  - `/en/launch%23extra`
  - `/admin%23extra`
  - `/en/admin/%23extra`

Observed behavior:

- deeper protected-family probes still redirect to login and preserve the encoded `#` material inside `callbackUrl`
  - `/oe_profile%23extra` -> `/cs/login?callbackUrl=%2Foe_profile%2523extra`
  - `/en/oe_profile%23extra` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%2523extra`
  - `/oe_profile/%23extra` -> `/cs/login?callbackUrl=%2Foe_profile%2F%2523extra`
  - `/en/oe_profile/%23extra` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%2F%2523extra`
  - `/organizations%23extra?junk=1` -> `/cs/login?callbackUrl=%2Forganizations%2523extra%3Fjunk%3D1`
  - `/en/organizations/%23extra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Forganizations%2F%2523extra%3Fjunk%3D1`
- operator-family controls reject the same shape as ordinary misses
  - `/launch%23extra` -> `404`
  - `/en/launch%23extra` -> `404`
  - `/admin%23extra` -> `404`
  - `/en/admin/%23extra` -> `404`

Why this sharpens the architecture inference further:

- the `%23` preservation issue is not confined to one or two protected workspace routes, it extends across additional core families exposed by the route inventory
- that makes the current model stronger: AML PROOF appears to have a broad protected-family auth-first matcher that preserves malformed fragment-shaped path state across multiple workspace namespaces
- operator families still provide the contrasting behavior, which suggests the divergence is namespace ownership, not symbol-specific handling
- this reduces the chance that the earlier `%23` findings were route-specific accidents and increases confidence that the defect is systemic across the protected workspace surface

Why this matters competitively:

- a stronger competitor should not let whole protected namespaces inherit callback preservation rules for malformed path state just because they sit behind auth
- namespace-wide exact-route validation is the safer design, especially in a compliance product where route legitimacy should feel deliberate and auditable
- widening the finding across `oe_profile` and `organizations` makes this look like a product-wide trust-governance weakness, not a local routing quirk

A wider encoded-semicolon probe shows the same namespace-level weakness for path-parameter-like state.

Additional tested paths:

- deeper protected families:
  - `/oe_profile%3Bfoo=1`
  - `/en/oe_profile%3Bfoo=1`
  - `/oe_profile/%3Bfoo=1`
  - `/en/oe_profile/%3Bfoo=1`
  - `/organizations%3Bnext=a?junk=1`
  - `/en/organizations/%3Bnext=a?junk=1`
- operator-family controls:
  - `/launch%3Bfoo=1`
  - `/en/launch%3Bfoo=1`
  - `/admin%3Bfoo=1`
  - `/en/admin/%3Bfoo=1`

Observed behavior:

- deeper protected-family probes still redirect to login and preserve the encoded semicolon material inside `callbackUrl`
  - `/oe_profile%3Bfoo=1` -> `/cs/login?callbackUrl=%2Foe_profile%253Bfoo%3D1`
  - `/en/oe_profile%3Bfoo=1` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%253Bfoo%3D1`
  - `/oe_profile/%3Bfoo=1` -> `/cs/login?callbackUrl=%2Foe_profile%2F%253Bfoo%3D1`
  - `/en/oe_profile/%3Bfoo=1` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%2F%253Bfoo%3D1`
  - `/organizations%3Bnext=a?junk=1` -> `/cs/login?callbackUrl=%2Forganizations%253Bnext%3Da%3Fjunk%3D1`
  - `/en/organizations/%3Bnext=a?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Forganizations%2F%253Bnext%3Da%3Fjunk%3D1`
- operator-family controls reject the same shape as ordinary misses
  - `/launch%3Bfoo=1` -> `404`
  - `/en/launch%3Bfoo=1` -> `404`
  - `/admin%3Bfoo=1` -> `404`
  - `/en/admin/%3Bfoo=1` -> `404`

Why this sharpens the architecture inference further:

- the semicolon/path-parameter preservation issue is not confined to `account` and `report`, it also extends across `oe_profile` and `organizations`
- that makes the path-parameter finding look namespace-level rather than route-local, matching the broader protected-workspace auth-first pattern already seen with encoded fragment-like symbols
- operator families still reject the same shape cleanly, which again points to namespace ownership as the main split rather than symbol-specific parsing alone
- this strengthens the current model that protected-workspace namespaces inherit a permissive callback-preservation policy for malformed path-state material before exact route validation happens

Why this matters competitively:

- a stronger competitor should reject encoded semicolon path-state consistently across the entire protected workspace, not only on a few hand-checked routes
- path-parameter-like syntax should never look recoverable after login unless the product has an explicit, documented matrix-parameter contract
- widening this finding across `oe_profile` and `organizations` makes the current auth-boundary behavior look like a workspace-wide governance weakness, not an isolated bug

A wider encoded-backslash probe extends the same namespace-level weakness for separator-shaped path state.

Additional tested paths:

- deeper protected families:
  - `/oe_profile%5Cextra`
  - `/en/oe_profile%5Cextra`
  - `/oe_profile/%5Cextra`
  - `/en/oe_profile/%5Cextra`
  - `/organizations%5Cextra?junk=1`
  - `/en/organizations/%5Cextra?junk=1`
- operator-family controls:
  - `/launch%5Cextra`
  - `/en/launch%5Cextra`
  - `/admin%5Cextra`
  - `/en/admin/%5Cextra`

Observed behavior:

- deeper protected-family probes still redirect to login and preserve the encoded backslash material inside `callbackUrl`
  - `/oe_profile%5Cextra` -> `/cs/login?callbackUrl=%2Foe_profile%255Cextra`
  - `/en/oe_profile%5Cextra` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%255Cextra`
  - `/oe_profile/%5Cextra` -> `/cs/login?callbackUrl=%2Foe_profile%2F%255Cextra`
  - `/en/oe_profile/%5Cextra` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%2F%255Cextra`
  - `/organizations%5Cextra?junk=1` -> `/cs/login?callbackUrl=%2Forganizations%255Cextra%3Fjunk%3D1`
  - `/en/organizations/%5Cextra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Forganizations%2F%255Cextra%3Fjunk%3D1`
- operator-family controls reject the same shape as ordinary misses
  - `/launch%5Cextra` -> `404`
  - `/en/launch%5Cextra` -> `404`
  - `/admin%5Cextra` -> `404`
  - `/en/admin/%5Cextra` -> `404`

Why this sharpens the architecture inference further:

- the encoded backslash preservation issue is not limited to `account` and `report`, it also extends across `oe_profile` and `organizations`
- this mirrors the widening already seen for encoded fragment-like and semicolon-like path state, which increases confidence that the defect is namespace-level rather than route-local
- operator families still reject the same shape cleanly, reinforcing that namespace ownership is the decisive split before exact route validation
- this strengthens the current model that protected-workspace namespaces inherit permissive callback preservation for multiple classes of malformed separator-shaped path material

Why this matters competitively:

- a stronger competitor should reject encoded backslash-like path state consistently across the entire protected workspace, not only on a few sampled routes
- separator-shaped junk should never look like a recoverable post-login destination unless the route schema explicitly models it, which would be unusual and should be documented
- widening this finding across `oe_profile` and `organizations` makes the auth-boundary weakness look even more systemic across the protected workspace

A wider encoded-plus probe extends the same namespace-level weakness for opaque symbol-shaped path state.

Additional tested paths:

- deeper protected families:
  - `/oe_profile%2Bextra`
  - `/en/oe_profile%2Bextra`
  - `/oe_profile/%2Bextra`
  - `/en/oe_profile/%2Bextra`
  - `/organizations%2Bextra?junk=1`
  - `/en/organizations/%2Bextra?junk=1`
- operator-family controls:
  - `/launch%2Bextra`
  - `/en/launch%2Bextra`
  - `/admin%2Bextra`
  - `/en/admin/%2Bextra`

Observed behavior:

- deeper protected-family probes still redirect to login and preserve the encoded plus material inside `callbackUrl`
  - `/oe_profile%2Bextra` -> `/cs/login?callbackUrl=%2Foe_profile%252Bextra`
  - `/en/oe_profile%2Bextra` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%252Bextra`
  - `/oe_profile/%2Bextra` -> `/cs/login?callbackUrl=%2Foe_profile%2F%252Bextra`
  - `/en/oe_profile/%2Bextra` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%2F%252Bextra`
  - `/organizations%2Bextra?junk=1` -> `/cs/login?callbackUrl=%2Forganizations%252Bextra%3Fjunk%3D1`
  - `/en/organizations/%2Bextra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Forganizations%2F%252Bextra%3Fjunk%3D1`
- operator-family controls reject the same shape as ordinary misses
  - `/launch%2Bextra` -> `404`
  - `/en/launch%2Bextra` -> `404`
  - `/admin%2Bextra` -> `404`
  - `/en/admin/%2Bextra` -> `404`

Why this sharpens the architecture inference further:

- the encoded plus preservation issue is not limited to `account` and `report`, it also extends across `oe_profile` and `organizations`
- this mirrors the widening already seen for encoded fragment-like, semicolon-like, and backslash-like path state, which increases confidence that the defect is namespace-level rather than route-local
- operator families still reject the same shape cleanly, reinforcing that namespace ownership is the decisive split before exact route validation
- this strengthens the current model that protected-workspace namespaces inherit permissive callback preservation for multiple classes of opaque symbol-shaped path material

Why this matters competitively:

- a stronger competitor should reject encoded plus-like path state consistently across the entire protected workspace, not only on a few sampled routes
- opaque symbol-shaped junk should never look like a recoverable post-login destination unless the route schema explicitly models it, which would be unusual and should be documented
- widening this finding across `oe_profile` and `organizations` makes the auth-boundary weakness look even more systemic across the protected workspace

A wider encoded-whitespace probe shows the same namespace-level weakness for ordinary space-shaped path state.

Additional tested paths:

- deeper protected families:
  - `/oe_profile%20extra`
  - `/en/oe_profile%20extra`
  - `/oe_profile/%20extra`
  - `/en/oe_profile/%20extra`
  - `/organizations%20extra?junk=1`
  - `/en/organizations/%20extra?junk=1`
- operator-family controls:
  - `/launch%20extra`
  - `/en/launch%20extra`
  - `/admin%20extra`
  - `/en/admin/%20extra`

Observed behavior:

- deeper protected-family probes still redirect to login and preserve the encoded whitespace material inside `callbackUrl`
  - `/oe_profile%20extra` -> `/cs/login?callbackUrl=%2Foe_profile%2520extra`
  - `/en/oe_profile%20extra` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%2520extra`
  - `/oe_profile/%20extra` -> `/cs/login?callbackUrl=%2Foe_profile%2F%2520extra`
  - `/en/oe_profile/%20extra` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%2F%2520extra`
  - `/organizations%20extra?junk=1` -> `/cs/login?callbackUrl=%2Forganizations%2520extra%3Fjunk%3D1`
  - `/en/organizations/%20extra?junk=1` -> `/cs/login?callbackUrl=%2Fen%2Forganizations%2F%2520extra%3Fjunk%3D1`
- operator-family controls reject the same shape as ordinary misses
  - `/launch%20extra` -> `404`
  - `/en/launch%20extra` -> `404`
  - `/admin%20extra` -> `404`
  - `/en/admin/%20extra` -> `404`

Why this sharpens the architecture inference further:

- the encoded whitespace preservation issue is not limited to `account` and `report`, it also extends across `oe_profile` and `organizations`
- this mirrors the widening already seen for fragment-like, semicolon-like, backslash-like, and plus-like path state, which increases confidence that the defect is namespace-level rather than route-local
- operator families still reject the same shape cleanly, reinforcing that namespace ownership is the decisive split before exact route validation
- this strengthens the current model that protected-workspace namespaces inherit permissive callback preservation for multiple classes of malformed path material, including ordinary whitespace-shaped state

Why this matters competitively:

- a stronger competitor should reject encoded whitespace-shaped path state consistently across the entire protected workspace, not only on a few sampled routes
- whitespace-shaped junk should never look like a recoverable post-login destination unless the route schema explicitly models it, which would be unusual and should be documented
- widening this finding across `oe_profile` and `organizations` makes the auth-boundary weakness look even more systemic across the protected workspace

A direct clean-versus-near-miss comparison sharpens the core governance defect more clearly than the malformed-symbol probes alone.

Additional tested paths:

- protected-family roots versus deeper near-misses:
  - `/account` and `/account/extra`
  - `/en/account` and `/en/account/extra`
  - `/report` and `/report/extra`
  - `/en/report` and `/en/report/extra`
  - `/oe_profile` and `/oe_profile/extra`
  - `/en/oe_profile` and `/en/oe_profile/extra`
  - `/organizations` and `/organizations/extra`
  - `/en/organizations` and `/en/organizations/extra`
- operator-family controls:
  - `/admin` and `/admin/extra`
  - `/en/admin` and `/en/admin/extra`
  - `/launch` and `/launch/extra`
  - `/en/launch` and `/en/launch/extra`

Observed behavior:

- real protected-family roots and obvious deeper misses are indistinguishable before auth
  - `/account` -> `/cs/login?callbackUrl=%2Faccount`
  - `/account/extra` -> `/cs/login?callbackUrl=%2Faccount%2Fextra`
  - `/en/account` -> `/cs/login?callbackUrl=%2Fen%2Faccount`
  - `/en/account/extra` -> `/cs/login?callbackUrl=%2Fen%2Faccount%2Fextra`
  - `/report` -> `/cs/login?callbackUrl=%2Freport`
  - `/report/extra` -> `/cs/login?callbackUrl=%2Freport%2Fextra`
  - `/en/report` -> `/cs/login?callbackUrl=%2Fen%2Freport`
  - `/en/report/extra` -> `/cs/login?callbackUrl=%2Fen%2Freport%2Fextra`
  - `/oe_profile` -> `/cs/login?callbackUrl=%2Foe_profile`
  - `/oe_profile/extra` -> `/cs/login?callbackUrl=%2Foe_profile%2Fextra`
  - `/en/oe_profile` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile`
  - `/en/oe_profile/extra` -> `/cs/login?callbackUrl=%2Fen%2Foe_profile%2Fextra`
  - `/organizations` -> `/cs/login?callbackUrl=%2Forganizations`
  - `/organizations/extra` -> `/cs/login?callbackUrl=%2Forganizations%2Fextra`
  - `/en/organizations` -> `/cs/login?callbackUrl=%2Fen%2Forganizations`
  - `/en/organizations/extra` -> `/cs/login?callbackUrl=%2Fen%2Forganizations%2Fextra`
- operator families behave differently in a route-aware way
  - `/admin` -> `200`
  - `/admin/extra` -> `404`
  - `/en/admin` -> `200`
  - `/en/admin/extra` -> `404`
  - `/launch` -> `200`
  - `/launch/extra` -> `404`
  - `/en/launch` -> `200`
  - `/en/launch/extra` -> `404`

Why this sharpens the architecture inference further:

- this is stronger than the malformed-path probes because it removes weird symbol handling from the equation and compares ordinary route roots against ordinary deeper misses in the same namespaces
- the result is stark: for protected families, exact route existence is not visibly consulted before login preservation, because a plausible real root and a clearly unsupported child path produce the same auth-entry signature
- operator families show the opposite pattern, where exact route existence still matters before the response is chosen
- this strengthens the current best model that AML PROOF has a namespace-level auth-first branch for protected workspace families, while operator families still keep route existence and auth behavior more cleanly separated

Why this matters competitively:

- a stronger competitor should never make `/account` and `/account/extra`, or `/oe_profile` and `/oe_profile/extra`, look equally valid before auth when only one route is plausibly real
- protected-not-found behavior should exist inside the authenticated workspace namespace, not just on public or operator routes
- in a compliance product, hiding dead child paths behind the same login shell as real workflow roots weakens route trust, debugging clarity, evaluator confidence, and operator intuition all at once

A wider clean-versus-near-miss pass shows the auth-first bucket is broad, but not universal across all workspace-like nouns.

Additional tested paths:

- candidate protected/workspace-like families:
  - `/clients` and `/clients/extra`
  - `/en/clients` and `/en/clients/extra`
  - `/cases` and `/cases/extra`
  - `/en/cases` and `/en/cases/extra`
  - `/documents` and `/documents/extra`
  - `/en/documents` and `/en/documents/extra`
- contrasting live-route family:
  - `/screening` and `/screening/extra`
  - `/en/screening` and `/en/screening/extra`
- operator controls:
  - `/admin` and `/admin/extra`
  - `/en/admin` and `/en/admin/extra`

Observed behavior:

- `clients`, `cases`, and `documents` behave like the already-confirmed protected auth-first families
  - `/clients` -> `/cs/login?callbackUrl=%2Fclients`
  - `/clients/extra` -> `/cs/login?callbackUrl=%2Fclients%2Fextra`
  - `/en/clients` -> `/cs/login?callbackUrl=%2Fen%2Fclients`
  - `/en/clients/extra` -> `/cs/login?callbackUrl=%2Fen%2Fclients%2Fextra`
  - `/cases` -> `/cs/login?callbackUrl=%2Fcases`
  - `/cases/extra` -> `/cs/login?callbackUrl=%2Fcases%2Fextra`
  - `/en/cases` -> `/cs/login?callbackUrl=%2Fen%2Fcases`
  - `/en/cases/extra` -> `/cs/login?callbackUrl=%2Fen%2Fcases%2Fextra`
  - `/documents` -> `/cs/login?callbackUrl=%2Fdocuments`
  - `/documents/extra` -> `/cs/login?callbackUrl=%2Fdocuments%2Fextra`
  - `/en/documents` -> `/cs/login?callbackUrl=%2Fen%2Fdocuments`
  - `/en/documents/extra` -> `/cs/login?callbackUrl=%2Fen%2Fdocuments%2Fextra`
- `screening` does not join that bucket, it behaves like a live route family with normal child misses
  - `/screening` -> `200`
  - `/screening/extra` -> `404`
  - `/en/screening` -> `200`
  - `/en/screening/extra` -> `404`
- operator controls continue to behave route-aware too
  - `/admin` -> `200`
  - `/admin/extra` -> `404`
  - `/en/admin` -> `200`
  - `/en/admin/extra` -> `404`

Why this sharpens the architecture inference further:

- the auth-first bucket is broader than the first four protected families, because `clients`, `cases`, and `documents` show the same root-versus-near-miss collapse into login preservation
- but it is not simply every app-like noun, because `screening` behaves like a real public or operator-style route family with ordinary `200` versus `404` separation
- that makes the current model more specific: AML PROOF appears to have multiple route governance buckets, including a broad protected-workspace auth-first bucket and at least one separate live-route family that still respects exact route existence before response selection
- this reduces the chance that the earlier findings were just artifacts of picking especially suspicious nouns, while also showing the system is not uniformly catch-all everywhere

Why this matters competitively:

- a stronger competitor should make the bucket boundaries explicit, governed, and testable, instead of letting some workspace nouns act like auth-first namespaces while others behave like ordinary live routes without a clear contract
- if `screening` is intentionally public or semi-public while `clients`, `cases`, and `documents` are protected, that distinction should still preserve exact route-not-found behavior inside each bucket
- in a compliance product, hidden inconsistency about which app nouns are auth-owned namespaces versus real routed surfaces makes the product feel stitched together rather than deliberately governed

A further bucket-boundary pass shows the auth-first namespace is broader than the first business-noun sample suggested.

Additional tested paths:

- candidate workflow-like families:
  - `/monitoring` and `/monitoring/extra`
  - `/en/monitoring` and `/en/monitoring/extra`
  - `/risk` and `/risk/extra`
  - `/en/risk` and `/en/risk/extra`
  - `/checks` and `/checks/extra`
  - `/en/checks` and `/en/checks/extra`
  - `/verification` and `/verification/extra`
  - `/en/verification` and `/en/verification/extra`
- contrasting live-route family:
  - `/screening` and `/screening/extra`
  - `/en/screening` and `/en/screening/extra`

Observed behavior:

- `monitoring`, `risk`, `checks`, and `verification` all behave like the protected auth-first bucket
  - `/monitoring` -> `/cs/login?callbackUrl=%2Fmonitoring`
  - `/monitoring/extra` -> `/cs/login?callbackUrl=%2Fmonitoring%2Fextra`
  - `/en/monitoring` -> `/cs/login?callbackUrl=%2Fen%2Fmonitoring`
  - `/en/monitoring/extra` -> `/cs/login?callbackUrl=%2Fen%2Fmonitoring%2Fextra`
  - `/risk` -> `/cs/login?callbackUrl=%2Frisk`
  - `/risk/extra` -> `/cs/login?callbackUrl=%2Frisk%2Fextra`
  - `/en/risk` -> `/cs/login?callbackUrl=%2Fen%2Frisk`
  - `/en/risk/extra` -> `/cs/login?callbackUrl=%2Fen%2Frisk%2Fextra`
  - `/checks` -> `/cs/login?callbackUrl=%2Fchecks`
  - `/checks/extra` -> `/cs/login?callbackUrl=%2Fchecks%2Fextra`
  - `/en/checks` -> `/cs/login?callbackUrl=%2Fen%2Fchecks`
  - `/en/checks/extra` -> `/cs/login?callbackUrl=%2Fen%2Fchecks%2Fextra`
  - `/verification` -> `/cs/login?callbackUrl=%2Fverification`
  - `/verification/extra` -> `/cs/login?callbackUrl=%2Fverification%2Fextra`
  - `/en/verification` -> `/cs/login?callbackUrl=%2Fen%2Fverification`
  - `/en/verification/extra` -> `/cs/login?callbackUrl=%2Fen%2Fverification%2Fextra`
- `screening` still behaves like a live route family with normal child misses
  - `/screening` -> `200`
  - `/screening/extra` -> `404`
  - `/en/screening` -> `200`
  - `/en/screening/extra` -> `404`

Why this sharpens the architecture inference further:

- the auth-first bucket is now clearly broad across multiple workflow nouns, not just account-like or record-like surfaces
- `monitoring`, `risk`, `checks`, and `verification` matching the same root-versus-near-miss collapse strongly suggests namespace assignment is driven by an internal route registry or middleware bucket, not by ad hoc special cases on only a few paths
- `screening` still standing apart makes the split more informative: AML PROOF appears to separate at least one live-route/explanatory family from a much larger auth-first workspace family
- this makes the current model more concrete: route governance is likely organized around bucketed namespaces, with one large protected catchment and one smaller live-route family that still respects exact route existence before auth behavior

Why this matters competitively:

- a stronger competitor should expose and test route-bucket boundaries deliberately, because hidden bucket membership is exactly what makes debugging and trust evaluation hard here
- if `screening` is intentionally a live educational or public-facing workflow surface while `monitoring`, `risk`, `checks`, and `verification` are protected, the product should still make that distinction explicit in route policy and error semantics
- in a compliance product, letting a large set of workflow nouns collapse into the same auth-first behavior while a neighboring concept like `screening` behaves normally is a sign of governance by implementation accident rather than by explicit contract

A probe on more explanatory or process-shaped nouns suggests `screening` is a narrow exception, not a broader live-route cluster.

Additional tested paths:

- candidate explanatory/process families:
  - `/assessment` and `/assessment/extra`
  - `/en/assessment` and `/en/assessment/extra`
  - `/onboarding` and `/onboarding/extra`
  - `/en/onboarding` and `/en/onboarding/extra`
  - `/workflow` and `/workflow/extra`
  - `/en/workflow` and `/en/workflow/extra`
  - `/process` and `/process/extra`
  - `/en/process` and `/en/process/extra`
- contrasting live-route family:
  - `/screening` and `/screening/extra`
  - `/en/screening` and `/en/screening/extra`

Observed behavior:

- `assessment`, `onboarding`, `workflow`, and `process` all behave like the protected auth-first bucket
  - `/assessment` -> `/cs/login?callbackUrl=%2Fassessment`
  - `/assessment/extra` -> `/cs/login?callbackUrl=%2Fassessment%2Fextra`
  - `/en/assessment` -> `/cs/login?callbackUrl=%2Fen%2Fassessment`
  - `/en/assessment/extra` -> `/cs/login?callbackUrl=%2Fen%2Fassessment%2Fextra`
  - `/onboarding` -> `/cs/login?callbackUrl=%2Fonboarding`
  - `/onboarding/extra` -> `/cs/login?callbackUrl=%2Fonboarding%2Fextra`
  - `/en/onboarding` -> `/cs/login?callbackUrl=%2Fen%2Fonboarding`
  - `/en/onboarding/extra` -> `/cs/login?callbackUrl=%2Fen%2Fonboarding%2Fextra`
  - `/workflow` -> `/cs/login?callbackUrl=%2Fworkflow`
  - `/workflow/extra` -> `/cs/login?callbackUrl=%2Fworkflow%2Fextra`
  - `/en/workflow` -> `/cs/login?callbackUrl=%2Fen%2Fworkflow`
  - `/en/workflow/extra` -> `/cs/login?callbackUrl=%2Fen%2Fworkflow%2Fextra`
  - `/process` -> `/cs/login?callbackUrl=%2Fprocess`
  - `/process/extra` -> `/cs/login?callbackUrl=%2Fprocess%2Fextra`
  - `/en/process` -> `/cs/login?callbackUrl=%2Fen%2Fprocess`
  - `/en/process/extra` -> `/cs/login?callbackUrl=%2Fen%2Fprocess%2Fextra`
- `screening` still behaves like the lone confirmed live-route family in this neighborhood
  - `/screening` -> `200`
  - `/screening/extra` -> `404`
  - `/en/screening` -> `200`
  - `/en/screening/extra` -> `404`

Why this sharpens the architecture inference further:

- the auth-first bucket now spans not just records and workflow nouns, but also process- and onboarding-shaped nouns that could plausibly have belonged to a public explainer surface
- `screening` remaining separate while `assessment`, `onboarding`, `workflow`, and `process` all fall into login preservation makes `screening` look less like one member of a broad public cluster and more like a specifically isolated live-route family
- this strengthens the current model that AML PROOF has one large auth-first namespace catchment plus a small number of explicit live-route exceptions
- that is useful because it shifts the architecture hypothesis from “several mixed buckets” toward “one dominant protected bucket with a few carved-out live-route families”

Why this matters competitively:

- a stronger competitor should avoid implicit carve-outs that make neighboring product concepts behave radically differently without an obvious policy reason
- if `screening` is intentionally live while `assessment`, `onboarding`, `workflow`, and `process` are protected, the system should make that carve-out visible in route policy, docs, and test coverage
- in a compliance product, a large implicit auth-first catchment plus a tiny set of unexplained live-route exceptions is a trust and maintainability smell

A follow-up pass on homepage-core AML nouns suggests the exception is even narrower than it first looked.

Additional tested paths:

- candidate compliance-core families named directly in homepage copy:
  - `/sanctions` and `/sanctions/extra`
  - `/en/sanctions` and `/en/sanctions/extra`
  - `/pep` and `/pep/extra`
  - `/en/pep` and `/en/pep/extra`
  - `/kyc` and `/kyc/extra`
  - `/en/kyc` and `/en/kyc/extra`
  - `/client_verification` and `/client_verification/extra`
  - `/en/client_verification` and `/en/client_verification/extra`
- contrasting live-route family:
  - `/screening` and `/screening/extra`
  - `/en/screening` and `/en/screening/extra`

Observed behavior:

- `sanctions`, `pep`, `kyc`, and `client_verification` all behave like the protected auth-first bucket
  - `/sanctions` -> `/cs/login?callbackUrl=%2Fsanctions`
  - `/sanctions/extra` -> `/cs/login?callbackUrl=%2Fsanctions%2Fextra`
  - `/en/sanctions` -> `/cs/login?callbackUrl=%2Fen%2Fsanctions`
  - `/en/sanctions/extra` -> `/cs/login?callbackUrl=%2Fen%2Fsanctions%2Fextra`
  - `/pep` -> `/cs/login?callbackUrl=%2Fpep`
  - `/pep/extra` -> `/cs/login?callbackUrl=%2Fpep%2Fextra`
  - `/en/pep` -> `/cs/login?callbackUrl=%2Fen%2Fpep`
  - `/en/pep/extra` -> `/cs/login?callbackUrl=%2Fen%2Fpep%2Fextra`
  - `/kyc` -> `/cs/login?callbackUrl=%2Fkyc`
  - `/kyc/extra` -> `/cs/login?callbackUrl=%2Fkyc%2Fextra`
  - `/en/kyc` -> `/cs/login?callbackUrl=%2Fen%2Fkyc`
  - `/en/kyc/extra` -> `/cs/login?callbackUrl=%2Fen%2Fkyc%2Fextra`
  - `/client_verification` -> `/cs/login?callbackUrl=%2Fclient_verification`
  - `/client_verification/extra` -> `/cs/login?callbackUrl=%2Fclient_verification%2Fextra`
  - `/en/client_verification` -> `/cs/login?callbackUrl=%2Fen%2Fclient_verification`
  - `/en/client_verification/extra` -> `/cs/login?callbackUrl=%2Fen%2Fclient_verification%2Fextra`
- `screening` still behaves like the only confirmed live-route family in this conceptual neighborhood
  - `/screening` -> `200`
  - `/screening/extra` -> `404`
  - `/en/screening` -> `200`
  - `/en/screening/extra` -> `404`

Why this sharpens the architecture inference further:

- the auth-first bucket now clearly swallows even the most product-defining AML nouns from the homepage promise set, not just generic workspace or process labels
- because `sanctions`, `pep`, `kyc`, and `client_verification` all collapse into login preservation while `screening` still behaves like a live routed page, `screening` now looks less like a product-concept family and more like a single explicit route carve-out
- this reduces the chance that the split is driven by semantic category, and increases the chance that it is driven by one manually isolated public route or one specially owned explanatory page
- for architecture inference, the public model is now closer to “one dominant auth-first namespace with tiny hand-carved exceptions” than to “multiple broad, intentionally named buckets”

Why this matters competitively:

- a stronger competitor should not let homepage product language map ambiguously to half-public, half-auth-owned route behavior with no visible contract
- if one public explainer like `screening` is intentionally exposed while adjacent concepts like `kyc`, `pep`, `sanctions`, and `client_verification` are protected, the product should make that asymmetry deliberate, documented, and test-covered
- in a compliance product, a single unexplained public carve-out inside otherwise auth-owned core AML vocabulary makes the information architecture feel accidental rather than governed

A sibling-name pass suggests `screening` is not even part of a tiny public subcluster, it is a lone exposed route.

Additional tested paths:

- live-route control:
  - `/screening` and `/screening/extra`
  - `/en/screening` and `/en/screening/extra`
- likely sibling concepts:
  - `/sanctions_screening` and `/sanctions_screening/extra`
  - `/en/sanctions_screening` and `/en/sanctions_screening/extra`
  - `/pep_screening` and `/pep_screening/extra`
  - `/en/pep_screening` and `/en/pep_screening/extra`
  - `/kyc_screening` and `/kyc_screening/extra`
  - `/en/kyc_screening` and `/en/kyc_screening/extra`
  - `/adverse_media` and `/adverse_media/extra`
  - `/en/adverse_media` and `/en/adverse_media/extra`

Observed behavior:

- `screening` still behaves like a live routed public family
  - `/screening` -> `200`
  - `/screening/extra` -> `404`
  - `/en/screening` -> `200`
  - `/en/screening/extra` -> `404`
- nearby sibling names all behave like protected auth-first namespaces
  - `/sanctions_screening` -> `/cs/login?callbackUrl=%2Fsanctions_screening`
  - `/sanctions_screening/extra` -> `/cs/login?callbackUrl=%2Fsanctions_screening%2Fextra`
  - `/en/sanctions_screening` -> `/cs/login?callbackUrl=%2Fen%2Fsanctions_screening`
  - `/en/sanctions_screening/extra` -> `/cs/login?callbackUrl=%2Fen%2Fsanctions_screening%2Fextra`
  - `/pep_screening` -> `/cs/login?callbackUrl=%2Fpep_screening`
  - `/pep_screening/extra` -> `/cs/login?callbackUrl=%2Fpep_screening%2Fextra`
  - `/en/pep_screening` -> `/cs/login?callbackUrl=%2Fen%2Fpep_screening`
  - `/en/pep_screening/extra` -> `/cs/login?callbackUrl=%2Fen%2Fpep_screening%2Fextra`
  - `/kyc_screening` -> `/cs/login?callbackUrl=%2Fkyc_screening`
  - `/kyc_screening/extra` -> `/cs/login?callbackUrl=%2Fkyc_screening%2Fextra`
  - `/en/kyc_screening` -> `/cs/login?callbackUrl=%2Fen%2Fkyc_screening`
  - `/en/kyc_screening/extra` -> `/cs/login?callbackUrl=%2Fen%2Fkyc_screening%2Fextra`
  - `/adverse_media` -> `/cs/login?callbackUrl=%2Fadverse_media`
  - `/adverse_media/extra` -> `/cs/login?callbackUrl=%2Fadverse_media%2Fextra`
  - `/en/adverse_media` -> `/cs/login?callbackUrl=%2Fen%2Fadverse_media`
  - `/en/adverse_media/extra` -> `/cs/login?callbackUrl=%2Fen%2Fadverse_media%2Fextra`

Why this sharpens the architecture inference further:

- the split is now harder to explain as a concept-family distinction, because obvious sibling names around `screening` do not share its public behavior
- this pushes the public model from “tiny public subcluster” to “single manually isolated route” inside a much larger auth-first namespace map
- that makes the route-governance smell sharper: `screening` looks like a hand-carved exception rather than the visible tip of a coherent public information architecture
- in practical architecture terms, AML PROOF now looks more like it has one dominant protected namespace matcher plus a few individually exposed public routes, not a clearly governed route taxonomy

Why this matters competitively:

- a stronger competitor should make public explainer ownership rule-based, not dependent on one-off route exceptions
- if adverse-media or sanctions-screening explainers are meant to be public, they should be exposed through the same documented public taxonomy as `screening`, not disappear into login-preserved workspace handling
- in a compliance product, a lone public concept page surrounded by auth-owned sibling concepts makes the product map feel accidental and raises avoidable trust questions

A locale-entry pass makes the `screening` carve-out look even more deliberately isolated.

Additional tested paths:

- live carve-out family:
  - `/screening`
  - `/en/screening`
  - `/cs/screening`
- adjacent auth-first AML nouns:
  - `/sanctions`, `/en/sanctions`, `/cs/sanctions`
  - `/pep`, `/en/pep`, `/cs/pep`
  - `/kyc`, `/en/kyc`, `/cs/kyc`

Observed behavior:

- `screening` follows the normal public locale-entry pattern seen on other live public pages
  - `/screening` -> `200` HTML
  - `/en/screening` -> `200` HTML
  - `/cs/screening` -> `307` redirect to `/screening`
- adjacent AML nouns remain auth-first across all three entry forms
  - `/sanctions` -> `/cs/login?callbackUrl=%2Fsanctions`
  - `/en/sanctions` -> `/cs/login?callbackUrl=%2Fen%2Fsanctions`
  - `/cs/sanctions` -> `/cs/login?callbackUrl=%2Fcs%2Fsanctions`
  - `/pep` -> `/cs/login?callbackUrl=%2Fpep`
  - `/en/pep` -> `/cs/login?callbackUrl=%2Fen%2Fpep`
  - `/cs/pep` -> `/cs/login?callbackUrl=%2Fcs%2Fpep`
  - `/kyc` -> `/cs/login?callbackUrl=%2Fkyc`
  - `/en/kyc` -> `/cs/login?callbackUrl=%2Fen%2Fkyc`
  - `/cs/kyc` -> `/cs/login?callbackUrl=%2Fcs%2Fkyc`

Why this sharpens the architecture inference further:

- `screening` is not only a live routed page, it also participates in the normal public locale contract, which makes it look like a properly owned public family rather than a lucky root-only exception
- by contrast, `sanctions`, `pep`, and `kyc` stay inside the auth-first namespace even for explicit Czech-prefixed entries, so the split is not just about English marketing vocabulary
- this increases confidence that AML PROOF is maintaining at least one intentionally isolated public route family beside a much larger auth-first namespace map
- it also makes the governance smell sharper, because adjacent product concepts are not merely routed differently, they belong to different locale-policy regimes

Why this matters competitively:

- a stronger competitor should apply one explicit locale contract per concept group, so closely related AML explainers cannot drift into totally different public-vs-auth and locale-entry behavior without a documented reason
- public concept pages should normalize locale entry the same way across the whole family, instead of leaving one concept publicly explorable while its siblings become login-owned from every entry point
- in a compliance product, conceptual adjacency should help users predict navigation and trust behavior, not surprise them with hidden namespace boundaries

A typo-handling pass makes the `screening` split even harder to dismiss as incidental.

Additional tested paths:

- live public family typos:
  - `/screeningx`
  - `/en/screeningx`
  - `/cs/screeningx`
- adjacent AML noun typos:
  - `/sanctionsx`, `/en/sanctionsx`, `/cs/sanctionsx`
  - `/pepx`, `/en/pepx`, `/cs/pepx`
  - `/kycx`, `/en/kycx`, `/cs/kycx`

Observed behavior:

- `screening` keeps ordinary public miss handling even under typo variants
  - `/screeningx` -> `404` HTML
  - `/en/screeningx` -> `404` HTML
  - `/cs/screeningx` -> `307` redirect to `/screeningx` (which then misses normally)
- adjacent AML nouns still collapse typo roots into auth-first callback preservation
  - `/sanctionsx` -> `/cs/login?callbackUrl=%2Fsanctionsx`
  - `/en/sanctionsx` -> `/cs/login?callbackUrl=%2Fen%2Fsanctionsx`
  - `/cs/sanctionsx` -> `/cs/login?callbackUrl=%2Fcs%2Fsanctionsx`
  - `/pepx` -> `/cs/login?callbackUrl=%2Fpepx`
  - `/en/pepx` -> `/cs/login?callbackUrl=%2Fen%2Fpepx`
  - `/cs/pepx` -> `/cs/login?callbackUrl=%2Fcs%2Fpepx`
  - `/kycx` -> `/cs/login?callbackUrl=%2Fkycx`
  - `/en/kycx` -> `/cs/login?callbackUrl=%2Fen%2Fkycx`
  - `/cs/kycx` -> `/cs/login?callbackUrl=%2Fcs%2Fkycx`

Why this sharpens the architecture inference further:

- `screening` is now confirmed to differ on three axes at once: it is live public, it follows the ordinary public locale-entry contract, and it preserves ordinary public typo-to-not-found semantics
- adjacent AML nouns fail all three checks, staying auth-first for valid roots, locale-prefixed entries, and obvious typos alike
- that makes the split look much less like route discovery noise and much more like a deliberate ownership boundary implemented for one public family but not its conceptual siblings
- in practice, the evidence now points to a manually isolated public route family with proper miss semantics sitting beside a dominant auth-first namespace matcher that suppresses exact route validity

Why this matters competitively:

- a stronger competitor should ensure that public concept families and protected workspace families each keep their own consistent miss semantics, instead of letting sibling concepts disagree on whether typos become 404s or login callbacks
- concept-group governance must cover typo behavior explicitly, because typo handling is one of the clearest public signals of whether a route family is actually owned or merely swallowed by auth middleware
- in a compliance product, deterministic not-found behavior is part of trust, not just a technical nicety

A first-response payload pass shows that the `screening` split is not only about routing, it is visible in the entire response shape.

Additional tested paths:

- live public family:
  - `/screening`
  - `/en/screening`
- adjacent auth-first AML nouns:
  - `/sanctions`
  - `/en/sanctions`
  - `/pep`
  - `/en/pep`
  - `/kyc`
  - `/en/kyc`

Observed behavior:

- `screening` serves full App Router HTML responses with real page titles and large streamed payloads
  - `/screening` -> `200`, `text/html`, title `Metodologie ověření klienta | AML PROOF | AML PROOF`, `self.__next_f.push(...)` present, body length about `635342`
  - `/en/screening` -> `200`, `text/html`, title `Screening Methodology | AML PROOF | AML PROOF`, `self.__next_f.push(...)` present, body length about `618756`
- adjacent AML nouns return only minimal redirect responses with no HTML/app payload at all
  - `/sanctions` -> `307`, `text/plain`, location `/cs/login?callbackUrl=%2Fsanctions`, no title, no `self.__next_f.push(...)`, body length `15`
  - `/en/sanctions` -> `307`, `text/plain`, location `/cs/login?callbackUrl=%2Fen%2Fsanctions`, no title, no `self.__next_f.push(...)`, body length `15`
  - `/pep` -> `307`, `text/plain`, location `/cs/login?callbackUrl=%2Fpep`, no title, no `self.__next_f.push(...)`, body length `15`
  - `/en/pep` -> `307`, `text/plain`, location `/cs/login?callbackUrl=%2Fen%2Fpep`, no title, no `self.__next_f.push(...)`, body length `15`
  - `/kyc` -> `307`, `text/plain`, location `/cs/login?callbackUrl=%2Fkyc`, no title, no `self.__next_f.push(...)`, body length `15`
  - `/en/kyc` -> `307`, `text/plain`, location `/cs/login?callbackUrl=%2Fen%2Fkyc`, no title, no `self.__next_f.push(...)`, body length `15`

Why this sharpens the architecture inference further:

- `screening` is not merely whitelisted at the router level, it is clearly backed by a full public page implementation with localized titles and the same HTML/App Router response shape used by normal live pages
- the sibling AML nouns are not just missing public content, they are intercepted before any comparable public page shell is assembled
- this makes the split look even more like a hard ownership boundary between a real public content family and a broad auth-first matcher, rather than a shallow redirect quirk
- public evidence now shows the difference across four layers at once: live route existence, locale handling, typo handling, and first-response payload shape

Why this matters competitively:

- a stronger competitor should treat public explainers as first-class product assets with full owned page implementations, not as one-off survivors beside auth-owned concept names
- concept-group governance should cover response shape as well as route status, because users and evaluators read a full titled HTML page very differently from a tiny plain-text redirect into login
- in a compliance product, visible response-shape consistency is part of trust architecture, not just frontend polish

A metadata-layer pass confirms that the `screening` carve-out reaches fully owned SEO/public-documentation surfaces, while sibling AML nouns do not.

Additional tested paths:

- live public family:
  - `/screening`
  - `/en/screening`
- adjacent auth-first AML nouns:
  - `/sanctions`
  - `/en/sanctions`
  - `/pep`
  - `/en/pep`
  - `/kyc`
  - `/en/kyc`

Observed behavior:

- `screening` exposes fully owned localized metadata
  - `/screening` -> `200`, `text/html`, title `Metodologie ověření klienta | AML PROOF | AML PROOF`, canonical `https://amlproof.ai/cs/screening`, Czech description beginning `Kompletní metodologie AML screeningu...`
  - `/en/screening` -> `200`, `text/html`, title `Screening Methodology | AML PROOF | AML PROOF`, canonical `https://amlproof.ai/en/screening`, English description beginning `Complete AML screening methodology...`
- adjacent AML nouns never expose comparable public metadata because they are intercepted before any public page head is assembled
  - `/sanctions` and `/en/sanctions` -> `307`, `text/plain`, no title, no canonical, no description
  - `/pep` and `/en/pep` -> `307`, `text/plain`, no title, no canonical, no description
  - `/kyc` and `/en/kyc` -> `307`, `text/plain`, no title, no canonical, no description

Why this sharpens the architecture inference further:

- `screening` is not just a routable public page, it is fully integrated into AML PROOF's public metadata and canonical system as a localized documentation-grade asset
- sibling AML nouns are cut off before reaching that layer, which means the split persists all the way up through SEO/public-discovery surfaces, not just through router ownership
- this makes the boundary look like a true public-content implementation versus pre-auth namespace interception, not merely different redirect choices on otherwise equivalent pages
- public evidence now shows the split across five layers: route existence, locale handling, typo handling, first-response payload shape, and metadata/canonical ownership

Why this matters competitively:

- a stronger competitor should govern public concept pages as complete public assets, with owned titles, canonicals, descriptions, and locale behavior across the whole concept family
- adjacent AML concepts should not differ so radically in discoverability, because users, evaluators, and crawlers will read that as product-map inconsistency rather than intentional information design
- in a compliance product, metadata ownership is part of trust ownership: if a concept is important enough to explain publicly, it should look deliberately published, not absent behind auth middleware

A share-preview metadata pass pushes the same conclusion one layer further.

Additional tested paths:

- live public family:
  - `/screening`
  - `/en/screening`
- adjacent auth-first AML nouns:
  - `/sanctions`
  - `/en/sanctions`
  - `/pep`
  - `/en/pep`
  - `/kyc`
  - `/en/kyc`

Observed behavior:

- `screening` exposes full localized social/share metadata
  - `/screening` -> `200`, `text/html`, `og:title` `Metodologie ověření klienta | AML PROOF`, Czech `og:description`, `og:url` `https://amlproof.ai/cs/screening`, plus matching `twitter:title` and `twitter:description`
  - `/en/screening` -> `200`, `text/html`, `og:title` `Screening Methodology | AML PROOF`, English `og:description`, `og:url` `https://amlproof.ai/en/screening`, plus matching `twitter:title` and `twitter:description`
- adjacent AML nouns expose no comparable share-preview surface at all
  - `/sanctions`, `/en/sanctions`, `/pep`, `/en/pep`, `/kyc`, and `/en/kyc` all return `307`, `text/plain`, with no `og:title`, `og:description`, `og:url`, `twitter:title`, or `twitter:description`

Why this sharpens the architecture inference further:

- `screening` is now confirmed as a fully published public content asset all the way through social/share metadata, not just a routable page with a title tag
- sibling AML nouns are absent even from that public preview layer, which means the pre-auth interception cuts them off before SEO, shareability, and public documentation ownership can begin
- this strengthens the model that AML PROOF has a small set of intentionally published concept pages living beside a dominant auth-first namespace, rather than a coherent public taxonomy for adjacent AML concepts
- public evidence now shows the split across six layers: route existence, locale handling, typo handling, first-response payload shape, canonical/description metadata, and social/share metadata

Why this matters competitively:

- a stronger competitor should make public concept ownership complete and family-wide, so any concept important enough for public explanation is also linkable, previewable, and discoverable with deliberate metadata
- adjacent AML concepts should not differ between “fully previewable public asset” and “opaque login redirect” unless the product has a very clear reason that is visible to users and crawlers alike
- in a compliance product, share-preview quality is another trust surface, because it signals whether a page is intentionally published documentation or an accidental leftover

A structured-data pass extends the same split into machine-readable public surfaces.

Additional tested paths:

- live public family:
  - `/screening`
  - `/en/screening`
- adjacent auth-first AML nouns:
  - `/sanctions`
  - `/en/sanctions`
  - `/pep`
  - `/en/pep`
  - `/kyc`
  - `/en/kyc`

Observed behavior:

- `screening` exposes real JSON-LD schema blocks in both locales
  - `/screening` -> `200`, `text/html`, `3` `application/ld+json` blocks with observed `@type` values `Organization`, `SoftwareApplication`, and `BreadcrumbList`
  - `/en/screening` -> `200`, `text/html`, `3` `application/ld+json` blocks with observed `@type` values `Organization`, `SoftwareApplication`, and `BreadcrumbList`
- adjacent AML nouns expose no structured public schema at all
  - `/sanctions`, `/en/sanctions`, `/pep`, `/en/pep`, `/kyc`, and `/en/kyc` all return `307`, `text/plain`, with `0` JSON-LD blocks and no observed schema types

Why this sharpens the architecture inference further:

- `screening` is not just a public page with human-facing metadata, it is also integrated into AML PROOF's machine-readable public publishing layer
- sibling AML nouns are blocked before they can participate in schema, preview, or canonical surfaces, which makes the pre-auth interception boundary even more concrete
- this further weakens any interpretation where the difference is cosmetic or accidental, because structured-data ownership tends to be deliberate and template-driven
- public evidence now shows the split across seven layers: route existence, locale handling, typo handling, first-response payload shape, canonical/description metadata, social/share metadata, and structured-data/schema ownership

Why this matters competitively:

- a stronger competitor should treat public AML explainers as complete publication objects, with structured data as well as visible content and metadata
- adjacent AML concepts should not diverge between “schema-backed documentation asset” and “opaque login redirect” unless there is an explicit product and compliance reason for doing so
- in a regulated product, machine-readable publishing quality is another trust surface because procurement, search, and discovery systems all consume it

An alternate-locale pass shows the same split at the language-discovery layer too.

Additional tested paths:

- live public family:
  - `/screening`
  - `/en/screening`
- adjacent auth-first AML nouns:
  - `/sanctions`
  - `/en/sanctions`
  - `/pep`
  - `/en/pep`
  - `/kyc`
  - `/en/kyc`

Observed behavior:

- `screening` exposes deliberate alternate-locale linkage in both locales
  - `/screening` -> `200`, `text/html`, `3` alternate links: `x-default -> https://amlproof.ai/cs/screening`, `cs-CZ -> https://amlproof.ai/cs/screening`, `en-US -> https://amlproof.ai/en/screening`
  - `/en/screening` -> `200`, `text/html`, the same `3` alternate links with the same targets
- adjacent AML nouns expose no alternate-locale linkage at all
  - `/sanctions`, `/en/sanctions`, `/pep`, `/en/pep`, `/kyc`, and `/en/kyc` all return `307`, `text/plain`, with `0` alternate `hreflang` links

Why this sharpens the architecture inference further:

- `screening` is not only published with localized content, metadata, share previews, and schema, it is also explicitly wired into AML PROOF's locale-discovery graph
- sibling AML nouns are cut off before the head can advertise any alternate-locale ownership, which makes the public-versus-auth boundary even more complete
- the root canonical pattern is now clearer too: AML PROOF is treating Czech as the default locale for `screening`, with root requests rendered publicly but alternate discovery pointing to `/cs/screening` as the canonical Czech endpoint
- public evidence now shows the split across eight layers: route existence, locale handling, typo handling, first-response payload shape, canonical/description metadata, social/share metadata, structured-data/schema ownership, and alternate-locale linkage

Why this matters competitively:

- a stronger competitor should make locale discovery explicit across every public explainer family, so alternate language ownership is deliberate instead of being present for one isolated concept and absent for its siblings
- adjacent AML concepts should not diverge between “fully localized public documentation object” and “login-preserved opaque noun” unless the product explains that split clearly
- in a regulated product, alternate-locale wiring is part of trust because buyers, auditors, and crawlers use it to judge whether multilingual documentation is actually governed

A sitemap-inventory pass shows that the same split reaches the crawl-discovery layer too.

Additional tested public source:

- `https://amlproof.ai/sitemap.xml`

Observed behavior:

- the public sitemap explicitly includes the `screening` page family
  - `https://amlproof.ai/cs/screening`
  - `https://amlproof.ai/en/screening`
- the public sitemap does not include comparable public noun pages for adjacent AML concepts
  - no sitemap entries for `sanctions`
  - no sitemap entries for `kyc`
  - no sitemap entries for standalone public `pep` concept pages; the only `pep` hits are blog URLs, not explainer/product-concept pages
- this means the public crawl inventory agrees with the route and metadata evidence: `screening` is intentionally published, while adjacent AML nouns are not part of the same public page registry

Why this sharpens the architecture inference further:

- `screening` is not merely discoverable by direct request, it is actively enrolled in AML PROOF's public sitemap registry
- sibling AML nouns are absent not just from live routing, metadata, sharing, schema, and alternate-locale linkage, but also from the product's declared crawl inventory
- this makes the carve-out look even less like an accident of router order and more like a deliberate publication decision for one concept family only
- public evidence now shows the split across nine layers: route existence, locale handling, typo handling, first-response payload shape, canonical/description metadata, social/share metadata, structured-data/schema ownership, alternate-locale linkage, and sitemap discoverability

Why this matters competitively:

- a stronger competitor should keep public concept ownership consistent across crawl inventory as well as page implementation, so sitemap policy cannot silently reinforce a one-off concept carve-out
- adjacent AML concepts should not diverge between “sitemap-backed public asset” and “auth-only opaque noun” unless there is a clear documented reason for the difference
- in a regulated product, sitemap membership is another trust signal because it tells evaluators and crawlers which concepts the company intentionally stands behind as public documentation

A public-link-graph pass reveals a concrete locale-linking inconsistency around the one explainer family that is fully published.

Additional tested public pages:

- `https://amlproof.ai/en`
- `https://amlproof.ai/en/howitworks`
- `https://amlproof.ai/en/about_us`
- plus Czech/default-locale equivalents for comparison

Observed behavior:

- both Czech/default and English public pages link to the same root path `/screening`
  - root home -> one `/screening` link
  - `/en` -> one `/screening` link
  - `/howitworks` -> one `/screening` link
  - `/en/howitworks` -> one `/screening` link
  - `/about_us` -> one `/screening` link
  - `/en/about_us` -> one `/screening` link
- English pages do not link to their own localized explainer path, even though it exists and is publicly indexable
  - `/en` -> no `/en/screening` link
  - `/en/howitworks` -> no `/en/screening` link
  - `/en/about_us` -> no `/en/screening` link
- the anchor text on the English pages is explicitly English, `Screening Methodology`, but the href still points to `/screening`

Why this sharpens the product and architecture inference further:

- AML PROOF clearly has a real English explainer route at `/en/screening`, but its English internal link graph is still pointing visitors at the default-locale root path instead of the locale-specific URL
- that suggests the public locale system is only partially governed: alternates, canonicals, and sitemap entries know about the English page, but reusable navigation/content modules still emit a locale-agnostic href for this concept link
- this is a more concrete public UX bug than the earlier structural findings, because it can shift English visitors onto a Czech-default canonical path even while the product claims to support a clean multilingual documentation surface
- public evidence now shows the split not just across publication layers but also inside linking behavior: localization metadata is deliberate, while at least one internal-link emitter is still default-locale biased

Why this matters competitively:

- a stronger competitor should require locale-aware link generation for every public concept asset, so English copy cannot point to default-locale paths when localized pages already exist
- multilingual trust is weakened when canonical, sitemap, and `hreflang` signals say one thing but visible navigation still nudges users toward another locale path
- in a regulated product, even small locale-link inconsistencies make the public information architecture feel stitched together instead of tightly governed

A direct resolution pass confirms this is a real cross-locale landing bug, not just a mismatched href.

Additional tested public URLs:

- `https://amlproof.ai/screening`
- `https://amlproof.ai/en/screening`

Observed behavior:

- the root/default path serves Czech content directly
  - `https://amlproof.ai/screening` stays on `https://amlproof.ai/screening`
  - `html lang="cs"`
  - title `Metodologie ověření klienta | AML PROOF | AML PROOF`
  - canonical `https://amlproof.ai/cs/screening`
  - visible heading `Metodologie ověření klienta — screening`
- the English path serves the real English explainer
  - `https://amlproof.ai/en/screening` stays on `https://amlproof.ai/en/screening`
  - `html lang="en"`
  - title `Screening Methodology | AML PROOF | AML PROOF`
  - canonical `https://amlproof.ai/en/screening`
  - visible heading `Screening Methodology`
- combined with the previous link-graph check, this means English public pages labeled `Screening Methodology` are currently sending users to a Czech-language explainer page, not merely to a locale-neutral alias

Why this sharpens the product and architecture inference further:

- the locale-linking problem is operationally real for users: English UI copy points into a page that renders Czech content and a Czech canonical instead of the English page AML PROOF already maintains
- this means the public locale system is split between two governance layers, a well-configured metadata/discovery layer and a weaker internal-link generation layer that still defaults to the Czech/root route
- because the wrong href does not auto-correct to `/en/screening`, AML PROOF is relying on authors or components to choose the correct locale path rather than enforcing it through one registry-backed link contract
- this is stronger evidence of partial multilingual governance than the earlier metadata-only findings, because the inconsistency survives all the way to the user-visible landing page

Why this matters competitively:

- a stronger competitor should guarantee that localized public links resolve to localized content, not just localized metadata somewhere else in the system
- English visitors should never have to infer that a Czech-root URL might have an English sibling when the UI already knows it is offering `Screening Methodology`
- in a regulated product, cross-locale landing mistakes create avoidable trust friction exactly where evaluators are trying to understand methodology and compliance posture

An `Accept-Language` pass shows AML PROOF partially compensates for the bad English href, but in a non-deterministic way.

Additional tested public URL:

- `https://amlproof.ai/screening`

Observed behavior:

- the same `/screening` URL resolves differently depending on browser-language preference
  - with `Accept-Language: en-US,en;q=0.9` -> final URL `https://amlproof.ai/en/screening`, `html lang="en"`, title `Screening Methodology | AML PROOF | AML PROOF`, canonical `https://amlproof.ai/en/screening`
  - with `Accept-Language: cs-CZ,cs;q=0.9` -> final URL `https://amlproof.ai/screening`, `html lang="cs"`, title `Metodologie ověření klienta | AML PROOF | AML PROOF`, canonical `https://amlproof.ai/cs/screening`
  - with `Accept-Language: de-DE,de;q=0.9,en;q=0.8` -> final URL `https://amlproof.ai/en/screening`, `html lang="en"`, title `Screening Methodology | AML PROOF | AML PROOF`, canonical `https://amlproof.ai/en/screening`
- combined with the earlier findings, English public pages still emit the wrong href `/screening`, but some clients are then rescued by header-driven locale resolution while others are not

Why this sharpens the product and architecture inference further:

- AML PROOF is not enforcing one stable locale-safe URL contract for public concept links, it is mixing two mechanisms: page-level href generation and request-header-based locale recovery
- that means the same English UI element can land on English or Czech depending on requester context, crawler behavior, preview fetcher behavior, saved links, or clients that omit or alter `Accept-Language`
- this is weaker than the previous worst-case interpretation, but stronger as an architecture diagnosis: the multilingual system is split between explicit localized routes and fallback heuristics instead of one deterministic link policy
- the resulting behavior is especially fragile for bots, link unfurlers, monitors, or users sharing copied root URLs, because those contexts often do not preserve the exact browser-language assumptions the product is relying on

Why this matters competitively:

- a stronger competitor should not depend on `Accept-Language` recovery to fix locale mistakes already visible in public navigation
- localized public links should be deterministic across browsers, crawlers, previews, and shared URLs, so identical UI actions do not produce different language outcomes for different requesters
- in a regulated product, request-header-dependent public methodology pages make the documentation surface feel heuristic rather than governed

A low-context fetch pass shows the recovery fails in exactly the external contexts that matter for sharing and trust.

Additional tested public URL:

- `https://amlproof.ai/screening`

Additional tested request contexts:

- browser-like request without `Accept-Language`
- Slack-style link expander user agent
- Facebook-style link expander user agent
- generic bot-style request

Observed behavior:

- low-context and bot-style fetches all stay on the Czech/default route
  - no `Accept-Language` -> final URL `https://amlproof.ai/screening`, `html lang="cs"`, Czech title, canonical `https://amlproof.ai/cs/screening`
  - Slack-style preview fetch -> final URL `https://amlproof.ai/screening`, `html lang="cs"`, Czech title, canonical `https://amlproof.ai/cs/screening`
  - Facebook-style preview fetch -> final URL `https://amlproof.ai/screening`, `html lang="cs"`, Czech title, canonical `https://amlproof.ai/cs/screening`
  - generic bot-style request -> final URL `https://amlproof.ai/screening`, `html lang="cs"`, Czech title, canonical `https://amlproof.ai/cs/screening`
- combined with the previous `Accept-Language` results, the English rescue only happens for requesters that send a sufficiently English-friendly language preference

Why this sharpens the product and architecture inference further:

- AML PROOF's locale recovery is not just heuristic, it is highly context-sensitive in a way that leaks directly into link previews, monitoring fetches, shared URLs, and other non-browser fetch paths
- this means the same English-labeled public link can show an English destination in a user browser but a Czech preview card in chat tools or bots, which is a much more visible trust inconsistency than ordinary locale drift
- the product is effectively using request metadata as a hidden routing input for a public methodology page that already has explicit stable locale URLs available
- this confirms the multilingual governance problem is not confined to navigation markup, it propagates into external distribution surfaces where prospects and evaluators first encounter the link

Why this matters competitively:

- a stronger competitor should make public explainer URLs stable enough that link unfurlers, monitors, bots, and copied URLs all observe the same intended locale outcome
- chat previews and social previews are part of the product's trust surface, especially for compliance vendors whose pages get shared in procurement and internal review workflows
- in a regulated product, an English-labeled link that expands as Czech content is a concrete credibility bug, not a minor routing quirk

A share-metadata pass confirms the preview failure all the way through OG and Twitter surfaces.

Additional tested public URL:

- `https://amlproof.ai/screening`

Additional tested request contexts:

- browser-like request without `Accept-Language`
- Slack-style link expander user agent
- Facebook-style link expander user agent

Observed behavior:

- low-context and preview-style fetches all emit Czech share metadata for `/screening`
  - no `Accept-Language` -> final URL `https://amlproof.ai/screening`, `og:title` `Metodologie ověření klienta | AML PROOF`, Czech `og:description`, `og:url` `https://amlproof.ai/cs/screening`, Czech `twitter:title`, Czech `twitter:description`
  - Slack-style preview fetch -> same Czech `og:title`, Czech `og:description`, Czech `og:url`, Czech `twitter:title`, Czech `twitter:description`
  - Facebook-style preview fetch -> same Czech `og:title`, Czech `og:description`, Czech `og:url`, Czech `twitter:title`, Czech `twitter:description`
- combined with earlier findings, this means an English public page can visibly label a link `Screening Methodology`, but chat/social preview systems will often generate a Czech preview card from that exact href

Why this sharpens the product and architecture inference further:

- the locale inconsistency is not confined to page navigation or final landing state, it propagates into the public share surface that prospects and evaluators actually see when a link is pasted into communication tools
- AML PROOF's multilingual recovery logic is therefore too late to protect preview fetches, because the wrong root URL is already being resolved and described as Czech before many external systems ever show it to a user
- this indicates the product's localized routing, localized metadata, and localized link generation are governed by separate mechanisms rather than one deterministic publication contract
- the resulting trust bug is especially public-facing: English navigation can produce Czech preview cards even when a valid English explainer and English share metadata already exist at `/en/screening`

Why this matters competitively:

- a stronger competitor should ensure that every localized public link yields matching localized OG/Twitter metadata in preview fetches, not just correct page content in an ideal browser session
- procurement, compliance review, and internal vendor discussion often happen in chat tools first, so preview-card language is part of the real buying surface
- in a regulated product, mismatched preview language makes the documentation program look operationally loose even when the underlying explainer content is good

A response-header pass shows the locale decision is also under-signaled at the HTTP contract layer.

Additional tested public URL:

- `https://amlproof.ai/screening`

Additional tested request contexts:

- browser-like request with `Accept-Language: en-US,en;q=0.9`
- browser-like request with `Accept-Language: cs-CZ,cs;q=0.9`
- browser-like request with no `Accept-Language`

Observed behavior:

- locale outcome changes by request context
  - English-preferring request -> final URL `https://amlproof.ai/en/screening`
  - Czech-preferring request -> final URL `https://amlproof.ai/screening`
  - no-`Accept-Language` request -> final URL `https://amlproof.ai/screening`
- the no-language case also sets a locale cookie
  - `Set-Cookie: NEXT_LOCALE=cs; Path=/; SameSite=lax`
- but the response does not expose locale-sensitive variance in its `Vary` contract
  - all tested cases returned `Vary: rsc, next-router-state-tree, next-router-prefetch, next-router-segment-prefetch`
  - no tested case included `Accept-Language` in `Vary`
  - no tested case included `Cookie` in `Vary`
- there is also no explicit `Content-Language` header in the tested responses

Why this sharpens the product and architecture inference further:

- AML PROOF is making a real locale-routing decision at request time, and in at least one case it persists that decision by setting `NEXT_LOCALE=cs`, but the HTTP response contract does not clearly advertise that the representation depends on language preference or cookie state
- this increases confidence that locale behavior is being handled by app-level middleware and cookie heuristics rather than by one explicit URL-first publication contract
- because `Accept-Language` and cookie state affect the observed representation while remaining absent from `Vary`, the public methodology surface is harder for intermediaries, testing tools, and debugging workflows to reason about correctly
- this is not just a UX inconsistency anymore, it is an architecture/governance smell: locale-sensitive public content is being served with incomplete variance signaling at the protocol layer

Why this matters competitively:

- a stronger competitor should make locale-dependent public responses explicit in both URL design and HTTP variance signaling, so caches, previews, monitors, and QA tools can reason about them correctly
- deterministic localized documentation is easier to trust when the protocol contract matches the real routing behavior instead of hiding request-sensitive decisions inside middleware
- in a regulated product, under-signaled locale variance makes public methodology pages feel mechanically patched together rather than deliberately published

A cookie-persistence pass shows the wrong root URL can poison later locale resolution too.

Additional tested public URL:

- `https://amlproof.ai/screening`

Observed behavior:

- a no-language request seeds a Czech locale cookie
  - first request with no `Accept-Language` -> final URL `https://amlproof.ai/screening`, Czech title, `html lang="cs"`, canonical `https://amlproof.ai/cs/screening`
  - response sets `Set-Cookie: NEXT_LOCALE=cs; Path=/; SameSite=lax`
- that seeded cookie then keeps later English-preferring requests on Czech in the same cookie jar
  - second request in the same jar with `Accept-Language: en-US,en;q=0.9` -> still final URL `https://amlproof.ai/screening`, still Czech title, still `html lang="cs"`, still canonical `https://amlproof.ai/cs/screening`
- by contrast, a fresh cookie jar with the same English-preferring header reaches the English page normally
  - fresh-jar request with `Accept-Language: en-US,en;q=0.9` -> final URL `https://amlproof.ai/en/screening`, English title, `html lang="en"`, canonical `https://amlproof.ai/en/screening`

Why this sharpens the product and architecture inference further:

- AML PROOF is not just using hidden locale heuristics at request time, it is persisting those heuristics into future public-route behavior through `NEXT_LOCALE`
- that means the wrong English-visible href `/screening` can do more than produce one bad landing or preview, it can establish a sticky Czech locale state that suppresses later English recovery on subsequent visits
- the locale system is therefore coupled across navigation, middleware, and cookie state in a way that makes public documentation behavior path-dependent rather than deterministic
- this is a stronger trust and debugging problem than header-only drift, because once the cookie is set the same English-friendly request can behave differently depending on prior history rather than present intent alone

Why this matters competitively:

- a stronger competitor should never let an incorrectly localized public link seed sticky locale state that keeps later visits on the wrong language
- locale preference should be set through explicit user choice or correct localized URLs, not as a side effect of hitting an ambiguous root path from the wrong page context
- in a regulated product, history-dependent language behavior makes methodology and legal/compliance reading surfaces feel unreliable in exactly the moments buyers are trying to verify details carefully

A repair-path pass clarifies the exact scope of the sticky-locale bug.

Additional tested public URLs:

- `https://amlproof.ai/screening`
- `https://amlproof.ai/en/screening`

Observed behavior:

- the ambiguous root path seeds a sticky Czech locale state
  - no-`Accept-Language` request to `/screening` -> Czech page, sets `NEXT_LOCALE=cs`
- but explicit localized entry repairs that state
  - subsequent request in the same cookie jar to `/en/screening` with `Accept-Language: en-US,en;q=0.9` -> English page, sets `NEXT_LOCALE=en`
- after that repair, the root path also resolves English again in the same jar
  - subsequent request back to `/screening` with `Accept-Language: en-US,en;q=0.9` -> English page at `https://amlproof.ai/en/screening`, no new cookie needed

Why this sharpens the product and architecture inference further:

- AML PROOF does have a working explicit localized route contract, and explicit `/en/...` entry is strong enough to override the earlier poisoned Czech locale state
- that means the deeper issue is not a fully broken locale engine, it is a narrower but still real governance defect: ambiguous root-path links are allowed to seed the wrong sticky locale until users hit an explicit locale-scoped URL
- this sharpens the root cause toward inconsistent public link generation and ambiguous default-path behavior, rather than a total inability to recover locale once a user has reached the right localized surface
- the user experience is still fragile, because the system relies on a later corrective visit to `/en/...` to undo state that should not have been mis-seeded in the first place

Why this matters competitively:

- a stronger competitor should ensure that explicit localized URLs are not merely recovery paths, they should be the only paths emitted from localized public pages when a localized asset exists
- recovery behavior is useful, but it does not excuse emitting a root-path link that can establish the wrong locale state before the user ever reaches the proper localized URL
- in a regulated product, needing a repair visit to recover the intended language still makes the documentation surface feel less deliberate than it should

A same-session browsing-path pass shows how this bug feels in a real English reading flow.

Additional tested public URLs:

- `https://amlproof.ai/en/howitworks`
- `https://amlproof.ai/screening`
- `https://amlproof.ai/en/about_us`

Observed behavior in one cookie jar:

- an explicit English source page is stable on first load
  - request to `/en/howitworks` with `Accept-Language: en-US,en;q=0.9` -> stays English, no locale cookie set
- following the bad root-path screening link flips the session into Czech
  - next request to `/screening` without explicit language header -> Czech page, canonical `https://amlproof.ai/cs/screening`, sets `NEXT_LOCALE=cs`
- visiting another explicit English page repairs the session state
  - next request to `/en/about_us` with `Accept-Language: en-US,en;q=0.9` -> English page, sets `NEXT_LOCALE=en`
- after that repair, the same root-path screening URL resolves English again
  - next request back to `/screening` with `Accept-Language: en-US,en;q=0.9` -> final URL `https://amlproof.ai/en/screening`, English page, no new cookie needed

Why this sharpens the product and architecture inference further:

- the bug is not just a preview-fetch or isolated landing defect, it can interrupt a real English browsing session by dropping one concept page into Czech mid-flow
- the locale contract is therefore inconsistent at the page-to-page navigation level, not merely at the crawler or share layer
- at the same time, the system does contain a workable repair mechanism, because any later explicit English page can reset `NEXT_LOCALE` and restore the expected root-path outcome
- this reinforces the diagnosis that the core defect is inconsistent localized link emission plus ambiguous root-path handling, not a wholly broken locale engine across the public site

Why this matters competitively:

- a stronger competitor should not make language consistency depend on whether the user most recently touched a locale-scoped URL or a root-path concept link
- adjacent English educational pages should compose into one stable browsing graph, not a session that can briefly detour into Czech and then self-heal later
- in a regulated product, even reversible language jumps weaken trust because buyers use these pages to judge whether the vendor handles detail-oriented governance carefully

### Encoded fragment-like and query-like path material is also preserved on broader workflow nouns

A fresh public pass extended the broader protected-workspace finding from punctuation and semicolon mutations to encoded fragment-like and query-like path material on the same workflow-style namespaces.

Additional tested routes:

- encoded fragment-like variants:
  - `/documents%23extra`
  - `/monitoring%23extra?junk=1`
  - `/risk%23extra`
  - `/en/documents%23extra?junk=1`
  - `/en/risk%23extra?junk=1`
- encoded query-like variants:
  - `/documents%3Fextra`
  - `/monitoring%3Fextra?junk=1`
  - `/risk%3Fextra?junk=1`
  - `/en/monitoring%3Fextra?junk=1`

Observed behavior:

- every tested `%23` and `%3F` variant still redirects to localized login with the malformed-looking path material preserved inside `callbackUrl`
  - `/documents%23extra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2523extra`
  - `/documents%3Fextra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%253Fextra`
  - `/monitoring%23extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%2523extra%3Fjunk%3D1`
  - `/monitoring%3Fextra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%253Fextra%3Fjunk%3D1`
  - `/risk%23extra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%2523extra`
  - `/risk%3Fextra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%253Fextra%3Fjunk%3D1`
  - `/en/documents%23extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%2523extra%3Fjunk%3D1`
  - `/en/monitoring%3Fextra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%253Fextra%3Fjunk%3D1`
  - `/en/risk%23extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk%2523extra%3Fjunk%3D1`
- the extra `%25` layer shows the callback generator is re-encoding already encoded opaque path material rather than validating it away before auth handoff

Why this sharpens the architecture inference further:

- the broader workflow namespaces now inherit not only typo, punctuation, repeated-slash, and semicolon weaknesses, but also opaque encoded-symbol preservation on `%23` and `%3F`
- this makes the protected boundary look even more like a generic string-preserving callback wrapper than a route-registry-aware pre-auth validator
- the double-escaped callback values are especially telling, because they show malformed protected destinations are being carried forward as opaque state objects, not interpreted as invalid route identity
- in trust terms, that is worse than a simple redirect miss, because the login surface is implicitly endorsing malformed route-looking input as something worth resuming after auth

### Encoded semicolon path material is also preserved on broader workflow nouns

A follow-up public pass extended the broader protected-workspace finding from raw semicolon syntax and other encoded symbol classes to percent-encoded semicolon path material on the same workflow-style namespaces.

Additional tested routes:

- encoded semicolon variants at the route root:
  - `/documents%3Bfoo=1`
  - `/monitoring%3Bfoo=1?junk=1`
  - `/risk%3Bfoo=1`
  - `/en/documents%3Bfoo=1?junk=1`
  - `/en/risk%3Bfoo=1?junk=1`
- slash-plus-encoded-semicolon variants:
  - `/documents/%3Bfoo=1`
  - `/monitoring/%3Bfoo=1?junk=1`
  - `/risk/%3Bfoo=1?junk=1`
  - `/en/monitoring/%3Bfoo=1?junk=1`

Observed behavior:

- every tested `%3B` variant still redirects to localized login with the encoded semicolon material preserved inside `callbackUrl`
  - `/documents%3Bfoo=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%253Bfoo%3D1`
  - `/documents/%3Bfoo=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2F%253Bfoo%3D1`
  - `/monitoring%3Bfoo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%253Bfoo%3D1%3Fjunk%3D1`
  - `/monitoring/%3Bfoo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%2F%253Bfoo%3D1%3Fjunk%3D1`
  - `/risk%3Bfoo=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%253Bfoo%3D1`
  - `/risk/%3Bfoo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%2F%253Bfoo%3D1%3Fjunk%3D1`
  - `/en/documents%3Bfoo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%253Bfoo%3D1%3Fjunk%3D1`
  - `/en/monitoring/%3Bfoo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%2F%253Bfoo%3D1%3Fjunk%3D1`
  - `/en/risk%3Bfoo=1?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk%253Bfoo%3D1%3Fjunk%3D1`
- the extra `%25` layer appears again here, which suggests the callback generator is re-encoding already encoded alternate path syntax rather than rejecting it before auth handoff

Why this sharpens the architecture inference further:

- the broader workflow namespaces now inherit another encoded alternate-path weakness on top of the raw semicolon, `%23`, `%3F`, punctuation, repeated-slash, and typo findings
- slash-plus-encoded-semicolon forms are especially useful because they show the system is not just permissive about malformed route roots, it also preserves deeper encoded path-state shapes under those same namespace prefixes
- this makes the protected pre-auth layer look increasingly like a broad opaque callback wrapper with partial normalization in front of it, not a decoded-normalized exact-route validator
- in trust terms, even encoded matrix-style path syntax is being treated as plausible continuation state, which is far looser than a regulated workflow product should feel at its auth boundary

### Encoded backslash-like separator material is also preserved on broader workflow nouns

A follow-up public pass extended the broader protected-workspace finding from encoded semicolons and other symbol classes to percent-encoded backslash-like separator material on the same workflow-style namespaces.

Additional tested routes:

- encoded backslash-like variants at the route root:
  - `/documents%5Cextra`
  - `/monitoring%5Cextra?junk=1`
  - `/risk%5Cextra`
  - `/en/documents%5Cextra?junk=1`
  - `/en/risk%5Cextra?junk=1`
- slash-plus-encoded-backslash variants:
  - `/documents/%5Cextra`
  - `/monitoring/%5Cextra?junk=1`
  - `/risk/%5Cextra?junk=1`
  - `/en/monitoring/%5Cextra?junk=1`

Observed behavior:

- every tested `%5C` variant still redirects to localized login with the encoded backslash-like material preserved inside `callbackUrl`
  - `/documents%5Cextra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%255Cextra`
  - `/documents/%5Cextra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2F%255Cextra`
  - `/monitoring%5Cextra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%255Cextra%3Fjunk%3D1`
  - `/monitoring/%5Cextra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%2F%255Cextra%3Fjunk%3D1`
  - `/risk%5Cextra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%255Cextra`
  - `/risk/%5Cextra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%2F%255Cextra%3Fjunk%3D1`
  - `/en/documents%5Cextra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%255Cextra%3Fjunk%3D1`
  - `/en/monitoring/%5Cextra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%2F%255Cextra%3Fjunk%3D1`
  - `/en/risk%5Cextra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk%255Cextra%3Fjunk%3D1`
- the extra `%25` layer appears again here, which suggests the callback generator is re-encoding already encoded separator-shaped path material rather than rejecting it before auth handoff

Why this sharpens the architecture inference further:

- the broader workflow namespaces now inherit another encoded separator weakness on top of the `%3B`, `%23`, `%3F`, punctuation, repeated-slash, typo, and raw semicolon findings
- slash-plus-encoded-backslash forms are useful because they show the system is still permissive when the malformed separator-like state appears inside a deeper path shape, not just at the mutated route root
- this further strengthens the model of a broad opaque callback wrapper sitting in front of these workflow-style namespaces, with little visible decoded-normalized exact-route validation before login preservation
- in trust terms, even separator-shaped encoded junk is being carried forward as plausible continuation state, which makes the pre-auth boundary feel mechanically permissive instead of deliberately governed

### Encoded whitespace-shaped path material is also preserved on broader workflow nouns

A follow-up public pass extended the broader protected-workspace finding from encoded separators and other symbol classes to percent-encoded whitespace-shaped path material on the same workflow-style namespaces.

Additional tested routes:

- encoded whitespace-shaped variants at the route root:
  - `/documents%20extra`
  - `/monitoring%20extra?junk=1`
  - `/risk%20extra`
  - `/en/documents%20extra?junk=1`
  - `/en/risk%20extra?junk=1`
- slash-plus-encoded-whitespace variants:
  - `/documents/%20extra`
  - `/monitoring/%20extra?junk=1`
  - `/risk/%20extra?junk=1`
  - `/en/monitoring/%20extra?junk=1`

Observed behavior:

- every tested `%20` variant still redirects to localized login with the encoded whitespace-shaped material preserved inside `callbackUrl`
  - `/documents%20extra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2520extra`
  - `/documents/%20extra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2F%2520extra`
  - `/monitoring%20extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%2520extra%3Fjunk%3D1`
  - `/monitoring/%20extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%2F%2520extra%3Fjunk%3D1`
  - `/risk%20extra` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%2520extra`
  - `/risk/%20extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Frisk%2F%2520extra%3Fjunk%3D1`
  - `/en/documents%20extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%2520extra%3Fjunk%3D1`
  - `/en/monitoring/%20extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%2F%2520extra%3Fjunk%3D1`
  - `/en/risk%20extra?junk=1` -> `https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk%2520extra%3Fjunk%3D1`
- the extra `%25` layer appears again here, which suggests the callback generator is re-encoding already encoded whitespace-shaped path material rather than rejecting it before auth handoff

Why this sharpens the architecture inference further:

- the broader workflow namespaces now inherit another encoded malformed-path weakness on top of the `%5C`, `%3B`, `%23`, `%3F`, punctuation, repeated-slash, typo, and raw semicolon findings
- slash-plus-encoded-whitespace forms are useful because they show the system is still permissive when malformed path identity appears inside deeper path shapes, not only as a mutated route root
- this further strengthens the model of a broad opaque callback wrapper sitting in front of these workflow-style namespaces, with little visible decoded-normalized exact-route validation before login preservation
- in trust terms, even whitespace-shaped encoded junk is being carried forward as plausible continuation state, which makes the pre-auth boundary feel mechanically permissive instead of deliberately governed

### Live-route control sharpens the broader workflow auth-first bucket

A follow-up control pass compared the same encoded whitespace-shaped malformed path pattern on the known live public carve-out `screening` versus the broader workflow noun family.

Additional tested routes:

- live public control family:
  - `/screening%20extra`
  - `/screening/%20extra`
  - `/en/screening%20extra`
  - `/en/screening/%20extra`
- broader workflow comparison family:
  - `/documents%20extra`
  - `/documents/%20extra`
  - `/en/documents%20extra`
  - `/en/documents/%20extra`

Observed behavior:

- the live public `screening` family fails cleanly on the malformed encoded-whitespace shapes
  - `/screening%20extra` -> `404 https://amlproof.ai/screening%20extra`
  - `/screening/%20extra` -> `404 https://amlproof.ai/screening/%20extra`
  - `/en/screening%20extra` -> `404 https://amlproof.ai/en/screening%20extra`
  - `/en/screening/%20extra` -> `404 https://amlproof.ai/en/screening/%20extra`
- the broader workflow `documents` family still treats the same malformed shapes as login-recoverable callback targets
  - `/documents%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2520extra`
  - `/documents/%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2F%2520extra`
  - `/en/documents%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%2520extra`
  - `/en/documents/%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%2F%2520extra`

Why this sharpens the architecture inference further:

- this is stronger than another malformed-input reproduction alone, because it shows the router can reject the same encoded-whitespace pattern cleanly when the route family is owned by a live public handler
- that means the broader workflow noun behavior is not a generic framework-level encoding quirk, but a route-family policy difference at the auth boundary
- the evidence now points more clearly to at least two distinct public-edge governance buckets:
  - live route families like `screening`, which still enforce route existence and fail malformed child shapes as real misses
  - broader workflow-style families like `documents`, which are being captured by an auth-first callback wrapper that preserves malformed route-looking state instead of rejecting it
- this strengthens the central inference that AML PROOF is using namespace-level pre-auth ownership for large parts of the workflow surface rather than one consistent decoded-normalized exact-route contract

### Matched-path evidence confirms a real route-class split, not just different redirects

A protocol-level control pass compared the same malformed encoded-whitespace pattern on the known live public `screening` family versus the broader workflow `documents` family, this time capturing the matched-path class as well as the final URL.

Tested routes:

- `/screening%20extra`
- `/en/screening%20extra`
- `/documents%20extra`
- `/en/documents%20extra`

Observed public response behavior:

- live public control family:
  - `/screening%20extra` -> `404 https://amlproof.ai/screening%20extra`
    - `x-matched-path: /_not-found`
    - `content-type: text/html; charset=utf-8`
    - `cache-control: private, no-cache, no-store, max-age=0, must-revalidate`
  - `/en/screening%20extra` -> `404 https://amlproof.ai/en/screening%20extra`
    - `x-matched-path: /_not-found`
    - `content-type: text/html; charset=utf-8`
    - `cache-control: private, no-cache, no-store, max-age=0, must-revalidate`
- broader workflow comparison family:
  - `/documents%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2520extra`
    - `x-matched-path: /[locale]/login`
    - `content-type: text/html; charset=utf-8`
    - `cache-control: private, no-cache, no-store, max-age=0, must-revalidate`
  - `/en/documents%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%2520extra`
    - `x-matched-path: /[locale]/login`
    - `content-type: text/html; charset=utf-8`
    - `cache-control: private, no-cache, no-store, max-age=0, must-revalidate`

Why this is stronger than the earlier URL-only comparison:

- the same malformed input shape is not merely ending at a different location after some shared handling
- it is being classified into different route classes by the public edge
- `screening` is resolved as a true miss through `/_not-found`
- `documents` is resolved as a localized login route through `/[locale]/login`

Architecture inference sharpened:

- AML PROOF has at least two materially different route-governance paths for public requests carrying the same malformed encoded path state
- one path performs route-first resolution and allows ordinary not-found handling for live public families like `screening`
- another path performs auth-first capture for broader workflow families like `documents`, preserving malformed route-looking state into login recovery instead of rejecting it at route resolution time
- this makes the core issue more clearly a route-class governance defect, not just a quirky redirect chain or generic framework encoding behavior
- the login page is therefore functioning as an ownership bucket for certain protected/workflow namespaces, and that bucket is too coarse because malformed child shapes are treated as plausible post-login destinations

### Cross-family control shows the auth-first bucket is broader than `documents`

A follow-up matched-path control repeated the same malformed encoded-whitespace check on another core workflow noun, `monitoring`, against the same live public `screening` control family.

Tested routes:

- `/screening%20extra`
- `/en/screening%20extra`
- `/monitoring%20extra`
- `/en/monitoring%20extra`

Observed public response behavior:

- live public control family:
  - `/screening%20extra` -> `404 https://amlproof.ai/screening%20extra`
    - `x-matched-path: /_not-found`
  - `/en/screening%20extra` -> `404 https://amlproof.ai/en/screening%20extra`
    - `x-matched-path: /_not-found`
- broader workflow comparison family:
  - `/monitoring%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%2520extra`
    - `x-matched-path: /[locale]/login`
  - `/en/monitoring%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%2520extra`
    - `x-matched-path: /[locale]/login`

Why this improves the audit:

- the earlier `documents` finding is no longer a single-family anomaly
- the same route-class split now reproduces on at least two broader workflow families, `documents` and `monitoring`
- that makes it more likely AML PROOF has a coarse auth-first ownership rule for a wider protected workflow bucket, rather than a one-off special case on one noun
- the contrast remains stable across root and explicit `/en/...` entry paths

Architecture inference sharpened again:

- AML PROOF now looks more clearly split between at least:
  - live public route families that resolve malformed children as true misses through `/_not-found`
  - a broader protected workflow bucket that resolves malformed children through localized login with preserved `callbackUrl` state
- because `documents` and `monitoring` both behave this way, the protected bucket likely sits above multiple workflow namespaces rather than being attached to one page implementation
- this strengthens the case that route existence is being checked too late, after auth ownership has already captured the request for those workflow families

### The visible workflow trio now shares the same auth-first matched-path behavior

A third matched-path control repeated the same malformed encoded-whitespace check on `risk`, again against the live public `screening` control family.

Tested routes:

- `/screening%20extra`
- `/en/screening%20extra`
- `/risk%20extra`
- `/en/risk%20extra`

Observed public response behavior:

- live public control family:
  - `/screening%20extra` -> `404 https://amlproof.ai/screening%20extra`
    - `x-matched-path: /_not-found`
  - `/en/screening%20extra` -> `404 https://amlproof.ai/en/screening%20extra`
    - `x-matched-path: /_not-found`
- broader workflow comparison family:
  - `/risk%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Frisk%2520extra`
    - `x-matched-path: /[locale]/login`
  - `/en/risk%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk%2520extra`
    - `x-matched-path: /[locale]/login`

Why this matters more than one more isolated reproduction:

- the same matched-path split has now been observed on all three visible workflow nouns surfaced in the product story: `documents`, `monitoring`, and `risk`
- each of those workflow families preserves the malformed encoded-whitespace state into localized login
- the live public `screening` family continues to resolve the same malformed shape as a true miss through `/_not-found`
- this now looks less like scattered route-family drift and more like a coherent protected-workflow ownership bucket

Architecture inference sharpened further:

- AML PROOF appears to have a route-governance divide between at least:
  - live public route families, which do route-first miss handling
  - a broader protected workflow bucket covering the visible workflow trio, which does auth-first capture and preserves malformed route-looking state into login recovery
- because the pattern survives across `documents`, `monitoring`, and `risk`, it is likely implemented above individual page handlers, probably at a namespace or middleware policy level
- the public site narrative and the protected workflow topology therefore align: the visible workflow trio behaves like one shared protected surface with overly coarse callback preservation rules

### Valid versus malformed `risk` paths collapse into the same public login wrapper

A higher-signal control compared a likely valid protected workflow path directly against its malformed sibling inside the same family, instead of only comparing workflow families against live public `screening`.

Tested routes:

- `/risk`
- `/en/risk`
- `/risk%20extra`
- `/en/risk%20extra`

Observed public response behavior:

- likely valid protected routes:
  - `/risk` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Frisk`
    - `x-matched-path: /[locale]/login`
  - `/en/risk` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk`
    - `x-matched-path: /[locale]/login`
- malformed protected siblings:
  - `/risk%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Frisk%2520extra`
    - `x-matched-path: /[locale]/login`
  - `/en/risk%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk%2520extra`
    - `x-matched-path: /[locale]/login`

Why this sharpens the bug substantially:

- this is no longer only a contrast between a live public family and a protected workflow family
- within the `risk` family itself, a plausible real route and an obviously malformed sibling both resolve through the exact same public route class, localized login
- the only observable difference is the preserved `callbackUrl` payload
- that means the public edge does not distinguish route validity before handing the request to auth recovery for this family

Architecture inference sharpened again:

- for the protected workflow bucket, auth ownership is happening before route existence is being meaningfully enforced at the public edge
- AML PROOF is not merely preserving malformed workflow state after validating a route family, it appears to be treating route-shaped strings inside that family as callback-eligible first and route-valid second
- this makes the core defect more precise: login is acting as a route-validity mask for protected workflow families, not just as a generic unauthenticated entry point
- together with the earlier `documents`, `monitoring`, and `risk` matched-path controls, this supports a stronger inference that protected workflow namespaces share a coarse callback-preservation policy above individual route handlers

### Valid versus malformed `documents` paths also collapse into the same login wrapper

The same within-family control used on `risk` was repeated on `documents` to test whether route-validity masking is isolated or shared across protected workflow families.

Tested routes:

- `/documents`
- `/en/documents`
- `/documents%20extra`
- `/en/documents%20extra`

Observed public response behavior:

- likely valid protected routes:
  - `/documents` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments`
    - `x-matched-path: /[locale]/login`
  - `/en/documents` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments`
    - `x-matched-path: /[locale]/login`
- malformed protected siblings:
  - `/documents%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2520extra`
    - `x-matched-path: /[locale]/login`
  - `/en/documents%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%2520extra`
    - `x-matched-path: /[locale]/login`

Why this improves confidence further:

- the same valid-versus-malformed collapse now reproduces on both `risk` and `documents`
- in both families, likely real routes and obviously malformed siblings are publicly indistinguishable except for the preserved `callbackUrl` payload
- that makes it much harder to explain the earlier `risk` result as a single-page or single-family anomaly

Architecture inference sharpened further:

- AML PROOF's protected workflow bucket is not just auth-first in contrast to live public families, it is also internally coarse at route validation time across multiple workflow families
- the public edge appears to treat route-shaped strings within protected workflow families as login-worthy destinations before establishing whether they map to a real route
- this supports a stronger design inference: callback preservation is likely being applied at a namespace matcher or shared middleware layer that sits above exact route resolution for these workflow families

### Valid versus malformed `monitoring` paths collapse the same way too

The same within-family control was repeated on `monitoring` to see whether the valid-versus-malformed login-wrapper collapse also holds on the remaining visible workflow family.

Tested routes:

- `/monitoring`
- `/en/monitoring`
- `/monitoring%20extra`
- `/en/monitoring%20extra`

Observed public response behavior:

- likely valid protected routes:
  - `/monitoring` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring`
    - `x-matched-path: /[locale]/login`
  - `/en/monitoring` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring`
    - `x-matched-path: /[locale]/login`
- malformed protected siblings:
  - `/monitoring%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%2520extra`
    - `x-matched-path: /[locale]/login`
  - `/en/monitoring%20extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%2520extra`
    - `x-matched-path: /[locale]/login`

Why this is the cleanest trio-level signal so far:

- the same valid-versus-malformed collapse has now been reproduced on `documents`, `monitoring`, and `risk`
- in all three families, likely real routes and obviously malformed siblings are publicly indistinguishable except for the preserved `callbackUrl` payload
- this moves the finding from repeated anecdote to a coherent protected-workflow behavior across the visible workflow trio

Architecture inference sharpened again:

- AML PROOF appears to have one broad protected-workflow auth wrapper that sits above exact route validation for the visible workflow trio
- the system is willing to preserve route-shaped strings from `documents`, `monitoring`, and `risk` into login recovery before proving they are real supported routes
- this makes the core route-governance defect look structural: exact route validity is not being enforced at the public edge for the protected workflow surface, so login is masking both family ownership and path correctness

### The same protected login wrapper preserves irrelevant query state too

A follow-up control tested whether a likely real protected route differs publicly from the same route carrying obviously irrelevant query state.

Tested routes:

- `/risk`
- `/en/risk`
- `/risk?junk=1&x=2`
- `/en/risk?junk=1&x=2`

Observed public response behavior:

- likely valid protected routes:
  - `/risk` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Frisk`
    - `x-matched-path: /[locale]/login`
  - `/en/risk` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk`
    - `x-matched-path: /[locale]/login`
- same route with irrelevant query state:
  - `/risk?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Frisk%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`
  - `/en/risk?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Frisk%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`

Why this sharpens the defect again:

- the route-validity mask is not limited to malformed path siblings
- the same login wrapper also preserves arbitrary query state on the likely real protected route
- there is still no public evidence that callback preservation is constrained to a route-specific allowlisted query shape before auth recovery takes over

Architecture inference improved:

- AML PROOF's protected workflow auth wrapper appears coarse on both path and query dimensions
- exact route validity and exact query validity both seem to be deferred until after a generic login capture decision
- this points to callback preservation happening before route-specific state validation, which is a weaker governance model than a registry-backed post-login destination policy

### Irrelevant query preservation also reproduces on `documents`

The same query-shape control used on `risk` was repeated on `documents` to test whether arbitrary query preservation is multi-family inside the protected workflow surface.

Tested routes:

- `/documents`
- `/en/documents`
- `/documents?junk=1&x=2`
- `/en/documents?junk=1&x=2`

Observed public response behavior:

- clean protected routes:
  - `/documents` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments`
    - `x-matched-path: /[locale]/login`
  - `/en/documents` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments`
    - `x-matched-path: /[locale]/login`
- same route with irrelevant query state:
  - `/documents?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`
  - `/en/documents?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`

Why this improves the inference:

- the same arbitrary query preservation now reproduces on both `risk` and `documents`
- that makes the query-policy weakness look multi-family, not route-local
- the auth wrapper is therefore coarse on route path, malformed sibling handling, and irrelevant query preservation across more than one workflow family

Architecture inference sharpened further:

- AML PROOF's protected workflow wrapper appears to preserve callback candidates with little or no route-specific query allowlisting before login recovery
- exact destination shape, including allowable query state, likely is not being enforced at the public edge for multiple workflow families
- this supports the stronger conclusion that the product is using a namespace-level callback-preservation rule above exact destination-policy validation

### Irrelevant query preservation now completes the workflow trio on `monitoring`

The same query-shape control was repeated on `monitoring` after the earlier `risk` and `documents` checks.

Tested routes:

- `/monitoring`
- `/en/monitoring`
- `/monitoring?junk=1&x=2`
- `/en/monitoring?junk=1&x=2`

Observed public response behavior:

- clean protected routes:
  - `/monitoring` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring`
    - `x-matched-path: /[locale]/login`
  - `/en/monitoring` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring`
    - `x-matched-path: /[locale]/login`
- same route with irrelevant query state:
  - `/monitoring?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`
  - `/en/monitoring?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`

Why this materially strengthens the finding:

- the same arbitrary query preservation now reproduces across all three visible workflow nouns: `documents`, `monitoring`, and `risk`
- this is no longer a route-local quirk or even a two-family coincidence
- it now looks like one protected-workflow callback policy that preserves unsupported query state across the trio-level surface AML PROOF itself exposes in product messaging

Architecture inference sharpened again:

- AML PROOF's protected workflow auth wrapper appears to apply one coarse callback-preservation rule across the core workflow trio rather than exact route-level query policies
- route-family ownership is visible publicly, but query-shape governance appears not to be enforced before login capture
- the public edge behavior therefore suggests a namespace-level matcher that treats arbitrary query-bearing workflow URLs as acceptable post-login recovery candidates

### The same junk-query callback preservation extends beyond the workflow trio on `account`

After confirming the same pattern across `documents`, `monitoring`, and `risk`, a non-trio protected family was checked to see whether this was really a workflow-trio-specific issue or a broader workspace auth-boundary behavior.

Tested routes:

- `/account`
- `/en/account`
- `/account?junk=1&x=2`
- `/en/account?junk=1&x=2`

Observed public response behavior:

- clean protected routes:
  - `/account` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Faccount`
    - `x-matched-path: /[locale]/login`
  - `/en/account` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Faccount`
    - `x-matched-path: /[locale]/login`
- same route with irrelevant query state:
  - `/account?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Faccount%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`
  - `/en/account?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Faccount%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`

Why this changes the interpretation:

- the same arbitrary query preservation is no longer confined to the public workflow trio
- a non-trio governance/account family shows the same public-edge behavior
- that makes the weakness look broader than one product-flow surface and more like a shared protected-workspace callback policy

Architecture inference sharpened again:

- AML PROOF appears to use one coarse auth-boundary callback-preservation mechanism across multiple protected namespaces, not only the visible workflow trio
- exact query-shape validation does not appear to be enforced before login capture on at least both workflow and account/governance families
- the best current public inference is therefore a workspace-level login wrapper with insufficient route-specific callback policy, rather than a narrow issue in one workflow module

### A second non-workflow family, `report`, shows the same junk-query callback preservation

After `account` showed that the behavior was broader than the visible workflow trio, a second non-workflow protected family was tested to see whether that broader inference held up.

Tested routes:

- `/report`
- `/en/report`
- `/report?junk=1&x=2`
- `/en/report?junk=1&x=2`

Observed public response behavior:

- clean protected routes:
  - `/report` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Freport`
    - `x-matched-path: /[locale]/login`
  - `/en/report` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Freport`
    - `x-matched-path: /[locale]/login`
- same route with irrelevant query state:
  - `/report?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Freport%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`
  - `/en/report?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Freport%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`

Why this strengthens the architecture claim:

- the pattern now reproduces across the workflow trio plus at least two non-workflow protected families, `account` and `report`
- this makes the best current public inference a shared workspace-level auth wrapper with coarse callback preservation, not a module-local implementation detail
- both governance/account-like and reporting-like namespaces appear to inherit the same login capture behavior for arbitrary query-bearing destinations

Architecture inference sharpened further:

- AML PROOF's protected namespaces appear to sit behind one generic login boundary that preserves callback candidates before exact route-specific query validation
- the repeated `x-matched-path: /[locale]/login` result across workflow, account, and report families suggests a common auth-edge policy rather than independently implemented route rules
- the route-governance weakness therefore looks systemic across the protected workspace surface, not limited to the user-facing workflow nouns that appear in product marketing

### `report` also masks route existence behind the same login wrapper

After confirming junk-query preservation on `report`, a direct valid-versus-typo control tested whether the same family also hides route existence at the public edge.

Tested routes:

- `/report`
- `/en/report`
- `/reportx`
- `/en/reportx`

Observed public response behavior:

- likely real protected routes:
  - `/report` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Freport`
    - `x-matched-path: /[locale]/login`
  - `/en/report` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Freport`
    - `x-matched-path: /[locale]/login`
- obvious near-miss typo siblings:
  - `/reportx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Freportx`
    - `x-matched-path: /[locale]/login`
  - `/en/reportx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Freportx`
    - `x-matched-path: /[locale]/login`

Why this improves the teardown:

- `report` now reproduces both halves of the broader protected-route weakness:
  - arbitrary query preservation on the likely real route
  - route-existence masking between the likely real route and an obvious typo sibling
- that makes the non-workflow evidence materially stronger, because it is no longer just callback-shape permissiveness on `report`
- it also reduces the chance that `report` is a special case, since it matches the same auth-first public-edge behavior already seen on workflow families and on other protected namespaces

Architecture inference sharpened again:

- AML PROOF's protected-workspace edge appears to conflate route existence and login challenge behavior across reporting as well as workflow and account families
- the public edge is therefore likely applying auth gating before exact destination validation on multiple namespace types
- the shared login boundary is not only preserving arbitrary callback queries, it is also making valid and invalid protected paths look indistinguishable before authentication

### `account` also masks route existence behind the same login wrapper

After `account` already showed the same junk-query preservation behavior as the workflow trio and `report`, a valid-versus-typo control tested whether this family also hides route existence at the public edge.

Tested routes:

- `/account`
- `/en/account`
- `/accountx`
- `/en/accountx`

Observed public response behavior:

- likely real protected routes:
  - `/account` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Faccount`
    - `x-matched-path: /[locale]/login`
  - `/en/account` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Faccount`
    - `x-matched-path: /[locale]/login`
- obvious near-miss typo siblings:
  - `/accountx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Faccountx`
    - `x-matched-path: /[locale]/login`
  - `/en/accountx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Faccountx`
    - `x-matched-path: /[locale]/login`

Why this sharpens the broader finding:

- both tested non-workflow families, `account` and `report`, now reproduce the same two-part failure mode:
  - arbitrary query preservation on likely real routes
  - route-existence masking between likely real routes and obvious typo siblings
- this materially strengthens the case that the weakness is systemic across protected namespaces, not an artifact of one reporting route family
- the protected-workspace auth edge now looks consistent in the wrong way: it preserves callback candidates and masks route existence across workflow, governance/account, and reporting surfaces

Architecture inference improved again:

- AML PROOF likely applies one coarse auth-first routing policy across multiple protected namespace types before exact destination validation happens
- the repeated match on `/[locale]/login` across valid routes, typo siblings, and junk-query variants suggests a shared login-edge contract with insufficient route-registry enforcement
- the strongest current public inference is therefore a systemic protected-workspace route-governance weakness, not a set of isolated page-family regressions

### `oe_profile` also masks route existence behind the same login wrapper

A third non-workflow protected family, `oe_profile`, was tested with the same valid-versus-typo control to see whether the route-existence mask extends beyond `account` and `report`.

Tested routes:

- `/oe_profile`
- `/en/oe_profile`
- `/oe_profilex`
- `/en/oe_profilex`

Observed public response behavior:

- likely real protected routes:
  - `/oe_profile` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Foe_profile`
    - `x-matched-path: /[locale]/login`
  - `/en/oe_profile` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Foe_profile`
    - `x-matched-path: /[locale]/login`
- obvious near-miss typo siblings:
  - `/oe_profilex` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Foe_profilex`
    - `x-matched-path: /[locale]/login`
  - `/en/oe_profilex` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Foe_profilex`
    - `x-matched-path: /[locale]/login`

Why this matters:

- the same valid-versus-typo collapse now reproduces across three non-workflow families: `account`, `report`, and `oe_profile`
- this makes the route-existence mask look even less like a family-specific implementation mistake
- paired with the earlier workflow-family evidence, the protected-workspace edge now looks consistently auth-first across multiple namespace types

Architecture inference sharpened again:

- AML PROOF's protected-workspace route governance appears systemic across workflow, account/governance, reporting, and obliged-entity profile surfaces
- exact route existence still does not appear to be resolved at the public edge before the request is absorbed into the same localized login wrapper
- the strongest current public inference is a shared protected-route matcher that treats both real paths and obvious near-miss siblings as eligible login callback candidates until later validation, if any, occurs

### `oe_profile` also preserves irrelevant query state behind the same login wrapper

After `oe_profile` showed the same valid-versus-typo collapse as other protected families, the same query-shape control was repeated to see whether it also completes the same two-part failure mode.

Tested routes:

- `/oe_profile`
- `/en/oe_profile`
- `/oe_profile?junk=1&x=2`
- `/en/oe_profile?junk=1&x=2`

Observed public response behavior:

- clean protected routes:
  - `/oe_profile` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Foe_profile`
    - `x-matched-path: /[locale]/login`
  - `/en/oe_profile` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Foe_profile`
    - `x-matched-path: /[locale]/login`
- same route with irrelevant query state:
  - `/oe_profile?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Foe_profile%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`
  - `/en/oe_profile?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Foe_profile%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`

Why this matters:

- `oe_profile` now reproduces both halves of the same protected-route weakness already seen on `account` and `report`:
  - route-existence masking against obvious typo siblings
  - arbitrary query preservation on the likely real route
- that completes the same two-part failure mode across three tested non-workflow families
- with the earlier workflow-family evidence, the shared auth-first route-governance model now looks systemic across much of the protected workspace

Architecture inference sharpened again:

- AML PROOF appears to rely on a shared protected-route login wrapper that preserves callback candidates across multiple namespace families before exact route and query validation are enforced
- the repeated `x-matched-path: /[locale]/login` result across valid, typo, and junk-query variants suggests a generic auth-edge matcher rather than route-family-specific governance at the public boundary
- the strongest current public inference is therefore one systemic protected-workspace callback and route-existence policy weakness, not just repeated local bugs

### `organizations` also masks route existence behind the same login wrapper

A further non-workflow protected family, `organizations`, was tested with the same valid-versus-typo control to see whether the route-existence mask extends to a broad workspace noun as well.

Tested routes:

- `/organizations`
- `/en/organizations`
- `/organizationsx`
- `/en/organizationsx`

Observed public response behavior:

- likely real protected routes:
  - `/organizations` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Forganizations`
    - `x-matched-path: /[locale]/login`
  - `/en/organizations` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Forganizations`
    - `x-matched-path: /[locale]/login`
- obvious near-miss typo siblings:
  - `/organizationsx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Forganizationsx`
    - `x-matched-path: /[locale]/login`
  - `/en/organizationsx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Forganizationsx`
    - `x-matched-path: /[locale]/login`

Why this improves the inference:

- the same valid-versus-typo collapse now reaches another broad workspace family, not only workflow, reporting, account/governance, or obliged-entity-profile surfaces
- this reduces the chance that the earlier samples just happened to hit a few similarly implemented namespaces
- instead, the public edge increasingly looks like one generic protected-route login boundary that absorbs both real paths and obvious misses across much of the workspace

Architecture inference sharpened further:

- AML PROOF's protected-workspace route governance appears to be driven by a shared auth-first matcher over many namespace types, including broad collection nouns like `organizations`
- exact route existence still does not appear to be surfaced publicly before the request is converted into a localized login redirect with preserved callback state
- the strongest current public inference is a workspace-wide protected-route boundary that masks path validity at the public edge, rather than route-family-specific gating with clear miss behavior

### `organizations` also preserves junk query state inside login redirects

A follow-up control on the `organizations` family checked whether this broader workspace noun reproduces not only the valid-versus-typo collapse, but also the same junk-query preservation behavior already seen on `account`, `report`, and `oe_profile`.

Tested routes:

- `/organizations`
- `/en/organizations`
- `/organizations?junk=1&x=2`
- `/en/organizations?junk=1&x=2`

Observed public response behavior:

- clean protected routes:
  - `/organizations` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Forganizations`
    - `x-matched-path: /[locale]/login`
  - `/en/organizations` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Forganizations`
    - `x-matched-path: /[locale]/login`
- junk-query variants:
  - `/organizations?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Forganizations%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`
  - `/en/organizations?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Forganizations%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`

Why this matters:

- `organizations` now matches the same two-part failure mode already reproduced on `account`, `report`, and `oe_profile`
- this is stronger than just showing a typo collapse, because it means the login boundary is not only masking route existence but also endorsing irrelevant query state as if it were valid post-login continuation context
- the repeated pattern across several namespace types now looks less like a narrow router quirk and more like a shared callback-preservation contract applied broadly across protected workspace families

Architecture inference sharpened further:

- AML PROOF likely has one generic auth-first redirect layer that accepts protected-looking route families and preserves their raw query payload into `callbackUrl`
- route validation and query-shape validation both appear to happen too late, or not at all, before the redirect target is packaged into the localized login route
- the public edge still does not show convincing evidence of family-specific callback allowlisting for governance, reporting, obliged-entity, or organization namespaces

### `organizations/extra` suggests namespace-prefix matching, not exact route validation

A stricter control on the `organizations` family tested whether obviously unsupported deeper subpaths are rejected before login redirection, or whether they are still preserved as plausible continuation targets.

Tested routes:

- `/organizations/extra`
- `/en/organizations/extra`
- `/organizations/extra?junk=1&x=2`
- `/en/organizations/extra?junk=1&x=2`

Observed public response behavior:

- unsupported extra-subpath variants:
  - `/organizations/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Forganizations%2Fextra`
    - `x-matched-path: /[locale]/login`
  - `/en/organizations/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Forganizations%2Fextra`
    - `x-matched-path: /[locale]/login`
- unsupported extra-subpath plus junk-query variants:
  - `/organizations/extra?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Forganizations%2Fextra%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`
  - `/en/organizations/extra?junk=1&x=2` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Forganizations%2Fextra%3Fjunk%3D1%26x%3D2`
    - `x-matched-path: /[locale]/login`

Why this matters:

- this is stronger than the earlier typo and junk-query checks, because the path still looks namespace-shaped rather than merely misspelled
- preserving `/organizations/extra` as a login `callbackUrl` makes the public behavior look less like a registry of exact protected routes and more like a coarse matcher that accepts the `organizations` namespace prefix
- preserving the appended junk query on top of the extra subpath makes the callback validation look even looser: both route shape and query shape appear to be accepted before any visible path-specific validation

Architecture inference sharpened further:

- AML PROOF's protected-route gate likely matches broad workspace prefixes or families, then wraps the raw requested path into a localized login redirect
- exact route validation, if it exists, is likely deferred until after authentication or handled deeper inside the app, rather than at the public edge
- the public behavior is now consistent with a shared auth-first namespace matcher across several protected families, not with an exact allowlist of supported post-login destinations

### `clients` extends the same auth-first namespace behavior into a core case-management noun

A broader comparison on `clients` tested whether the same protected-route behavior seen on `account`, `report`, `oe_profile`, and `organizations` also appears on a core case-management family.

Tested routes:

- `/clients`
- `/en/clients`
- `/clientsx`
- `/en/clientsx`
- `/clients/extra`
- `/en/clients/extra`

Observed public response behavior:

- clean noun routes:
  - `/clients` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fclients`
    - `x-matched-path: /[locale]/login`
  - `/en/clients` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fclients`
    - `x-matched-path: /[locale]/login`
- obvious typo siblings:
  - `/clientsx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fclientsx`
    - `x-matched-path: /[locale]/login`
  - `/en/clientsx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fclientsx`
    - `x-matched-path: /[locale]/login`
- unsupported deeper subpaths:
  - `/clients/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fclients%2Fextra`
    - `x-matched-path: /[locale]/login`
  - `/en/clients/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fclients%2Fextra`
    - `x-matched-path: /[locale]/login`

Why this matters:

- this is no longer just a reporting, account, organization, or profile-family pattern
- `clients` is a core domain noun for an AML case workspace, so seeing the same clean, typo, and extra-subpath collapse here strongly suggests the public edge is handling protected families generically
- the combination of clean noun acceptance, typo acceptance, and extra-subpath acceptance makes exact public route validation look even less likely at the auth boundary

Architecture inference sharpened further:

- AML PROOF likely applies one shared auth-first namespace matcher across a growing set of core workspace nouns, including case-management families such as `clients`
- the matcher appears to accept both exact-looking nouns and merely namespace-shaped continuations before redirecting to localized login
- exact route existence and path-shape validation are increasingly likely to be deferred until deeper application layers, if they happen at all before post-login handling

### `cases` extends the same auth-first namespace behavior into the core AML workflow noun

A further comparison on `cases` tested whether the same protected-route behavior seen on `account`, `report`, `oe_profile`, `organizations`, and `clients` also appears on the most obvious case-workflow family.

Tested routes:

- `/cases`
- `/en/cases`
- `/casesx`
- `/en/casesx`
- `/cases/extra`
- `/en/cases/extra`

Observed public response behavior:

- clean noun routes:
  - `/cases` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fcases`
    - `x-matched-path: /[locale]/login`
  - `/en/cases` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fcases`
    - `x-matched-path: /[locale]/login`
- obvious typo siblings:
  - `/casesx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fcasesx`
    - `x-matched-path: /[locale]/login`
  - `/en/casesx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fcasesx`
    - `x-matched-path: /[locale]/login`
- unsupported deeper subpaths:
  - `/cases/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fcases%2Fextra`
    - `x-matched-path: /[locale]/login`
  - `/en/cases/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fcases%2Fextra`
    - `x-matched-path: /[locale]/login`

Why this matters:

- `cases` is one of the most central nouns in an AML workflow product, so matching the same clean, typo, and extra-subpath collapse here makes the shared protected-route behavior look deeply structural
- the pattern is now reproduced across governance, reporting, obliged-entity, organization, client, and case-family nouns
- this makes it harder to explain the behavior as a few isolated route-family mistakes and easier to explain it as a workspace-wide auth-first namespace contract

Architecture inference sharpened further:

- AML PROOF likely has one generic protected-family matcher spanning much of the authenticated workspace, including core workflow nouns like `cases` and `clients`
- that matcher appears to treat exact-looking nouns, typo variants, and namespace-shaped deeper paths similarly at the public edge, differing mainly in the `callbackUrl` string it preserves
- exact destination validation appears increasingly likely to be deferred until later app layers instead of being enforced before login redirect construction

### `documents` extends the same auth-first namespace behavior into evidence-handling routes

A further comparison on `documents` tested whether the same protected-route behavior seen on `account`, `report`, `oe_profile`, `organizations`, `clients`, and `cases` also appears on an evidence/document workflow family.

Tested routes:

- `/documents`
- `/en/documents`
- `/documentsx`
- `/en/documentsx`
- `/documents/extra`
- `/en/documents/extra`

Observed public response behavior:

- clean noun routes:
  - `/documents` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments`
    - `x-matched-path: /[locale]/login`
  - `/en/documents` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments`
    - `x-matched-path: /[locale]/login`
- obvious typo siblings:
  - `/documentsx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fdocumentsx`
    - `x-matched-path: /[locale]/login`
  - `/en/documentsx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocumentsx`
    - `x-matched-path: /[locale]/login`
- unsupported deeper subpaths:
  - `/documents/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fdocuments%2Fextra`
    - `x-matched-path: /[locale]/login`
  - `/en/documents/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fdocuments%2Fextra`
    - `x-matched-path: /[locale]/login`

Why this matters:

- the pattern now reaches evidence-handling nomenclature too, not only governance, profile, organization, client, and case-family nouns
- `documents` is particularly relevant because document capture and evidence retention are core AML workflows, so this makes the namespace-level matcher inference even more product-wide
- the repeated clean, typo, and extra-subpath collapse across several business domains now looks strongly like one shared protected-workspace contract rather than family-specific routing logic

Architecture inference sharpened further:

- AML PROOF likely uses one coarse auth-first protected-family matcher across much of the workspace domain model, including evidence-handling families like `documents`
- the public edge appears to classify broad workspace-shaped nouns as login-worthy destinations before exact route validation
- any deeper validation of real leaf routes looks increasingly deferred to later application layers, after the localized login redirect is already constructed

### `monitoring` extends the same auth-first namespace behavior into a publicly described core workflow step

A further comparison on `monitoring` tested whether the same protected-route behavior seen on `account`, `report`, `oe_profile`, `organizations`, `clients`, `cases`, and `documents` also appears on one of AML PROOF's own publicly described workflow stages.

Tested routes:

- `/monitoring`
- `/en/monitoring`
- `/monitoringx`
- `/en/monitoringx`
- `/monitoring/extra`
- `/en/monitoring/extra`

Observed public response behavior:

- clean noun routes:
  - `/monitoring` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring`
    - `x-matched-path: /[locale]/login`
  - `/en/monitoring` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring`
    - `x-matched-path: /[locale]/login`
- obvious typo siblings:
  - `/monitoringx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoringx`
    - `x-matched-path: /[locale]/login`
  - `/en/monitoringx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoringx`
    - `x-matched-path: /[locale]/login`
- unsupported deeper subpaths:
  - `/monitoring/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fmonitoring%2Fextra`
    - `x-matched-path: /[locale]/login`
  - `/en/monitoring/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fmonitoring%2Fextra`
    - `x-matched-path: /[locale]/login`

Why this matters:

- `monitoring` is not just another generic workspace noun, it is one of AML PROOF's publicly marketed workflow steps
- seeing the same clean, typo, and extra-subpath collapse here makes the shared protected-route matcher inference stronger than if it only appeared on generic resource nouns
- the pattern now reaches governance, reporting, obliged-entity, organization, client, case, document, and monitoring workflow families

Architecture inference sharpened further:

- AML PROOF likely applies one product-wide auth-first protected-family matcher across both resource nouns and publicly defined workflow-stage nouns
- the public edge appears to treat a wide range of workspace-shaped destinations as login-worthy before exact destination validation
- this makes the current best inference a shared route-governance contract at the auth boundary, not a set of independently validated protected routes

### `verification` extends the same auth-first namespace behavior into another publicly described core workflow step

A further comparison on `verification` tested whether the same protected-route behavior seen on `account`, `report`, `oe_profile`, `organizations`, `clients`, `cases`, `documents`, and `monitoring` also appears on AML PROOF's client-verification stage.

Tested routes:

- `/verification`
- `/en/verification`
- `/verificationx`
- `/en/verificationx`
- `/verification/extra`
- `/en/verification/extra`

Observed public response behavior:

- clean noun routes:
  - `/verification` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fverification`
    - `x-matched-path: /[locale]/login`
  - `/en/verification` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fverification`
    - `x-matched-path: /[locale]/login`
- obvious typo siblings:
  - `/verificationx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fverificationx`
    - `x-matched-path: /[locale]/login`
  - `/en/verificationx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fverificationx`
    - `x-matched-path: /[locale]/login`
- unsupported deeper subpaths:
  - `/verification/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fverification%2Fextra`
    - `x-matched-path: /[locale]/login`
  - `/en/verification/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fverification%2Fextra`
    - `x-matched-path: /[locale]/login`

Why this matters:

- `verification` is another of AML PROOF's publicly described workflow stages, so this is again stronger than a generic workspace-noun test
- the same clean, typo, and extra-subpath collapse now covers both publicly described downstream workflow steps, `verification` and `monitoring`
- this makes the product-wide auth-first protected-family matcher inference harder to dismiss as a resource-router quirk

Architecture inference sharpened further:

- AML PROOF likely applies one shared route-governance contract across protected resource nouns and workflow-stage nouns alike
- the public edge appears to accept a wide set of workspace-shaped destinations as valid login continuations before leaf-route validation
- the strongest current public inference is now a broad protected-workspace matcher that treats product-domain nouns and named workflow steps similarly at the auth boundary

### `assessment` completes the same auth-first namespace pattern across AML PROOF's full public four-step workflow vocabulary

A further comparison on `assessment` tested whether the same protected-route behavior seen on `verification` and `monitoring` also appears on the remaining named workflow step from AML PROOF's public four-step flow.

Tested routes:

- `/assessment`
- `/en/assessment`
- `/assessmentx`
- `/en/assessmentx`
- `/assessment/extra`
- `/en/assessment/extra`

Observed public response behavior:

- clean noun routes:
  - `/assessment` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fassessment`
    - `x-matched-path: /[locale]/login`
  - `/en/assessment` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fassessment`
    - `x-matched-path: /[locale]/login`
- obvious typo siblings:
  - `/assessmentx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fassessmentx`
    - `x-matched-path: /[locale]/login`
  - `/en/assessmentx` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fassessmentx`
    - `x-matched-path: /[locale]/login`
- unsupported deeper subpaths:
  - `/assessment/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fassessment%2Fextra`
    - `x-matched-path: /[locale]/login`
  - `/en/assessment/extra` -> `200 https://amlproof.ai/cs/login?callbackUrl=%2Fen%2Fassessment%2Fextra`
    - `x-matched-path: /[locale]/login`

Why this matters:

- `assessment`, `verification`, and `monitoring` are all publicly described workflow-stage nouns in AML PROOF's own product narrative
- seeing the same clean, typo, and extra-subpath collapse across that workflow vocabulary makes the auth-first route-governance pattern look product-structural rather than incidental
- together with prior results on `oe_profile`, `organizations`, `clients`, `cases`, `documents`, `account`, and `report`, the evidence now points to a broad protected-workspace matcher that spans both resource nouns and the named workflow model itself

Architecture inference sharpened further:

- AML PROOF likely uses one shared protected-route matcher that treats most workspace-shaped nouns and workflow stages as login-worthy destinations before exact route validation
- the public edge appears to preserve route strings for both core resources and named workflow steps in the same uniform way, suggesting one common auth-boundary policy instead of family-specific route registries
- current public evidence now supports a stronger inference: much of the authenticated product surface is probably governed by coarse family or namespace matching first, with exact destination validation deferred to later app layers

### Public English trust/contact pages expose placeholder example contact data in shipped HTML

A trust-signal pass on the English public pages found that AML PROOF is shipping example contact and identity placeholders directly in publicly accessible page HTML, including trust and contact surfaces where regulated buyers expect especially careful presentation.

Confirmed public examples from `https://amlproof.ai/en/data_processing` and `https://amlproof.ai/en/contact` include:

- `client@example.com`
- `contact@company.com`
- `john.smith@example.com`
- `john.smith@company.com`
- `+420 123 456 789`
- `+1 234 567 890`

Observed public contexts include strings such as:

- `emailPlaceholder":"client@example.com"`
- `emailPhonePlaceholder":"contact@company.com or +420 123 456 789"`
- `emailPlaceholder":"john.smith@example.com"`
- `emailPlaceholder":"john.smith@company.com"`
- `phonePlaceholder":"+420 123 456 789"`
- `phonePlaceholder":"+1 234 567 890"`

Why this matters:

- these are not just harmless internal implementation details, because they are present in publicly shipped HTML on trust/contact pages
- regulated buyers reading data-processing and contact pages expect real operator hygiene, not visible example identities and placeholder phone numbers mixed into the public payload
- it weakens trust twice: first by making the public surface feel template-like, and second by suggesting the shipping page bundle is carrying more generic form/example state than the route actually needs

Why this sharpens the architecture inference:

- AML PROOF appears to ship broad, reusable form-copy or component payloads into public pages rather than tightly scoping route payloads to the minimal trust-surface content needed
- this is consistent with earlier evidence of shared metadata/config layers leaking unintended values, such as non-production alternate hosts
- together, these findings suggest a broader public-surface discipline problem: generic shared layers are convenient, but they are being allowed to leak placeholder-like or environment-specific data into production trust pages

Why this is a real product/UX bug:

- a compliance vendor's public trust pages should not look seeded with dummy people, dummy companies, and demo phone numbers
- even when these strings are merely placeholders inside forms or hidden payloads, their presence in shipped HTML makes the product feel less production-hardened
- on a data-processing page especially, visible example identities undercut the seriousness of the operator's governance message

Follow-up comparison now shows this is systemic across the English trust surface rather than isolated to contact-oriented pages.

Confirmed public pages carrying the same placeholder/example strings:

- `/en`
- `/en/about_us`
- `/en/security_overview`
- `/en/risk_methodology`
- `/en/contact`
- `/en/data_processing`

Across all six tested pages, the shipped HTML still contains the same example bundle:

- `client@example.com`
- `contact@company.com`
- `john.smith@example.com`
- `john.smith@company.com`
- `+420 123 456 789`
- `+1 234 567 890`

Why this sharpens the architecture inference further:

- this does not look like one page accidentally embedding a contact form; it looks like a shared public-page payload or shared component state being shipped broadly across the trust surface
- the homepage, about page, security page, methodology page, contact page, and data-processing page all inheriting the same example identities suggests weak route-level payload isolation in the public Next.js layer
- that fits the broader teardown pattern: AML PROOF appears to rely on powerful shared public layers, but those layers are leaking more generic state than each route should expose

Why this matters competitively:

- a stronger competitor should treat trust pages as a narrow, carefully scoped payload family, not as a broad shared bundle that drags onboarding/example state into every public route
- this is not just cleanup polish, because tight payload boundaries improve trust, reduce accidental leakage, and make public pages easier to reason about during release review

The leak now extends into the English legal surface too.

Confirmed public legal pages carrying the same placeholder/example bundle:

- `/en/terms`
- `/en/privacy_policy`
- `/en/disclaimer`

Across all three tested legal pages, the shipped HTML still contains:

- `client@example.com`
- `contact@company.com`
- `john.smith@example.com`
- `john.smith@company.com`
- `+420 123 456 789`
- `+1 234 567 890`

Why this sharpens the finding again:

- this is no longer just a trust-page or contact-page payload leak, it reaches the actual contractual/legal pages too
- AML PROOF's public page layer appears to be shipping one broad reusable payload across homepage, methodology, security, contact, data-processing, and legal documents rather than isolating route-family concerns cleanly
- because those same legal pages already have locale-integrity problems, the placeholder-data leak compounds the impression that contractual pages are not being treated as a specially hardened public surface

Why this matters:

- legal pages are where buyers check terms, privacy posture, and counterparty seriousness, so demo-looking example identities on those pages are especially credibility-damaging
- for a compliance vendor, letting contractual pages inherit generic onboarding/example payload state is a concrete governance and product-quality defect, not merely a front-end cleanliness issue

A follow-up asset comparison strengthens the architecture inference behind this leak.

Public `_next` asset comparison across representative English page families:

- `/en` -> 23 `_next` JS/CSS assets referenced
- `/en/security_overview` -> 22 `_next` assets referenced
- `/en/contact` -> 22 `_next` assets referenced
- `/en/terms` -> 22 `_next` assets referenced
- shared across all four pages: 21 identical `_next` assets

Observed route-specific deltas were tiny:

- homepage unique assets: 2
- security page unique assets: 1
- contact page unique assets: 1
- terms page unique assets: 1

Why this sharpens the architecture inference:

- the homepage, trust page, contact page, and legal page are all riding on almost the same public Next.js asset/runtime footprint
- that does not prove identical rendered payloads, but it strongly supports the idea that AML PROOF is using one broad shared public runtime layer with only thin route-specific additions
- taken together with the repeated placeholder/example bundle across all of those pages, the public evidence now fits a model where route-family isolation is weak: most public pages share nearly the same runtime shell, and that shell appears to drag generic example state into places where it does not belong
- this also helps explain why trust and legal defects feel clustered rather than isolated. If the public surface is heavily shared, one weakly scoped component set can contaminate many route families at once

A second comparison across a different route-family mix reproduces the same pattern.

Public `_next` asset comparison across another English page set:

- `/en/howitworks` -> 22 `_next` assets referenced
- `/en/about_us` -> 22 `_next` assets referenced
- `/en/privacy_policy` -> 22 `_next` assets referenced
- `/en/contact` -> 22 `_next` assets referenced
- shared across all four pages: 21 identical `_next` assets

Observed route-specific deltas again stayed minimal:

- how-it-works unique assets: 1
- about unique assets: 1
- privacy-policy unique assets: 1
- contact unique assets: 1

Why this matters:

- the same near-identical-shell pattern now holds across product explainer, company/about, legal/privacy, and contact pages, not just the earlier homepage/security/legal sample
- that repetition makes the shared public runtime shell look broad and intentional rather than accidental
- combined with the placeholder/example bundle leaking across the same families, the stronger current inference is that AML PROOF has very thin route-level differentiation on top of one common public page shell

### English trust pages still leak Czech footer and legal-shell navigation chrome

A fresh public UX pass shows that AML PROOF's English trust surface still leaks Czech footer/legal-shell navigation even on pages whose main route and general presentation are English.

Confirmed public evidence:

- `https://amlproof.ai/en/privacy_policy`
  - still contains Czech section chrome `Obsah dokumentu`
  - still contains Czech footer/legal navigation link text `Právní rámec AML PROOF`
- `https://amlproof.ai/en/disclaimer`
  - still contains Czech footer/legal navigation link text `Právní rámec AML PROOF`
- `https://amlproof.ai/en/contact`
  - still contains Czech footer/legal navigation link text `Právní rámec AML PROOF`
- `https://amlproof.ai/en/security_overview`
  - still contains Czech footer/legal navigation link text `Právní rámec AML PROOF`

Representative public snippets:

- privacy policy sidebar:
  - `<h3 ...>Obsah dokumentu</h3>`
- repeated footer/legal link cluster on multiple English pages:
  - `href="/pravni-ramec">Právní rámec AML PROOF</a>`
  - `href="/povinnosti-po">Povinnosti povinných osob</a>`

Why this matters:

- this is a real buyer-facing UX defect, not just metadata mismatch or hidden payload leakage
- even where the main page body is partly or mostly English, the surrounding navigation/legal shell still tells English-speaking evaluators that localization is incomplete and not carefully governed
- footer/legal chrome is especially important on trust and legal pages, because users rely on those links to evaluate policy, governance, and operator seriousness

Why this sharpens the architecture inference:

- AML PROOF's English pages appear to share footer and legal-shell components whose locale handling is weaker than the top-level route locale contract
- that fits the broader teardown pattern of thin route differentiation on top of broad shared public layers
- it also explains why some English pages can look superficially fixed while still feeling operationally inconsistent in the details: shared shell components are likely not fully bound to the resolved route locale

## Improvement hypotheses for an original competitor

- Stronger explainability for every risk decision, rule hit, override, and generated report.
- Cleaner separation between marketing/legal education content and operational AML workspace.
- One explicit locale contract shared by metadata, page content, cookie selection, and route generation, instead of route-family-specific fallback behavior.
- Clear evidence chains for adverse-media results, with stored source snapshots and confidence labels.
- Operator-grade auditability around who changed risk, when, and why.
- Better “why this client is risky” narratives, not just a score.
- Jurisdiction modularity beyond Czech-first AML assumptions.
- One consistent default-locale policy for root URLs, so root-route canonicals cannot drift page by page.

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
