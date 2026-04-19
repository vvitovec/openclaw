# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T03:15:44Z
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 53
- Viable candidates: 12
- Reviewer-ready candidates: 10
- Rejected candidates: 41
- Shortlist size: 3

## Search Errors

- 2026-04-19T03:15:35Z search via gh failed for off-by-one

- Generated at: 2026-04-19T03:15:44Z
- Review result: rejected before implementation
- Reviewed head: `aaddrick/claude-desktop-debian#429`
- Why it died: the issue is real and high-value, but the issue body itself presents multiple valid fix directions, and current public `build.sh` shows the warn-and-continue behavior spread across many separate patch sites plus a large shared Node patch framework. That is shared patch-engine hardening, not a one-file micro wedge.
- Fresh snapshot note: `openclaw/openclaw#68788` still topped the scorer but is already published as PR `#68792`, so it was not eligible for another implementation pass.

## Top Shortlist

- openclaw/openclaw — score 204
  title: [Bug]: Windows: spawn claude ENOENT "claude" missing from cmdCommands shim allowlist
  url: https://github.com/openclaw/openclaw/issues/68788
  signals: micro-fallback
  focus: repo false, org false, topics agent, ai, anthropic
  fit: impact 60, change-size 38, merge 28, clarity 32, focus 18
  repo: 360104 stars, TypeScript, pushed 2026-04-19T03:15:02Z
- anthropics/claude-code — score 182
  title: [BUG] claude native binary not installed.
  url: https://github.com/anthropics/claude-code/issues/50609
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 38, merge 28, clarity 32, focus 12
  repo: 115606 stars, Shell, pushed 2026-04-18T01:34:30Z
- aaddrick/claude-desktop-debian — score 182
  title: build.sh patches warn-and-continue on missed anchors — broken patches ship via green CI
  url: https://github.com/aaddrick/claude-desktop-debian/issues/429
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 56, change-size 32, merge 28, clarity 32, focus 6
  repo: 3486 stars, Shell, pushed 2026-04-19T03:11:12Z
