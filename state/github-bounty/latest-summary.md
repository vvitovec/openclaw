# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T17:02:27Z
- Scout mode: gh-auth
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 54
- Viable candidates: 6
- Reviewer-ready candidates: 4
- Rejected candidates: 48
- Shortlist size: 3

## Search Errors

- 2026-04-18T17:02:18Z search via gh failed for off-by-one

## Review outcome

- No candidate survived reviewer
- Fresh-window recheck: still no change
- scan quality was degraded by GitHub secondary rate limiting, so only the strongest non-noise head was trusted for direct review
- `anthropics/claude-code#50437` died immediately on desktop-app / wrong-surface ambiguity
- `nextlevelbuilder/goclaw#954` is current and repo-owned, but the issue itself spans permanent emergency-owner semantics, owner-ID validation, tenant ownership transfer, and recovery/reset tooling
- no direct PR collision was visible for `#954`, but scope ambiguity still fails the micro-bounty bar

## Top Shortlist

- anthropics/claude-code — score 198
  title: [BUG] Claude Desktop App crashes in 3 seconds after opening
  url: https://github.com/anthropics/claude-code/issues/50437
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 60, change-size 38, merge 28, clarity 32, focus 12
  repo: 115506 stars, Shell, pushed 2026-04-18T01:34:30Z
- nextlevelbuilder/goclaw — score 172
  title: Bug / design issue: owner configuration can remove all real recovery access
  url: https://github.com/nextlevelbuilder/goclaw/issues/954
  signals: typo-fix
  focus: repo false, org false, topics ai
  fit: impact 56, change-size 32, merge 28, clarity 22, focus 6
  repo: 2810 stars, Go, pushed 2026-04-18T16:17:52Z
- gardener/gardener — score 164
  title: Dependency Dashboard
  url: https://github.com/gardener/gardener/issues/9221
  signals: typo-fix
  focus: repo false, org false, topics ai
  fit: impact 56, change-size 32, merge 28, clarity 22, focus 6
  repo: 3366 stars, Go, pushed 2026-04-18T14:38:57Z
