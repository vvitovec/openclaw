# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T18:40:46Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 52
- Viable candidates: 7
- Reviewer-ready candidates: 4
- Rejected candidates: 45
- Shortlist size: 3

## Search Errors

- 2026-04-17T18:40:36Z search via gh failed for off-by-one

## Top Shortlist

- anthropics/claude-code — score 188
  title: [BUG] Bash tool fails with EEXIST on every call (Windows 11) — session-env mkdir regression
  url: https://github.com/anthropics/claude-code/issues/50070
  signals: qol-regression
  focus: repo false, org false, topics agent, agents, ai, anthropic
  fit: impact 44, change-size 32, merge 28, clarity 32, focus 24
  repo: 115214 stars, Shell, pushed 2026-04-16T19:55:41Z
- lynx-family/lynx-stack — score 176
  title: Dependency Dashboard
  url: https://github.com/lynx-family/lynx-stack/issues/36
  signals: typo-fix
  focus: repo false, org false, topics agent, ai, mcp
  fit: impact 56, change-size 32, merge 28, clarity 22, focus 18
  repo: 707 stars, TypeScript, pushed 2026-04-17T18:40:09Z
- devanshi14malhotra/BiblioDrift — score 156
  title: fix(ai): add robust JSON extraction for LLM responses
  url: https://github.com/devanshi14malhotra/BiblioDrift/issues/322
  signals: micro-fallback
  focus: repo false, org false, topics ai, llm, openai
  fit: impact 16, change-size 38, merge 28, clarity 28, focus 18
  repo: 18 stars, Python, pushed 2026-04-17T16:35:56Z

## Follow-up Review

- Reviewed at: 2026-04-17T20:47:00+02:00
- Finder picked exactly one candidate for attack: `anthropics/claude-code#50070`
- Reviewer verdict: reject before implementation
- Exact reason: the issue is crisp, but public repo code does not expose the implicated Bash/session-env runtime or a credible micro-fix anchor
- Evidence that killed it:
  - issue root-cause thesis is still reporter inference
  - no open PR collision was found, but that did not save it
  - direct public repo inspection did not reveal `session-env` runtime code, relevant Windows Bash executor code, or a visible `mkdir` patch point
  - public repo surface looked dominated by plugins and issue automation rather than the product runtime implicated by the bug
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted
