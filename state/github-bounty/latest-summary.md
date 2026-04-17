# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T23:00:44Z
- Reviewed at: 2026-04-18T01:00:26+02:00
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 54
- Viable candidates: 6
- Reviewer-ready candidates: 1
- Rejected candidates: 48
- Shortlist size: 1

## Search Errors

- 2026-04-17T23:00:33Z search via gh failed for off-by-one

## Top Shortlist

- carina-rs/carina — score 112
  title: validate: reject references to fields not exported by upstream_state source (static check, no state access)
  url: https://github.com/carina-rs/carina/issues/1990
  signals: typo-fix
  focus: repo false, org false, topics ai
  fit: impact 0, change-size 32, merge 28, clarity 18, focus 6
  repo: 47 stars, Rust, pushed 2026-04-17T22:53:16Z
  review: rejected, because the issue widens into shared parser/config-loader behavior and reuse across validate, plan, apply, and LSP rather than one obvious micro patch
