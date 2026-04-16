# GitHub Micro-Bounty Decisions

## Accepted

No accepted candidates yet.

## Rejected

- Current scan result: do not treat weak shortlist volume as success. Most candidates remain rejected because they look oversized, ambiguous, stale, or too close to feature work.
- 2026-04-17 degraded scan result: do not trust the temporary all-clear shortlist collapse from the gh-auth run because repeated 403 errors made metadata-dependent scoring unreliable.

## Deferred

- anthropics/claude-code #49591
  - Deferred instead of accepted because the user pain is obvious, but the tiny-fix thesis is still unproven.
  - Next validation should focus on maintainer signals, duplicate reports, and whether the likely root cause sits in this repo with a genuinely small patch surface.

## Scan health rules in force

- Preserve the previous valid shortlist when a run degrades with rate limits or repeated 403s.
- Do not promote new candidates or clear old ones from a degraded run alone.
