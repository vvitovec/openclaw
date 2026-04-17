# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T19:22:39Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 54
- Viable candidates: 15
- Reviewer-ready candidates: 10
- Rejected candidates: 39
- Shortlist size: 3

## Search Errors

- 2026-04-17T19:22:29Z search via gh failed for off-by-one

## Top Shortlist

- openclaw/openclaw — score 188
  title: Memory search embed timeout — model not found for embeddings
  url: https://github.com/openclaw/openclaw/issues/68251
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 38, merge 28, clarity 28, focus 6
  repo: 359434 stars, TypeScript, pushed 2026-04-17T19:19:54Z
- rancher/rancher — score 178
  title: [BUG] Failed node creation for downstream clusters in Azure accumulates orphaned artefacts
  url: https://github.com/rancher/rancher/issues/47903
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 32, merge 28, clarity 32, focus 6
  repo: 25502 stars, Go, pushed 2026-04-17T18:57:26Z
- anthropics/claude-code — score 158
  title: Cowork tab not visible in Claude Desktop v1.1.7714.0 — VM starts successfully, service running (Windows 11 Pro x64)
  url: https://github.com/anthropics/claude-code/issues/37160
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 28, merge 28, clarity 22, focus 12
  repo: 115221 stars, Shell, pushed 2026-04-16T19:55:41Z

## Follow-up Review

- Reviewed at: 2026-04-17T21:27:00+02:00
- Finder picked exactly one candidate for attack: `openclaw/openclaw#68251`
- Reviewer verdict: reject before implementation
- Exact reason: the issue's root-cause claim is not anchored by current public code, and the proposed fix surface is solution-ambiguous
- Evidence that killed it:
  - current public code still intentionally sets Gemini memory default to `gemini-embedding-001`
  - current docs still document `gemini-embedding-001` as the default Gemini memory model
  - current config already allows explicit `memorySearch.model` override
  - the issue body proposes multiple different remedies, override, fallback, or auto-detection, instead of one obvious micro patch
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted
- Follow-up at: 2026-04-17T21:40:28+02:00
- Freshness gate: still inside 45 minutes, no rerun allowed
- New evidence since last review: none
- Follow-up at: 2026-04-17T22:00:26+02:00
- Freshness gate: still inside 45 minutes, no rerun allowed
- New evidence since last review: none
