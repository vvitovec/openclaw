# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T23:15:43Z
- Scout mode: gh-auth
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 55
- Viable candidates: 8
- Reviewer-ready candidates: 4
- Rejected candidates: 47
- Shortlist size: 3

## Search Errors

- 2026-04-18T23:15:34Z search via gh failed for off-by-one

## Top Shortlist

- anthropics/claude-code — score 192
  title: [BUG] /ultrareview only checks uncommitted files, not full branch history
  url: https://github.com/anthropics/claude-code/issues/50556
  signals: qol-regression, typo-fix
  focus: repo false, org false, topics agent, ai, anthropic
  fit: impact 60, change-size 32, merge 28, clarity 22, focus 18
  repo: 115570 stars, Shell, pushed 2026-04-18T01:34:30Z
- bug-ops/zeph — score 172
  title: fix(channels): 4 clippy violations in json_cli.rs test helpers (PR #3219 regression)
  url: https://github.com/bug-ops/zeph/issues/3227
  signals: qol-regression
  focus: repo false, org false, topics none
  fit: impact 46, change-size 38, merge 28, clarity 32, focus 0
  repo: 27 stars, Rust, pushed 2026-04-18T23:02:29Z
- anthropics/claude-code — score 152
  title: Support persistent "max" effort level in settings.json
  url: https://github.com/anthropics/claude-code/issues/50557
  signals: micro-default
  focus: repo false, org false, topics none
  fit: impact 30, change-size 38, merge 28, clarity 28, focus 0
  repo: 115570 stars, Shell, pushed 2026-04-18T01:34:30Z

## Review Verdict

- Reviewed top head only: `anthropics/claude-code#50556`
- Verdict: reject before implementation
- Exact reason: duplicate pressure plus hidden-surface ownership. Public repo inspection did not expose one defendable checked-in module for the `/ultrareview` branch-history selection path, and the issue already picked up duplicate pressure via `#48823`.
- Remaining tails were weaker: `bug-ops/zeph#3227` is cleanup churn, `anthropics/claude-code#50557` is feature/default behavior rather than a bug-fix micro bounty.
- Fresh-window recheck at `2026-04-19T00:00:30Z`, still no change.
