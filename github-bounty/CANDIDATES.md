# GitHub Micro-Bounty Candidates

## Active Shortlist

- Repo / issue: anthropics/claude-code #49591
- URL: https://github.com/anthropics/claude-code/issues/49591
- Value thesis: user-visible regression on a very active repo, with obvious pain if the desktop app closes seconds after launch
- Why the fix still looks super-light: it might be startup guard / platform-specific crash handling / packaging regression, but that is still unproven
- Reviewer objections: issue title is low-signal, repro details are weak, and the likely fix surface may not actually be tiny
- Evidence still needed:
  - confirm the issue is in scope for the repo, not just downstream packaging
  - check whether maintainers acknowledged root cause or linked duplicates
  - check whether a minimal repro exists
  - check whether a tiny patch plan is realistic without Windows-specific local reproduction
- Patch plan status: not ready, validation needed first

## Degraded-run note

The latest gh-auth scan returned repeated 403 errors and a temporary empty shortlist. That run is treated as degraded, so it does not replace the previously valid shortlist.

## Candidate Template

- Repo / issue:
- URL:
- Value thesis:
- Why the fix still looks super-light:
- Reviewer objections:
- Evidence still needed:
- Patch plan status:
