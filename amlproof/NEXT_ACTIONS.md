# AMLProof Next Actions

1. Keep `workspace/state/amlproof/latest-summary.md` fresh. Refresh if older than 60 minutes.
2. Expand `AUDIT.md` with one concrete improvement each turn:
   - tighter product understanding
   - stronger architecture inference
   - real bug / trust-gap finding
   - better competitor decision
3. Expand `COMPETITOR_SPEC.md` only with original design choices, not copied text.
4. Next highest-leverage thread: map the full extent of the confirmed locale-integrity bug and infer where the content pipeline is split between correctly localized pages and Czech-fallback pages.
5. Prioritize public evidence from:
   - risk methodology
   - security overview
   - about us
   - obligatory test
   - homepage / how it works / data processing as control pages that currently localize correctly
   - pricing / credit and organization flows visible in app payload
6. Capture hard findings, not vague impressions.
7. If a blocker truly requires operator input, log it in `BLOCKERS.md` and notify Discord only if the AML channel ID is configured.
