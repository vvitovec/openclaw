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

- page locale in URL, rendered copy, `html lang`, canonical, and `hreflang` must match, especially on legal pages where metadata-language mismatch becomes a contractual trust failure
- each localized route must have its own content completeness check before release
- fallback to default locale is allowed only when visibly declared and never with contradictory English SEO metadata
- automated QA should diff locale variants and fail deployment when an English route serves Czech body copy, Czech legal/navigation chrome, or sets the wrong locale cookie
- root-path behavior must also be explicit: either root is a stable default locale everywhere or it is a neutral selector, but it cannot serve one locale while canonicalizing to another on a page-by-page basis
- for locale-aware marketing pages, root behavior must also be deterministic across request hints: `Accept-Language` and locale cookies may influence a one-time redirect decision, but they must not create two materially different root outcomes with conflicting canonicals
- if root stays renderable instead of redirecting, its canonical must align with the rendered locale, not with some other route-family default
- trust-route families need explicit root-vs-explicit-locale tests, because it is possible for the root terms, privacy-policy, disclaimer, data-processing, contact, security-overview, or about-us page to be Czech while canonicalizing to English and for the English page to still render the wrong legal/body language or chrome
Why this matters:

- compliance buyers evaluate trust on methodology, security, and legal pages first
- contradictory localization weakens credibility with regulators, partners, and search traffic
- unstable root canonical policy makes the site feel operationally sloppy even when individual locale pages exist
- bifurcated root behavior is worse than a simple redirect because the same public URL can present different crawl and user outcomes
- untranslated legal pages are especially damaging, because they break contractual clarity and legal-entity comprehension at the exact moment a buyer is trying to verify terms
- even partially untranslated legal chrome makes the trust surface feel operationally sloppy, because buyers notice mixed-language navigation and headings immediately
- metadata-level false certainty is worse: if title, canonical, and `html lang` all say English while the legal text is Czech, both humans and search systems are being told the page is more localized than it really is
- this is cheap to prevent with route tests and expensive to discover after launch

### Metadata hygiene as a trust requirement

For production pages, metadata generation must use only the active public domain set for the current environment.

Rules:

- never emit `localhost`, `*.localhost`, preview-only hosts, or retired domains in canonicals or `hreflang` alternates
- centralize public-origin config and fail builds when multiple unrelated hostnames appear in production metadata
- provide a metadata snapshot test over all trust-critical routes so legal, security, and methodology pages cannot ship with polluted alternates
- expose one clear canonical domain per brand/product to avoid confusing buyers, auditors, and search engines
- generate sitemap and runtime metadata from the same allowlisted public-origin source so they cannot silently diverge
- validate sitemap entries against live route resolution so missing commercial/legal pages cannot stay listed while returning branded 404s
- validate all promoted acquisition pages, including robots-allowlisted SEO landing pages, against live route resolution before release

Why this is a better choice:

- trust pages are where operator diligence is judged first
- metadata leakage is a small engineering mistake with outsized credibility cost
- this is easy to prevent with a deployment-time allowlist and route snapshot tests

### Public trust pages must not ship placeholder or demo contact data

Do not let trust pages leak example identities, example inboxes, or fake phone numbers into production HTML.

Design rule:

- security, legal, privacy, and contact pages should ship only route-relevant content and real operator contact data
- contractual routes like terms, privacy policy, and disclaimer should be treated as a hardened subfamily of the trust surface, with stricter payload-minimization and placeholder-scanning than ordinary marketing pages
- placeholder strings such as `client@example.com`, `john.smith@example.com`, `contact@company.com`, or demo phone numbers must be removed from production trust-page payloads entirely
- reusable public-page components should support environment-safe empty states instead of embedding demo-looking values in shipped bundles
- route payloads for trust pages should be minimal and route-scoped, so a homepage, about page, security page, methodology page, or data-processing page cannot all inherit the same generic onboarding or form-placeholder state they do not need to render
- trust-page bundles should be split by route family and checked for cross-route placeholder bleed, so example contact data cannot silently propagate from one reusable component set into the whole public trust surface
- release QA should compare representative asset/runtime footprints across marketing, trust, contact, and legal pages and flag when route families that should be distinct are effectively shipping one near-identical public shell with only tiny per-route deltas
- that comparison should be repeated across more than one representative page set, so a broad shared-shell problem cannot hide behind one convenient sample while still affecting about, privacy, explainer, and contact families
- QA should scan shipped HTML and server-rendered payloads for placeholder patterns like `example.com`, fake phone formats, and generic company-name stubs before release
- if a page needs example content for documentation or templates, mark it explicitly as example content in a separate docs context, not in the live trust surface

Why this matters:

- compliance buyers inspect trust pages for operational seriousness, and demo-looking contact data makes the product feel templated or unfinished
- placeholder leakage is a governance bug as much as a cosmetic bug, because it shows weak control over what generic shared content reaches production HTML
- public trust pages should reduce diligence friction, not create new questions about what else was shipped carelessly

### Legal-operator identity as a first-class trust surface

Do not make buyers guess which legal entity stands behind the product.

Design rule:

- every trust page cluster, especially security, data processing, contact, and legal pages, should expose the exact operating legal entity
- publish the registered company name, registration number, tax/VAT identifier where relevant, full registered address, and an explicit compliance or legal contact path
- structured data should use the real legal entity name, not only the product brand, while still linking the product brand clearly
- if the product brand differs from the operating company, show both and explain the relationship plainly
- the same operator identity must stay consistent across page copy, footer, schema markup, contracts, and support contact points
- that shared operator identity object must also be complete enough for diligence, not just consistent, so a thin brand-level schema cannot be reused across trust pages as a substitute for real legal disclosure
- trust-page QA should fail if operator identity fields are partial, placeholder-like, or inconsistent across routes

Why this matters:

- compliance buyers often need to verify the processor/controller or contractual counterparty before deeper evaluation
- brand-only identity is weak in regulated software, especially when the product handles verification, screening, and reporting-adjacent workflows
- operator identity consistency is as important as security copy, because procurement and compliance teams read both as signals of governance quality
- consistency alone is not enough: a reusable trust-page schema that repeats only brand-level identity across contact, security, and data-processing pages still fails the diligence bar
- even a large legal/trust route footprint is not sufficient if privacy, terms, disclaimer, and contact pages still leave the operating entity hard to verify

## Suggested architecture direction

- Next.js frontend if speed matters, but keep app and marketing clearly separated.
- Structured domain model for organizations, cases, clients, screenings, documents, findings, and reports.
- Rule engine for AML risk factors plus explicit override log.
- Background jobs for monitoring and re-screening.
- Strong artifact storage and immutable audit trail.
- Pluggable provider layer for sanctions, PEP, adverse media, OCR, and document validation.
- One shared locale contract for all public routes so canonicals, `hreflang`, page copy, cookies, and route params resolve from the same source of truth.
- One shared trust-surface contract for legal pages so operator identity, policy ownership, and contact paths are complete everywhere, not just cross-linked.

## Additional better design choice from current inference

### Unify metadata and content ownership per route

Avoid the likely AML PROOF split where one shared metadata layer can say "English" while a separate route content source quietly falls back to Czech.

Design rule:

- every public route should resolve locale once at the route boundary
- that resolved locale should drive metadata, content lookup, cookie state, analytics labels, and canonical selection together
- legal-document body sources must be bound to the same resolved locale contract as routing and cookies, so an English route cannot successfully negotiate `NEXT_LOCALE=en` while still rendering a Czech contract body
- if localized content is missing, fail the build for trust-critical pages instead of silently serving a different language under an English URL
- define root-route policy once, in code, and snapshot-test it across all public page families
- verify not just redirect-vs-render behavior but also canonical alignment, because different page families can accidentally inherit different canonical defaults under the same locale-gating layer
- keep a simple route matrix test that snapshots `{url, canonical, hreflang set, html lang, locale cookie, visible heading}` for each locale/page pair
- for legal documents, extend that matrix to include a body-language sanity check, not just headings, because terms/privacy pages can have correct wrappers while the contractual text itself comes from the wrong locale source
- include both root legal URLs and explicit locale URLs in that check, because a product can appear fine on `/en/...` while still canonicalizing Czech root legal pages to English
- shared trust-page chrome should be validated separately from body text, because pages like disclaimer, data-processing, contact, security-overview, or about-us may keep mostly English bodies while still leaking Czech navigation/legal-shell elements
- footer and policy-link clusters need their own locale QA too, because a page can have an English body while the surrounding trust shell still exposes Czech legal-navigation labels like `Právní rámec` or `Povinnosti povinných osob`
- run that matrix on first-load uncookied requests as well as explicit locale-entry requests so root-path behavior cannot look correct only after prior locale selection
- include hostile locale permutations in QA, such as explicit `/en/...` paths with `Accept-Language: cs` or `NEXT_LOCALE=cs`, and require the URL locale to win deterministically
- include status, legal, and operational public pages in the same route matrix so side-routes cannot bypass trust-surface QA

Why this is better:

- it removes ambiguous ownership between layout helpers and page-specific content modules
- it prevents partial localization failures from shipping as credibility bugs
- it specifically prevents the nastier failure mode where routing, canonical, and locale cookie all look correct while the legal document body comes from the wrong language source
- it gives product and compliance teams a small, inspectable trust-surface QA artifact before release

### Treat status and trust pages as one public surface

Do not let status or incident pages evolve as a separate, lightly governed microsurface.

Design rule:

- status pages should use the same canonical-domain allowlist, locale policy, and metadata QA as the rest of the site
- if status uses a separate implementation, it still must pass the same trust-surface checks as security, methodology, and legal pages
- localized status URLs must remain public if the root status page is public; do not let `/status` be public while `/en/status` or `/cs/status` silently become auth-gated
- status route ownership must be snapshot-tested at the conceptual-page level, not only per literal path, so root and localized variants of the same status surface cannot diverge into different auth classes
- route-governance tests should also compare each conceptual page family against the product’s normal public ownership pattern, so one surface cannot quietly drift into a different auth class while similar trust pages remain public
- visible language, `html lang`, canonical, and locale route must stay aligned on status pages too, because trust pages are where inconsistencies feel most alarming
- keep one public-page inventory owned by product/engineering so no route family becomes invisible to release review
- require one route-registry contract for public pages, so a route cannot be considered public in metadata or marketing config while its localized variant is handled by auth middleware

Why this is better:

- buyers judge reliability from both the product site and the incident/status experience
- separate operational pages often drift first because they are treated as infra rather than product
- status pages with mixed public/auth behavior or mismatched language signals create exactly the kind of trust wobble people notice during incidents
- one unified public-surface standard is simpler than remembering exceptions
- a route-registry contract prevents the exact split where public, localized, and auth-owned variants of the same conceptual page behave like different products
- operational pages should also define whether root-only access is intentional; if a page is truly root-only, localized variants must fail as public misses, not fall into login middleware
- when most trust pages already normalize root + `/en/...` as public and `/cs/...` back to root, any conceptual page that deviates from that pattern should trigger release-blocking review rather than shipping as a one-off exception
- define explicit ownership buckets for conceptual public pages, for example live public, branded not-found, and off-path/auth-owned, then assert that every locale-prefixed variant of a conceptual page stays in the expected bucket

### Give bridge routes their own product contract

Do not blur invitation, secure-link, or external-recipient pages into either the marketing router or the authenticated workspace router.

Design rule:

