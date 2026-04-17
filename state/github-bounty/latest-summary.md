# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T13:40:46Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 48
- Viable candidates: 4
- Reviewer-ready candidates: 3
- Rejected candidates: 44
- Shortlist size: 3

## Search Errors

- 2026-04-17T13:40:36Z search via gh failed for off-by-one

## Top Shortlist

- flutter/flutter — score 184
  title: [google_maps_flutter][web] Use of the parameter `style` has no effect on the Map on the Web platform
  url: https://github.com/flutter/flutter/issues/185171
  signals: locale-output, micro-default, qol-regression
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 32, merge 28, clarity 22, focus 6
  repo: 176004 stars, Dart, pushed 2026-04-17T12:37:34Z
- anthropics/claude-code — score 178
  title: [BUG]  Enlarging terminal window causes duplicate Claude UI instances to stack vertically
  url: https://github.com/anthropics/claude-code/issues/46462
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 60, change-size 28, merge 28, clarity 22, focus 12
  repo: 115133 stars, Shell, pushed 2026-04-16T19:55:41Z
- adcontextprotocol/adcp — score 144
  title: Storyboard runner: brand/account inconsistent across steps — sessions diverge, create→get fails
  url: https://github.com/adcontextprotocol/adcp/issues/2264
  signals: micro-default, micro-fallback
  focus: repo false, org false, topics agent, ai
  fit: impact 22, change-size 32, merge 28, clarity 18, focus 12
  repo: 210 stars, TypeScript, pushed 2026-04-17T12:21:19Z

## Follow-up Review

- Reviewed at: 2026-04-17T15:40:28+02:00
- Finder picked exactly one candidate for attack: `flutter/flutter#185171`
- Reviewer verdict: reject before implementation
- Exact reason: real regression, but too broad for the micro-bounty bar. Public evidence does not narrow the failing layer to one obvious tiny fix, and local verification is weakened by API-key-gated repro requirements.
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted

## Follow-up Review 2

- Reviewed at: 2026-04-17T16:00:30+02:00
- Refresh gate check: snapshot still inside 45-minute freshness window, so no rerun
- New public evidence: none
- Outcome: explicit defer, no implementer activation, no final-validator pass, no PR, no notification

## Follow-up Review 3

- Reviewed at: 2026-04-17T16:22:13+02:00
- Refresh gate check: snapshot still inside 45-minute freshness window, so no rerun
- New public evidence: none
- Outcome: explicit defer, no implementer activation, no final-validator pass, no PR, no notification
