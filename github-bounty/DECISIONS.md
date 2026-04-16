# GitHub Micro-Bounty Decisions

## Accepted

No accepted candidates yet.

## Rejected

- Current scan result: do not treat weak shortlist volume as success. Most candidates remain rejected because they look oversized, ambiguous, stale, or too close to feature work.

- anthropics/claude-code #49591
  - URL: https://github.com/anthropics/claude-code/issues/49591
  - Finder: at first glance it looked attractive because it described a fresh user-facing regression on a very active AI repo.
  - Reviewer: reject. The repository is explicitly for a terminal coding tool, while the report is about Claude Desktop on Windows. That makes repo ownership unclear at best and likely wrong.
  - Public evidence:
    - `gh repo view` description: "Claude Code is an agentic coding tool that lives in your terminal"
    - the issue is already labeled `invalid`
    - a GitHub Actions duplicate check linked issues #37346, #49494, and #49551 and says this report will auto-close as a duplicate in 3 days
  - Exact rejection reason: out-of-scope product surface for this repo, duplicate pressure already present, and no credible super-light patch thesis remains.

## Deferred

No deferred candidates right now.