- define a dedicated route family for bridge flows such as secure client links, document handoff, and training access
- bridge routes should be public by design when accessed with a valid tokenized link, but they should not inherit homepage titles, newsletter metadata, or generic marketing alternates
- bridge routes need their own trust-focused metadata, locale handling, and error states
- localized bridge paths must resolve directly instead of bouncing between root and locale variants
- robots rules, route registry, and auth middleware should classify bridge routes explicitly so they are neither treated as crawlable marketing pages nor as generic login-gated workspace pages
- invalid or expired bridge links should fail with deliberate, user-readable states, not with homepage-like fallbacks
- define explicit route states for external-user workflows, for example secure-link validation, verification in progress, verification complete, link expired, link invalid, and training unavailable
- never let a route-shaped workflow page fall back to a generic homepage or newsletter shell when the route-specific implementation is missing
- require server-side state binding for bridge-route success and completion pages, so a direct visit without valid workflow context cannot render a misleading success message like "verification complete"
- validation routes should resolve immediately into one of a small number of explicit states, for example validating, invalid link, expired link, already used, or proceed, rather than sitting on a generic indefinite validation shell
- malformed, irrelevant, or missing bridge-route parameters must fail closed into explicit invalid-context states; they must never render the same UI as a valid validation or completion route
- locale-normalization redirects for bridge routes must validate or clear unsafe workflow parameters instead of preserving malformed-looking context into the final render path
- public bridge pages should ship a minimal external-recipient bundle, not a broad operator-workspace translation or state payload
- app-router streamed payloads for bridge pages must be route-family-scoped too; do not stream unrelated trust, educational, or workspace copy into external-recipient flows
- bridge routes should not depend on hydration to discover whether the link is invalid, expired, already used, or complete; that decision should be made at the server-rendered route boundary whenever possible
- the first server-rendered bridge state must already be a validated route state, not a generic shell that relies on hydration to reveal invalid, expired, or already-used outcomes later
- bridge pages should also avoid global marketing metadata and generic route-family chunk payloads when the first render is supposed to represent a transactional state, because a token-aware flow should not arrive as a mostly generic shell
- external-recipient bridge pages should not inherit generic marketing structured data, homepage titles, or other cross-site payload noise unrelated to the active workflow
- route families such as marketing pages, bridge flows, training flows, and authenticated workspace pages should have explicit payload boundaries so a placeholder route cannot silently ship another route family's states, copy, or components
- query-aware streamed route state should not be allowed to degrade into generic first-render behavior; if the server stream already knows the raw workflow query, the route contract should require it to choose a deliberate state or fail closed
- ordinary marketing, legal, and methodology pages should ship only the payload needed for their own route family, not bridge-state, account/billing, or workflow-recovery vocabulary from unrelated public flows
- route-family payload boundaries must apply across the entire public surface, not only bridge pages, because trust pages should not inherit completion-state or onboarding vocabulary from secure-link flows
- public not-found, status, and other special operational surfaces should also have deliberately scoped payload contracts instead of accidentally inheriting the main live-page runtime
- arbitrary unknown public URLs must resolve through a real not-found contract, never through a login fallback or homepage-like catch-all that returns `200`
- special public path families such as status, login entry, and other operational surfaces must also have explicit typo and route-miss tests, because these side-paths are where hidden catch-alls often bypass normal not-found handling
- protected workspace route families must also fail as true misses when the path is wrong; auth middleware must not absorb near-miss URLs into a generic login success path
- route existence must be resolved before auth challenge behavior, so the system never uses login as a substitute for not-found handling inside protected namespaces
- login redirect preservation must be registry-backed too: only real supported routes may become `callbackUrl` targets, while protected typos and retired paths must fail into protected-not-found states instead of being treated as valid post-login destinations
- valid protected routes and obvious typo siblings must also diverge observably at the public edge, so pairs like `/account` vs `/accountx`, `/report` vs `/reportx`, `/oe_profile` vs `/oe_profilex`, and `/organizations` vs `/organizationsx` cannot all collapse into the same indistinguishable login wrapper
- protected callback preservation should also be family-aware and allowlisted, so billing, reporting, governance, and case-workflow namespaces cannot all inherit one coarse matcher that blindly preserves arbitrary path strings inside the same login redirect
- generic app nouns must not implicitly count as valid protected destinations just because they look workspace-like; names such as `organizations`, `cases`, or `clients`, and their near-miss variants, should fail protected route resolution unless they are explicitly registered
- case-workspace nouns need the same leaf-route checks as governance or billing families, so core domain families like `clients` or `cases` cannot cause `/clientsx`, `/clients/extra`, `/casesx`, or `/cases/extra` to inherit the same login continuation contract as real destinations
- evidence-handling families need the same protection too, so a document-family noun like `documents` cannot cause `/documentsx` or `/documents/extra` to inherit the same login continuation contract as a real destination
- publicly defined workflow-stage nouns need the same leaf-route validation too, so marketed workflow families like `assessment`, `monitoring`, or `verification` cannot cause `/assessmentx`, `/assessment/extra`, `/monitoringx`, `/monitoring/extra`, `/verificationx`, or `/verification/extra` to inherit the same login continuation contract as real destinations
- callback preservation should require exact supported route matches, not just namespace-prefix matches, so junk subpaths like `/account/extra`, `/report/extra`, `/oe_profile/extra`, or `/organizations/extra` cannot be treated as plausible workflow continuation targets
- protected-route resolution must also distinguish registered leaf routes from merely workspace-shaped deeper paths, so a family noun like `organizations` cannot cause `/organizations/extra` or `/en/organizations/extra?junk=1&x=2` to inherit the same login continuation contract as a real destination
- callback preservation must also enforce per-route query allowlists across broad workspace nouns, so routes like `/organizations?junk=1&x=2` or `/en/organizations?junk=1&x=2` are stripped or rejected instead of being wrapped into a login `callbackUrl` as apparently valid continuation state
- callback preservation should also validate query shape per route, so irrelevant or malformed state like `/account?junk=1`, `/en/account?foo=%2Fbar&x=1`, or `/en/account/extra?foo=%2Fbar&x=1` is dropped instead of being wrapped into a seemingly endorsed post-login destination
- normalization must happen before callback validation, but normalization alone is not enough: encoded-path junk like `/account%2Fextra`, `/oe_profile%2Fextra?junk=1`, or `/organizations%2Fextra` must still fail exact route checks instead of being preserved as a post-login target
- normalization must also preserve route-family ownership, so dot-segment cases like `/admin/../extra`, `/account/../extra`, or `/organizations/%2e%2e/extra?junk=1` cannot normalize out of one namespace and silently inherit a broader login fallback contract
- callback validation must reject unsupported path-parameter forms too, so semicolon path material like `/account;foo=1`, `/report;foo=1`, `/oe_profile;role=admin`, `/report/extra;next=wat?junk=1`, or `/organizations;foo=1` cannot be preserved as if it were valid workflow state
- callback validation must operate on decoded, normalized paths, and then re-check route-family ownership, so encoded dot-segment escapes like `/admin/%2e%2e/extra` cannot normalize into a different namespace and inherit a generic login fallback
- callback validation must also reject unsupported encoded separator material such as `%5C`, so paths like `/account%5Cextra`, `/report%5Cextra`, or `/en/organizations%5Cextra?junk=1` cannot be preserved as apparently valid workflow continuation targets
- broader workflow namespaces must apply the same rule to slash-plus-encoded-backslash variants too, so paths like `/documents/%5Cextra`, `/monitoring/%5Cextra?junk=1`, or `/en/risk/%5Cextra?junk=1` cannot be double-escaped into `callbackUrl` and treated as plausible continuation state
- callback validation must also enforce a canonical route-case policy, so case-mutated paths like `/Account`, `/ACCOUNT`, `/Oe_Profile`, or `/Organizations` either normalize into one exact supported route or fail as protected-not-found instead of being preserved as login targets
- callback validation must reject punctuation-mutated route identifiers too, so variants like `/account.`, `/report.`, `/oe_profile.`, or `/organizations.` cannot be preserved as apparently valid workflow continuation targets unless the punctuation form is itself an explicitly registered route
- callback validation must reject unsupported encoded fragment-like path material too, so `%23` variants such as `/account%23extra`, `/report/%23extra?junk=1`, or `/organizations%23extra` cannot be preserved as apparently valid workflow continuation targets
- callback validation must reject unsupported encoded query-like path material too, so `%3F` variants such as `/account%3Fextra`, `/report/%3Fextra?junk=1`, `/oe_profile%3Fextra`, or `/en/organizations%3Fextra?junk=1` cannot be preserved as apparently valid workflow continuation targets
- callback validation must reject unsupported encoded semicolon path material too, so `%3B` variants such as `/documents%3Bfoo=1`, `/documents/%3Bfoo=1`, `/monitoring%3Bfoo=1?junk=1`, or `/en/risk/%3Bfoo=1?junk=1` cannot be double-escaped into `callbackUrl` and treated as plausible continuation state
- callback validation must reject unsupported encoded opaque-symbol path material more generally, so `%2B` variants such as `/account%2Bextra`, `/report/%2Bextra?junk=1`, or `/organizations%2Bextra` cannot be preserved as apparently valid workflow continuation targets either
- callback validation must reject unsupported encoded whitespace-shaped path material too, so `%20` variants such as `/account%20extra`, `/oe_profile%20extra`, `/report/%20extra?junk=1`, or `/en/organizations%20extra?junk=1` cannot be preserved as apparently valid workflow continuation targets
- broader workflow namespaces must apply the same rule to slash-plus-encoded-whitespace variants too, so paths like `/documents/%20extra`, `/monitoring/%20extra?junk=1`, or `/en/risk/%20extra?junk=1` cannot be double-escaped into `callbackUrl` and treated as plausible continuation state
- route-bucket QA should compare auth-first workflow families directly against live public control families such as `screening`, so the same malformed encoded path shape cannot 404 cleanly in one family while being wrapped as login-recoverable callback state in another without triggering release-blocking review
- route-governance QA should snapshot matched-path class too, not only final status and URL, so a malformed path that resolves through `/_not-found` in one family and `/[locale]/login` in another is treated as a release-blocking route-class mismatch rather than dismissed as harmless redirect variation
- route-bucket QA should sample more than one protected workflow family, not just one representative path, so broad auth-first capture across namespaces like `documents`, `monitoring`, and `risk` is caught as a shared governance defect instead of being misread as a page-local quirk
- public product-story workflow families should map explicitly to protected route-registry families, so user-facing workflow concepts like assessment, documents, monitoring, and risk cannot be marketed as one coherent workflow while being governed by inconsistent route-resolution and callback rules underneath
- protected-route QA must compare real routes directly against malformed siblings inside the same family, so cases like `/risk` versus `/risk%20extra` cannot collapse into the same localized login wrapper and hide route validity behind auth recovery
- protected-route QA must repeat that valid-versus-malformed sibling test across multiple workflow families, such as `documents`, `monitoring`, and `risk`, because a coarse namespace matcher can look correct on one route while still masking validity across the broader protected workflow surface
- visible workflow trios exposed in product messaging should have a trio-level route-governance contract too, so if `documents`, `monitoring`, and `risk` are presented as one governed workflow surface, all three must share exact-route validation guarantees instead of silently inheriting one coarse login wrapper
- protected-route QA must also compare clean routes against the same routes carrying irrelevant query state, so cases like `/risk` versus `/risk?junk=1&x=2` cannot preserve arbitrary query payloads into login recovery without failing release review
- query-shape QA must be repeated across multiple workflow families, such as `documents`, `monitoring`, and `risk`, so namespace-level callback preservation of arbitrary query payloads cannot hide behind one seemingly well-behaved representative route
- when product messaging presents a governed workflow trio, release QA should require the trio to share exact callback-policy guarantees too, rather than letting all three inherit one coarse login wrapper that preserves arbitrary query-bearing destinations
- callback-policy QA must also sample multiple non-workflow protected families, for example account and report or billing, so a weakness that looks trio-scoped cannot actually be hiding in a broader workspace-level login wrapper
- route-governance release checks should explicitly compare workflow, governance/account, and reporting families, because a shared protected-workspace login edge can make all of them look superficially fine while still preserving arbitrary callback query state
- those family checks must cover both query-shape and route-existence controls, so pairs like `/report` versus `/reportx` or `/account` versus `/accountx` cannot collapse into the same login wrapper and hide protected-route misses behind auth
- treat repeated agreement across workflow, account/governance, reporting, and obliged-entity-profile families as a release-blocking signal of systemic route-governance failure, not as isolated family-level bugs to patch ad hoc
- require both query-shape and route-existence controls to pass on every representative protected family that survives sampling, because once families like `oe_profile`, `account`, `report`, and `organizations` keep matching on these dimensions, the issue should be treated as workspace-wide until disproven
- operator and internal route families need an explicit lifecycle policy, so temporary, versioned, or retired paths are removed from public inventory and cannot drift into stale `_not-found` artifacts alongside still-live sibling routes
- operator and internal route families also need an explicit locale-entry contract, so supported localized paths resolve deliberately and unsupported ones fail clearly instead of normalizing inconsistently between root and locale variants
- protected callback validation must also enforce locale ownership before preserving a destination, so requests like `/de/account`, `/de/report`, or `/de/organizations` cannot survive as apparently valid post-login targets if `de` is not a registered locale for that route family
- operator-route lifecycle, locale normalization, and auth ownership should derive from one route registry, so a family cannot stay half-alive in locale redirects after its real handler is gone or silently flip between auth-first and route-first behavior
- protected compliance-governance routes need explicit protected-not-found behavior, so obvious near-miss paths in core workspace families do not masquerade as valid login targets
- protected-not-found behavior should apply consistently across governance, case workflow, billing/account, and the rest of the authenticated workspace, not only a narrow subset of pages
- treat the auth boundary itself as a trust-critical product surface, with explicit UX and QA expectations, rather than as invisible middleware that can impersonate route validity

