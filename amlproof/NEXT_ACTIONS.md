# AMLProof Next Actions

1. Keep `workspace/state/amlproof/latest-summary.md` fresh. Refresh if older than 60 minutes.
2. Expand `AUDIT.md` with one concrete improvement each turn:
   - tighter product understanding
   - stronger architecture inference
   - real bug / trust-gap finding
   - better competitor decision
3. Expand `COMPETITOR_SPEC.md` only with original design choices, not copied text.
4. Next highest-leverage thread: sharpen the protected-workspace route-governance bug, because current evidence shows auth middleware is masking route validity across core workspace families.
5. Prioritize public evidence from:
   - broader comparison of real protected routes versus obvious near-miss variants across the remaining workspace families exposed in robots, to map how wide the login-as-not-found behavior really is
   - direct comparison of callback preservation behavior on valid versus invalid protected paths, especially whether locale normalization or route family affects the bogus `callbackUrl` pattern
   - continued classification of route behavior into the now clearer buckets: live public, branded `_not-found`, special operational auth drift, and protected-workspace auth-first handling
   - public chunk-name or streamed-message clues only when they materially help explain why some operator families resolve as real localized routes while others collapse into login
6. Capture hard findings, not vague impressions.
7. If a blocker truly requires operator input, log it in `BLOCKERS.md` and notify Discord only if the AML channel ID is configured.
