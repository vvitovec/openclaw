# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T01:20:45Z
- Reviewed at: 2026-04-18T03:21:00+02:00
- Scout mode: gh-auth
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 56
- Viable candidates: 4
- Reviewer-ready candidates: 2
- Rejected candidates: 52
- Shortlist size: 2

## Search Errors

- 2026-04-18T01:20:34Z search via gh failed for off-by-one

## Top Shortlist

- anthropics/claude-code — score 182
  title: [BUG] The Extra Credit $100 Disappeared After The Max Subscription Expiration
  url: https://github.com/anthropics/claude-code/issues/50231
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 38, merge 28, clarity 32, focus 12
  repo: 115275 stars, Shell, pushed 2026-04-17T19:34:41Z
- anthropics/claude-code — score 182
  title: [BUG] Claude Code broke my git authentication.
  url: https://github.com/anthropics/claude-code/issues/50232
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 38, merge 28, clarity 32, focus 12
  repo: 115275 stars, Shell, pushed 2026-04-17T19:34:41Z

## Reviewer Outcome

- Reviewed candidate: `anthropics/claude-code#50231`
- Verdict: reject before implementation
- Why:
  - the issue is about extra credit balance disappearing after subscription expiry, which points to billing/account-state behavior rather than repo runtime code
  - `area:cost` is the strongest ownership signal and suggests hidden service/accounting infrastructure
  - the issue body provides no logs, no file anchor, and no repo-local patch thesis
  - no open PR collision was needed because repo ownership is already too fuzzy

## Turn Result

- No implementation
- No branch
- No PR
- No Discord notification
- Snapshot is exhausted
