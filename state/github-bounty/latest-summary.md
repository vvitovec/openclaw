# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T06:20:59Z
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 53
- Viable candidates: 3
- Reviewer-ready candidates: 2
- Rejected candidates: 51
- Shortlist size: 2

## Search Errors

- 2026-04-19T06:20:49Z search via gh failed for off-by-one

## Review Outcome

- Top believable head reviewed: `anthropics/claude-code#50654`
- Verdict: REJECT before implementation
- Why:
  - the issue describes model/governance adherence regression, not one clear repo-local code defect
  - the asks are telemetry and regression benchmarking, not a micro patch
  - public repo inspection did not expose a checked-in local module that maps cleanly to the reported failure
  - the remaining tail does not beat the bar

## Top Shortlist

- anthropics/claude-code — score 168 — REVIEWED, REJECTED
  title: [BUG] Opus 4.7 — persistent in-project governance ignored under multi-reference workloads (regression from 4.6)
  url: https://github.com/anthropics/claude-code/issues/50654
  signals: qol-regression
  focus: repo false, org false, topics agent, ai, anthropic
  fit: impact 44, change-size 32, merge 28, clarity 18, focus 18
  repo: 115637 stars, Shell, pushed 2026-04-18T01:34:30Z
  reject: model-behavior regression with telemetry asks and no visible repo-local patch anchor
- marcusquinn/aidevops — score 150
  title: t2369: Pulse TODO auto-complete false-positive on range-syntax PR titles and For-keyword planning PRs
  url: https://github.com/marcusquinn/aidevops/issues/19825
  signals: qol-regression
  focus: repo false, org false, topics agent, agents, ai
  fit: impact 36, change-size 18, merge 28, clarity 22, focus 18
  repo: 198 stars, Shell, pushed 2026-04-19T06:19:28Z
