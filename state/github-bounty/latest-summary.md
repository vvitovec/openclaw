# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T03:42:48Z
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 49
- Viable candidates: 7
- Reviewer-ready candidates: 3
- Rejected candidates: 42
- Shortlist size: 3

## Search Errors

- 2026-04-19T03:42:40Z search via gh failed for off-by-one

- Review result: rejected before implementation
- Reviewed heads: `anthropics/claude-code#43255`, then `open-jarvis/OpenJarvis#263`
- Why they died:
  - `anthropics/claude-code#43255`: the issue thread contains a plausible tiny permission-guard explanation, but the only public anchor is a built `PermissionManager-*.js` artifact, current public repo inspection did not expose a clearly owned checked-in source module for the Chrome-extension approval path, comments widen the behavior across approval-mode / Cowork-session state, and a later commenter says the bug already appears resolved. That is hidden-surface plus stale-build ambiguity, not a defendable micro bounty.
  - `open-jarvis/OpenJarvis#263`: current public code supports the complaint, but the issue itself is explicitly a three-part startup-performance bundle that asks for component reuse, parallel probe behavior plus timeout policy, and async version-checking. That is multi-cause performance work, not one exceptional micro wedge.

## Top Shortlist

- anthropics/claude-code — score 172
  title: [BUG] Claude in Chrome MCP tools: "Navigation to this domain is not allowed" on all domains (v1.0.66)
  url: https://github.com/anthropics/claude-code/issues/43255
  signals: micro-default, qol-regression
  focus: repo false, org false, topics ai, anthropic, mcp
  fit: impact 44, change-size 28, merge 28, clarity 22, focus 18
  repo: 115610 stars, Shell, pushed 2026-04-18T01:34:30Z
- open-jarvis/OpenJarvis — score 158
  title: perf: jarvis serve takes 70s to start — duplicate SystemBuilder, serial engine probes, sync version check
  url: https://github.com/open-jarvis/OpenJarvis/issues/263
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 26, change-size 38, merge 28, clarity 32, focus 6
  repo: 2840 stars, Python, pushed 2026-04-18T23:35:42Z
- baekenough/oh-my-customcode — score 114
  title: [scout:internalize] Contexty — AASM pre-generation arch check + DCP pruning transparency
  url: https://github.com/baekenough/oh-my-customcode/issues/935
  signals: qol-regression
  focus: repo false, org false, topics agent, ai
  fit: impact 0, change-size 32, merge 28, clarity 14, focus 12
  repo: 18 stars, TypeScript, pushed 2026-04-19T03:32:22Z
