# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T20:21:06Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 5
- Candidate pool: 38
- Viable candidates: 11
- Reviewer-ready candidates: 4
- Rejected candidates: 27
- Shortlist size: 3

## Search Errors

- 2026-04-17T20:20:59Z search via gh failed for off-by-one
- curl: (22) The requested URL returned error: 403
- 2026-04-17T20:21:00Z search via curl failed for typo-fix
- curl: (22) The requested URL returned error: 403
- 2026-04-17T20:21:00Z search via curl failed for good-first-bugs

## Top Shortlist

- google-gemini/gemini-cli — score 152
  title: Enhance browser_agent resilience: Automatic session takeover and lock recovery
  url: https://github.com/google-gemini/gemini-cli/issues/22232
  signals: micro-fallback
  focus: repo false, org false, topics agent, ai, mcp
  fit: impact 30, change-size 38, merge 28, clarity 14, focus 18
  repo: 101591 stars, TypeScript, pushed 2026-04-17T19:54:42Z
- coddingtonbear/obsidian-local-rest-api — score 148
  title: Server not starting (no process on port 27124, curl fails to connect)
  url: https://github.com/coddingtonbear/obsidian-local-rest-api/issues/238
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 26, change-size 38, merge 22, clarity 28, focus 6
  repo: 2056 stars, TypeScript, pushed 2026-04-09T23:41:32Z
- google-gemini/gemini-cli — score 148
  title: browser subagent fails in wayland
  url: https://github.com/google-gemini/gemini-cli/issues/21983
  signals: micro-fallback
  focus: repo false, org false, topics agent, ai
  fit: impact 30, change-size 32, merge 28, clarity 22, focus 12
  repo: 101591 stars, TypeScript, pushed 2026-04-17T19:54:42Z

## Follow-up Review

- Reviewed at: 2026-04-17T22:22:00+02:00
- Finder picked exactly one candidate for attack: `google-gemini/gemini-cli#22232`
- Reviewer verdict: reject before implementation
- Exact reason: the issue is maintainer-only roadmap feature work, not a micro bug fix
- Evidence that killed it:
  - labeled `🔒 maintainer only`
  - labeled `workstream-rollup`
  - issue body is an enhancement request, not a bug report
  - requested scope spans session takeover, orphan-process cleanup, and interactive recovery UX
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted
