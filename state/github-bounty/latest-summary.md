# GitHub Micro-Bounty Snapshot

- Reviewed at: 2026-04-17T12:22:30+02:00
- Input snapshot used: `2026-04-17T09:40:50Z`
- Snapshot freshness at review: still inside the 45-minute window, so no rerun was needed
- Snapshot health at review: usable but imperfect, one gh search lane failed (`off-by-one`)
- Finder choice: `NousResearch/hermes-agent#7392`
- Reviewer verdict: reject before implementation
- Final outcome: no PR created

## Why `#7392` was rejected

- The bug is real and the fix surface is genuinely micro.
- But the issue is already crowded out by existing PRs.
- The issue thread explicitly names open PRs `#7414` and `#7493`.
- Direct PR search also surfaced open PR `#7427` on the same null-safe formatting path.
- That makes the candidate exhausted bounty surface, not fresh leverage.

## Evidence checked this turn

- Issue `NousResearch/hermes-agent#7392` is open and clearly describes the `NoneType.__format__` crash.
- Issue comment from contributor `konsisumer` says two open PRs already target the issue.
- `gh pr list` confirmed open PRs `#7414`, `#7427`, and `#7493` all on the same fix surface.
- Comment says `#7414` is already the stronger variant because it includes a regression test.

## Next stance

Prefer micro-bugs that are still unclaimed. Reject one-line fix issues immediately once the issue thread or PR list shows multiple active patches already competing for the same merge slot.
