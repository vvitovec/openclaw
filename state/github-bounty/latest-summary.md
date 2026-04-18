# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T15:23:38Z
- Scout mode: gh-auth
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 54
- Viable candidates: 4
- Reviewer-ready candidates: 4
- Rejected candidates: 50
- Shortlist size: 3

## Search Errors

- 2026-04-18T15:23:28Z search via gh failed for off-by-one

## Review outcome

- No candidate survived reviewer
- Fresh-window recheck: still no change
- Fresh-window recheck count: 2
- Scan health: degraded by GitHub secondary rate limiting, so shortlist trust is reduced beyond the directly reviewed head
- `anthropics/claude-code#49282` widened into macOS packaging / stable-app-bundle work rather than a micro repo-local patch
- `camunda/connectors#72` is dependency-dashboard automation noise
- `cnighswonger/claude-code-cache-fix#39` is owner-task / product-behavior work rather than a crisp bug wedge

## Top Shortlist

- anthropics/claude-code — score 178
  title: [BUG] claude binary re-registers as new app in macOS Privacy & Security on every version update (versioned install path, not code signing)
  url: https://github.com/anthropics/claude-code/issues/49282
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 60, change-size 28, merge 28, clarity 22, focus 12
  repo: 115476 stars, Shell, pushed 2026-04-18T01:34:30Z
- camunda/connectors — score 168
  title: Dependency Dashboard
  url: https://github.com/camunda/connectors/issues/72
  signals: micro-default
  focus: repo false, org false, topics agent, ai, mcp
  fit: impact 52, change-size 32, merge 28, clarity 18, focus 18
  repo: 62 stars, Java, pushed 2026-04-18T03:25:53Z
- cnighswonger/claude-code-cache-fix — score 156
  title: Upstream change detection — alert on CC-originated cache-busting changes
  url: https://github.com/cnighswonger/claude-code-cache-fix/issues/39
  signals: typo-fix
  focus: repo false, org false, topics ai, anthropic
  fit: impact 22, change-size 38, merge 28, clarity 28, focus 12
  repo: 154 stars, JavaScript, pushed 2026-04-17T18:41:31Z
