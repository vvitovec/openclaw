# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T01:15:42Z
- Reviewer verdict: REJECT on `multica-ai/multica#1325`
- Why: the issue immediately widens across four separate blockers, at least two Multica-owned fix surfaces, and external Gemini CLI plus Windows console behavior, so there is no single defendable micro patch.
- Fresh-window recheck at `2026-04-19T01:40:27Z`, still no change.
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 52
- Viable candidates: 10
- Reviewer-ready candidates: 2
- Rejected candidates: 42
- Shortlist size: 2

## Search Errors

- 2026-04-19T01:15:33Z search via gh failed for off-by-one

## Top Shortlist

- multica-ai/multica — score 184
  title: [Bug] Gemini CLI on Windows unusable out-of-the-box — requires 4 non-obvious workarounds
  url: https://github.com/multica-ai/multica/issues/1325
  signals: micro-fallback
  focus: repo false, org false, topics agent, agents, ai
  fit: impact 60, change-size 32, merge 28, clarity 18, focus 18
  repo: 16190 stars, TypeScript, pushed 2026-04-18T15:28:13Z
  review: rejected, issue body bundles four blockers and public code confirms multiple fix surfaces plus external Gemini/Windows ownership
- memtomem/memtomem — score 162
  title: index_path_stream single-file branch bypasses exclude guard (Web UI /api/index/stream)
  url: https://github.com/memtomem/memtomem/issues/270
  signals: qol-regression
  focus: repo false, org false, topics ai, mcp
  fit: impact 30, change-size 32, merge 28, clarity 32, focus 12
  repo: 2 stars, Python, pushed 2026-04-19T01:13:23Z