Why this is better:

- secure-link validation is a trust-critical moment, especially in compliance onboarding
- users arriving from an invitation or verification link should feel they reached a deliberate workflow, not a marketing page wearing app clothes
- explicit bridge-route ownership reduces accidental metadata leakage, crawler confusion, and locale-normalization bugs
- it also gives product and compliance teams a clean place to review wording, evidence requirements, and recipient safety expectations
- route-specific workflow states make the product feel governed and auditable instead of improvised
- server-bound success states prevent public route replay from implying a completed verification when no verified completion context exists
- first-render state guarantees are stronger when metadata, heading, and initial payload all agree on the actual workflow state instead of shipping a generic bridge shell first
- minimal bridge-page bundles reduce accidental leakage of unrelated workspace vocabulary and make public trust surfaces easier to audit
- route-family-scoped streamed payloads make it much easier to prove that external-recipient flows are not inheriting unrelated compliance guidance, training copy, or workspace state from elsewhere in the app
- route-family payload boundaries reduce the risk that placeholder or partially implemented routes inherit trust-critical states from unrelated workflows
- keeping trust/marketing payloads narrow reduces both accidental public-state leakage and the blast radius of route-family regressions
- a small route-family payload manifest for each public page group makes it auditable which messages, components, and state terms are allowed to ship on legal pages, marketing pages, bridge flows, status pages, and training pages
- public route groups should be segmented deliberately, with tests that prove which pages share a layout/payload stream and which ones are isolated, so special surfaces like status or pricing cannot drift into inconsistent isolation models by accident
- treat true isolated route groups differently from `_not-found` branches inside the main app-router shell; a missing page that happens to stream less is not a clean trust-surface implementation and should never be accepted as one
- explicit payload contracts for special paths like status and not-found pages make it easier to contain exceptions instead of letting them drift unpredictably
- when one public route group is intentionally isolated, document that isolation rule and snapshot-test it, so the product never ends up with a half-governed split where some public surfaces are clean and the main route group still over-shares internal vocabulary
- snapshot tests should record not just visible content but also route class, matched-path class, redirect-vs-render behavior, and payload shape, so a branded `_not-found` branch cannot masquerade as a deliberately isolated page family
- the same bucket checks should flag an even worse case: when a conceptual page is public at root but becomes auth-owned under locale prefixes, because that is a governance defect rather than a simple missing-page defect
- deterministic route-miss handling protects trust surfaces, crawl hygiene, and operator confidence better than catch-all login or homepage impersonation
- route-miss QA must cover special-path families, not only ordinary marketing routes, or side-route middleware can still leak misleading `200` pages into the public surface
- special auth-entry families need locale-parity QA too, because real login pages that exist in `cs` and `en` but route `/de/login` into callback-style auth recovery will feel mechanically stitched together rather than intentionally governed
- auth-boundary QA must include typo and near-miss cases for protected workspace routes, so login enforcement cannot mask routing mistakes as apparently valid pages
- separating route existence from auth challenge logic makes protected operator surfaces easier to debug, easier to audit, and less likely to produce misleading `200` responses
- explicit lifecycle control for internal/operator routes prevents the mix of live short aliases, dead versioned paths, and inconsistent auth behavior that makes a product look operationally loose
- an explicit locale-entry contract for operator routes prevents root-only special cases that make the internal surface feel improvised even when the route family itself is live
- one shared route registry for lifecycle, locale, and auth policy prevents the three-way drift seen when some operator families are live localized handlers, some are auth-owned catch points, and some are dead routes still touched by locale normalization
- login entry should also have an explicit locale strategy instead of silently mixing one preferred login locale with arbitrary preserved route locales, because that mismatch makes the auth boundary feel mechanical rather than governed
- login routes themselves must share one miss contract across supported locales, so `/cs/loginx` and `/en/loginx` cannot diverge into redirect-vs-not-found behavior beside the same localized login family
- unsupported localized login entries such as `/de/login` must fail through a deliberate unsupported-locale or normalized-login rule, not by being wrapped into the same protected callback mechanism used for workspace routes
- login pages must also validate `callbackUrl` before first render chooses its state, so `/account`, `/accountx`, `/de/account`, `/account%253Fextra`, or `/report;foo=1` cannot all arrive at the same apparently normal login shell without an explicit invalid-destination treatment when the target is unsupported
- callback validation must happen before decoded callback props are assembled into the server-rendered login route state, so unsupported values do not enter first-render route props as if they were ordinary workflow continuation data
- explicit protected-not-found semantics for governance routes make the core compliance workspace feel deliberate instead of letting auth middleware hide route mistakes inside apparently valid login flows
- the same rule should cover generic workspace namespaces too, so the auth boundary does not train users or auditors to treat any plausible app noun as a real route merely because login preserves it as `callbackUrl`
- applying the same protected-not-found contract across the whole authenticated workspace prevents large parts of the product from looking like one generic login catch-all
- treating auth-entry behavior as a trust surface keeps evaluators, operators, and invited users from reading accidental login redirects as evidence that a route is real or supported
- first-render login behavior matters too, because even if callback validation happens later, a normal-looking login page that silently carries typo or malformed destinations still signals weaker route governance than a deliberate invalid-destination state would
- route-state assembly matters too, because once malformed callback targets are already present as decoded props in the server stream, the product has effectively admitted them into the login contract earlier than a strict registry-backed design should
- invalid-destination handling should also have its own first-render bundle/state branch, so malformed callback targets do not ship the exact same login asset set and streamed route shell as valid workflow continuations
- that invalid-destination branch should exist inside each supported login locale, so localized auth entry can stay language-correct without collapsing all callback shapes into one generic per-locale shell
- callback validation must also enforce locale ownership independently of login-page locale, so a Czech or English login surface cannot quietly carry unsupported callback locales like `/de/...` as if they were ordinary continuation targets
- callback validation must enforce one canonical route-case policy before auth fallback, so `/admin` and `/Admin`, or `/account` and `/ACCOUNT`, cannot diverge into real-route versus login-recovery behavior without an explicit normalization rule
- callback validation must reject punctuation-mutated route identifiers too, so `/account.`, `/report.`, `/oe_profile.`, or `/organizations.` fail as protected-not-found instead of being preserved as plausible continuation targets
- callback validation must reject encoded query-symbol path material too, so `%3F` variants such as `/account%3Fextra`, `/report/%3Fextra?junk=1`, `/oe_profile%3Fextra`, or `/en/organizations%3Fextra?junk=1` cannot be preserved as plausible continuation targets
- callback validation must reject broader opaque encoded-symbol path material too, so `%2B` variants such as `/account%2Bextra`, `/report/%2Bextra?junk=1`, `/oe_profile%2Bextra`, or `/en/organizations%2Bextra?junk=1` cannot be preserved as plausible continuation targets
- callback validation must reject encoded whitespace-shaped path material too, so `%20` variants such as `/account%20extra`, `/report/%20extra?junk=1`, `/oe_profile%20extra`, or `/en/organizations%20extra?junk=1` cannot be preserved as plausible continuation targets
- callback validation must operate on one canonical decoded-normalized representation regardless of percent-encoding case, so `%2F` and `%2f`, `%3F` and `%3f`, `%2B` and `%2b`, or similar pairs cannot diverge into different trust outcomes
- callback validation must also reject recursively encoded path material after canonical decoding, so `%252F`, `%253F`, `%252B`, or similar double-encoded leftovers cannot survive as plausible continuation targets
- repeated-slash or equivalent URL cleanup must be followed immediately by exact post-normalization route validation, so `/account///extra` and `/admin///extra` cannot share cleanup behavior but then diverge into login-recovery versus true-miss handling without an explicit policy reason
- query normalization must also distinguish empty syntax cleanup from allowed state, so a bare trailing `?` may collapse away but empty-value shapes like `?foo=` or `?next=` still fail unless the target route explicitly allows them
- query validation must also define repeated-key policy per route, so shapes like `?foo=1&foo=2` or `?next=a&next=b` fail unless the destination route explicitly models repeated parameters and their merge/order semantics
- query validation must also define canonical key-name policy per route, so mixed-case duplicates like `?next=a&Next=b` or `?foo=1&Foo=2` fail unless the route explicitly models case sensitivity or accepted aliases
- callback validation must also define path-parameter policy per route, so semicolon-style state like `/account;foo=1`, `/account/;foo=1`, or `/report;next=a?junk=1` fails unless the destination route explicitly models matrix-style parameters
- protected-workspace namespaces must not inherit a broad auth-first callback policy, so families like `account`, `report`, `oe_profile`, and `organizations` all require the same exact-route validation before any login recovery can preserve destination state
- the same namespace-wide rule must cover encoded path-parameter-like state too, so `%3B` variants across protected families fail as protected-not-found unless a route explicitly models matrix-style parameters after canonical decoding
- the same namespace-wide rule must cover encoded separator-like state too, so `%5C` variants across protected families fail as protected-not-found unless a route explicitly models them after canonical decoding, which should be rare and documented
- the same namespace-wide rule must cover broader opaque encoded-symbol state too, so `%2B` variants across protected families fail as protected-not-found unless a route explicitly models them after canonical decoding, which should also be rare and documented
- the same namespace-wide rule must cover encoded whitespace-shaped state too, so `%20` variants across protected families fail as protected-not-found unless a route explicitly models them after canonical decoding, which should also be rare and documented
- exact route existence must still be checked inside protected namespaces before auth recovery, so real roots like `/account`, `/report`, `/oe_profile`, `/organizations`, `/clients`, `/cases`, and `/documents` cannot share the same pre-auth outcome as dead child paths like `/account/extra`, `/report/extra`, `/oe_profile/extra`, `/organizations/extra`, `/clients/extra`, `/cases/extra`, or `/documents/extra`
- route-bucket boundaries must be explicit and registry-backed, so families that behave like live routed surfaces, such as `screening`, cannot quietly coexist beside auth-first namespace buckets without a documented contract and per-bucket not-found semantics
- the protected namespace registry must cover the broader workflow families too, so nouns like `monitoring`, `risk`, `checks`, `verification`, `assessment`, `onboarding`, `workflow`, and `process` cannot silently inherit auth-first handling without the same exact-route and protected-not-found guarantees applied to `account`, `report`, `clients`, `cases`, and `documents`
- protected-route QA must explicitly compare exact routes and typo siblings across both root and locale-prefixed forms, so pairs like `/documents` versus `/documentsx`, `/monitoring` versus `/monitoringx`, or `/en/risk` versus `/en/riskx` cannot all collapse into the same login-preserved callback behavior
- protected-route QA must also compare allowed-query versus malformed-query shapes across those broader workflow nouns, so empty-value, repeated-key, and path-shaped query payloads on routes like `/documents`, `/monitoring`, and `/risk` cannot all be preserved into login callbacks as if they were plausible workflow continuation state
- query validation must also define canonical key-name policy before any login recovery preserves state, so mixed-case duplicates like `?next=a&Next=b` or `?foo=1&Foo=2` on broader workflow routes cannot survive as ambiguous callback payloads unless the route explicitly models that behavior
- punctuation-mutated broader workflow identifiers such as `/documents.`, `/monitoring.`, or `/risk.` must fail as protected-not-found instead of being preserved into callback state, unless the punctuated form is itself an explicitly registered route
- repeated-slash cleanup on broader workflow routes must be followed by exact post-normalization route validation, so `/documents///extra`, `/monitoring///extra`, or `/en/risk///extra?junk=1` cannot normalize into cleaner-looking callback targets and still be treated as plausible continuation state
- semicolon path-parameter variants on broader workflow routes such as `/documents;foo=1`, `/monitoring;foo=1`, or `/en/risk;foo=1?junk=1` must fail as protected-not-found unless matrix-style parameters are explicitly modeled for that route family
- live-route carve-outs must be explicit and minimal, so if families like `screening` are intentionally exempt from the dominant auth-first namespace policy, that exception is documented, testable, and does not rely on implicit middleware ordering
- product-taxonomy routes must not derive public-versus-protected behavior from ad hoc historical exceptions, so adjacent AML concepts like `screening`, `sanctions`, `pep`, `kyc`, and `client_verification` either share one published route-policy contract or expose a clearly explained reason for divergence
- public explainer families should be registry-backed at the concept-group level, not route-by-route accidents, so sibling concepts like `screening`, `sanctions_screening`, `pep_screening`, `kyc_screening`, and `adverse_media` cannot drift into a mix of live public pages and login-preserved protected namespaces without an intentional product decision
- concept-group route policy must include locale-entry behavior as part of the contract, so closely related AML explainers cannot split into “root and /en public with /cs normalization” for one concept and “all entries auth-first with callback preservation” for its siblings
- concept-group governance must also define typo and near-miss semantics, so one AML explainer family cannot produce ordinary public 404s while sibling concepts route the same typo shapes into login callbacks that imply recoverable workflow state
- concept-group governance must define first-response shape too, so public explainers ship full owned HTML/page implementations with deliberate titles and payloads, while protected families use explicit protected-not-found or auth states by policy rather than accidental tiny redirect stubs beside their public siblings
- concept-group governance must define metadata ownership too, so public AML explainers carry deliberate localized titles, canonicals, and descriptions across the whole family instead of leaving one concept discoverable as a full SEO/documentation asset while adjacent concepts vanish behind pre-auth redirects with no public metadata surface
- concept-group governance must define social/share metadata ownership too, so publicly documented AML concepts are consistently previewable with localized Open Graph and Twitter metadata across the whole family instead of leaving one concept shareable while adjacent concepts collapse into opaque login redirects
- concept-group governance must define structured-data ownership too, so publicly documented AML concepts consistently expose deliberate JSON-LD/schema surfaces across the whole family instead of leaving one concept machine-readable while adjacent concepts disappear behind pre-auth redirects with no schema at all
- concept-group governance must define alternate-locale ownership too, so publicly documented AML concepts consistently expose explicit hreflang and alternate-link relationships across the whole family instead of leaving one concept fully language-discoverable while adjacent concepts never enter the multilingual public graph at all
- concept-group governance must define crawl-inventory ownership too, so publicly documented AML concepts consistently appear in sitemap and discovery registries across the whole family instead of leaving one concept intentionally crawlable while adjacent concepts remain absent from the declared public inventory
- public-link generation must be locale-aware and registry-backed, so English or other localized public pages always link to the correct localized explainer URL when that page exists instead of silently routing users back through a default-locale path
- localized public-route resolution must also be locale-safe, so if a localized explainer exists the system either resolves users directly to that locale-specific page or explicitly normalizes there, instead of letting English-labeled navigation land on default-locale content with a different canonical and page language
- locale resolution for public documentation must be deterministic and URL-first, not dependent on `Accept-Language` heuristics to repair incorrect internal links, so the same shared URL produces a stable language outcome across browsers, crawlers, previews, and copied links
- preview and bot fetches must observe the same intended locale contract as ordinary user navigation, so link unfurlers, social previews, monitors, and procurement tooling cannot render a different language than the one implied by the visible link text or originating page locale
- localized public links must also yield matching localized OG and Twitter metadata under preview-style fetches, so chat and social cards cannot drift into a different language than the destination promised by the source page or link text
- if any public documentation response still varies by request language or locale cookie, that variance must be declared explicitly at the HTTP layer with the right `Vary` and language signaling, so caches, monitors, preview systems, and QA tooling observe a truthful contract instead of hidden locale heuristics
- ambiguous or wrongly localized public URLs must never seed sticky locale cookies that override later explicit user intent, so a mistaken root-path visit cannot lock subsequent public documentation requests onto the wrong language
- explicit localized documentation URLs should be emitted as the primary public links whenever they exist, so users do not depend on later repair visits to `/en/...` or other locale-scoped routes to undo bad state seeded by ambiguous root-path links
- localized educational and trust-content pages should preserve one stable session language across adjacent page-to-page navigation, so moving from one English explainer to another cannot briefly detour users into a different locale and then require a later English page to heal the state
- registry-backed callback handling also prevents a subtle trust bug where the product appears to endorse typo or dead routes as valid workflow continuation targets
- namespace-aware callback allowlists stop an entire protected workspace from behaving like one giant "maybe valid after login" surface, which makes the product feel much more deliberate during evaluation and error recovery
- observable divergence matters too, because if real protected routes and obvious misses look identical before login, external evaluators, invited users, and operators cannot tell whether they hit a real workflow or an auth-first catch-all
- exact-match callback validation also keeps nested junk paths from masquerading as recoverable workflow states, which is especially important in compliance products where operators expect route behavior to be strict and auditable
- exact matching must apply across both known protected routes and generic workspace-like namespaces, or a broad auth-prefix matcher will still make invalid deeper paths look endorsed after login
- route-specific query validation matters just as much, because a strict path contract still feels sloppy if arbitrary query strings are mechanically preserved as though they were legitimate workflow state
- query validation must also treat encoded slash-like values and other path-shaped query payloads as untrusted by default, or login recovery will still make malformed protected destinations look more endorsed than they are
- normalization-aware exact matching is the safer contract, because otherwise a product can collapse duplicate slashes yet still treat encoded or malformed path material as if it were valid workflow identity
- route-family ownership after normalization matters too, because a normalized path should be revalidated against the intended namespace instead of drifting into some other catch-all branch
- structured callback-state validation should cover path parameters as well as path segments and query strings, because auth boundaries that preserve odd URL forms mechanically tend to leak trust even when ordinary routes look fine
- decoded-normalized path safety matters too, because a product that normalizes `%2e%2e` correctly but still lets the result drift into another fallback branch is not actually enforcing route ownership
- dot-segment cleanup must end in exact route revalidation, not in a generic login redirect, or normalized garbage like `/extra` and `/en/extra?junk=1` will still look endorsed after auth entry
- malformed encoded-separator safety matters too, because a product that rejects `%5C` in normal operator routes but preserves it inside protected callbacks is still signaling that auth middleware, not route governance, owns the trust boundary
- route-case safety matters too, because a product that treats `/Admin`, `/ACCOUNT`, `/Oe_Profile`, or `/Organizations` as recoverable login destinations is not enforcing one canonical route identity before auth behavior kicks in
- punctuation-variant safety matters too, because a product that rejects `/admin.` but preserves `/account.`, `/oe_profile.`, or `/organizations.` is still letting auth-entry behavior, not exact route governance, decide which malformed identifiers look recoverable
- opaque encoded-symbol safety matters too, because a product that rejects `%23` variants on operator routes but preserves them inside protected callbacks is still treating auth middleware as the real arbiter of route legitimacy
- opaque encoded query-symbol safety matters too, because a product that rejects `%3F` variants on operator routes but preserves them inside protected callbacks is still letting login recovery endorse malformed route state
- broader opaque encoded-symbol safety matters too, because a product that rejects `%2B` variants on operator routes but preserves them inside protected callbacks is still using auth middleware, not exact route governance, to decide which malformed states look recoverable
- encoded-whitespace safety matters too, because a product that rejects `%20` variants on operator routes but preserves them inside protected callbacks is still letting malformed path identity survive as if it were meaningful workflow state
- encoded fragment-like and query-like path material must also be rejected consistently across broader workflow namespaces, so `%23` and `%3F` variants such as `/documents%23extra`, `/monitoring%3Fextra?junk=1`, `/risk%23extra`, or `/en/risk%3Fextra?junk=1` cannot be double-escaped into `callbackUrl` and treated as plausible continuation state

