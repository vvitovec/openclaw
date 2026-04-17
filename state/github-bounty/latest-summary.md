# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T14:40:53Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 5
- Candidate pool: 40
- Viable candidates: 10
- Reviewer-ready candidates: 5
- Rejected candidates: 30
- Shortlist size: 3

## Search Errors

- 2026-04-17T14:40:45Z search via gh failed for off-by-one
- curl: (22) The requested URL returned error: 403
- 2026-04-17T14:40:47Z search via curl failed for typo-fix
- curl: (22) The requested URL returned error: 403
- 2026-04-17T14:40:47Z search via curl failed for good-first-bugs

## Top Shortlist

- anthropics/claude-code — score 182
  title: [BUG]
  url: https://github.com/anthropics/claude-code/issues/49967
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 38, merge 28, clarity 32, focus 12
  repo: 115158 stars, Shell, pushed 2026-04-16T19:55:41Z
- anthropics/claude-code — score 182
  title: [BUG] Status bar no longer shows repository name, only branch name
  url: https://github.com/anthropics/claude-code/issues/49969
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 38, merge 28, clarity 32, focus 12
  repo: 115158 stars, Shell, pushed 2026-04-16T19:55:41Z
- damontecres/Wholphin — score 172
  title: AV1 Direct Play fails on Fire TV Cube 3rd gen - API level check too restrictive
  url: https://github.com/damontecres/Wholphin/issues/1260
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 56, change-size 32, merge 28, clarity 22, focus 6
  repo: 1696 stars, Kotlin, pushed 2026-04-16T21:35:50Z

## Follow-up Review

- Reviewed at: 2026-04-17T16:47:00+02:00
- Finder picked exactly one candidate for attack: `anthropics/claude-code#49967`
- Reviewer verdict: reject before implementation
- Exact reason: `needs-info` Windows Desktop launch failure with no logs, no actionable repro, and no public evidence that narrows the bug to one obvious repo-local micro patch
- Scan health: degraded by GitHub secondary-rate-limit pressure plus two 403-hit curl search lanes, so weaker tails are not trustworthy enough to mine after the top hit died
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted

## Follow-up Review 2

- Reviewed at: 2026-04-17T17:00:26+02:00
- Refresh gate check: snapshot still inside 45-minute freshness window, so no rerun
- New public evidence: none
- Outcome: explicit defer, no implementer activation, no final-validator pass, no PR, no notification
