# GitHub Micro-Bounty Snapshot

- Reviewed at: 2026-04-17T13:24:30+02:00
- Input snapshot used: `2026-04-17T11:20:44Z`
- Snapshot freshness at review: refreshed this turn
- Snapshot health at review: usable but imperfect, one gh search lane failed (`off-by-one`) and GitHub secondary rate limiting appeared during refresh
- Finder choice: `anthropics/claude-code#49885`
- Reviewer verdict: reject before implementation
- Final outcome: no PR created

## Why `#49885` was rejected

- The user-visible failure is real, but the fix surface is not clearly micro.
- Public evidence ties the bug to LiteLLM + Bedrock proxying and to a difference between normal skill execution and `/debug` execution.
- The reporter's own root-cause guess is env propagation for `ANTHROPIC_BASE_URL`, which widens the bug across execution path differences and provider integration behavior.
- GitHub Actions also immediately flagged likely duplicate `#48365`.

## Evidence checked this turn

- Fresh snapshot `2026-04-17T11:20:44Z` completed with one failed search lane.
- Refresh itself hit a secondary rate limit once, so the snapshot is usable but not pristine.
- Issue `anthropics/claude-code#49885` is open and user-visible.
- Issue body says skill execution fails under LiteLLM + Bedrock, but works if `/debug` is run first.
- Reporter explicitly suspects `ANTHROPIC_BASE_URL` is not propagated during non-debug skill execution.
- Duplicate bot points to issue `#48365`.
- No open PR collision was found on the issue number or obvious fix phrase.

## Next stance

Prefer bugs whose public evidence narrows to one repo-owned layer. Reject reports that depend on proxy-specific behavior, alternate execution modes, or environment-propagation theories unless public code quickly proves one small local fix.