### Treat SEO landing pages as product assets, not disposable pages

The AML PROOF public evidence suggests a partially live landing-page program, where some promoted AML pages exist and others fall through to branded 404 behavior.

Design rule:

- every SEO landing page must have an owner, a live-route check, and a canonical specific to that route
- robots allowlists, sitemap entries, and actual deployed routes must be generated from the same page registry
- locale-normalization redirects must also be generated from that same registry so pages cannot loop between `/cs/...` and root paths
- validate redirect chains for each page family, not just final route existence, because live pages can still be unreachable through a broken normalization rule
- require locale-entry parity checks so root, default-locale, and explicit-locale entry paths all converge on one stable page state instead of looping or splitting behavior by entry path
- if a landing page is retired, remove it from promotion sources first, then return a deliberate retirement state rather than a homepage-canonicalized 404
- acquisition pages for regulated workflows should meet the same QA bar as legal and security pages because they often make the first trust impression

Why this is better:

- partially deployed landing pages waste search demand and damage credibility
- shared metadata on missing pages can mask breakage until it has already polluted discovery surfaces
- redirect loops are even worse than 404s because they block both users and crawlers from reaching a stable result
- one explicit page registry is simpler than keeping SEO config, sitemap config, redirects, and deployed content in sync by hand

## Immediate discovery targets

- Reconstruct the likely authenticated user journey from the route inventory exposed in `robots.txt`.
- Reconstruct the case lifecycle.
- Reconstruct role and billing model.
- Infer which product promises are legally sensitive or operationally brittle.
- Keep testing trust-critical pages for localization, metadata leakage, sitemap/runtime divergence, route-existence mismatches, redirect-loop behavior, or evidence-quality regressions.
