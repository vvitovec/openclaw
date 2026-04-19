# AMLProof Status Summary

Status: archived working teardown state as of 2026-04-19.

## What Exists

- a rolling public-source teardown in `AUDIT.md`
- an original competitor blueprint in `COMPETITOR_SPEC.md`
- next-step operating guidance in `NEXT_ACTIONS.md`
- raw capture history in `workspace/state/amlproof/`

## Strongest Findings So Far

- English trust and legal routes still show mixed-language UX failures.
- Root trust/legal pages often render Czech while canonicalizing to English.
- Some explicit English legal pages still leak Czech legal chrome or Czech body content.
- Production trust metadata has leaked non-production hostnames like `localhost` and `amlbasic.localhost`.
- Public trust pages ship placeholder example contact data in HTML.
- Public page families appear to share an oversized runtime shell with weak route-family isolation.
- Protected workspace routes appear to use auth-first namespace matching that masks route validity behind login callback preservation.

## Current Product Read

AML PROOF looks like a Next.js/Vercel AML compliance product that combines public marketing/trust pages with a larger authenticated workspace for KYC/KYB, screening, risk, reporting, and related operator flows.

The teardown is strongest on:

- trust-surface bugs
- localization failures
- metadata hygiene
- route-governance inference

It is weaker on:

- authenticated UX detail beyond public route-behavior inference
- deeper data-model reconstruction from post-login flows

## Recommended Next Work

1. Consolidate the trust-surface findings into a prioritized defect list with buyer impact and likely fix scope.
2. Turn the protected-route masking evidence into a cleaner architecture note with route buckets and boundary rules.
3. Extract a smaller competitor MVP from `COMPETITOR_SPEC.md` so implementation planning can start without carrying the whole teardown context.
4. Fix the AMLProof runner environment issue (`rg: command not found`) before continuing autonomous refresh loops.
