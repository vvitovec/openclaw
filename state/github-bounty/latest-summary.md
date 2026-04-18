# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T19:00:49Z
- Scout mode: gh-auth
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 56
- Viable candidates: 9
- Reviewer-ready candidates: 5
- Rejected candidates: 47
- Shortlist size: 3

## Search Errors

- 2026-04-18T19:00:40Z search via gh failed for off-by-one

## Review outcome

- No candidate survived reviewer
- Fresh-window recheck at `2026-04-18T19:40:27Z`, still no change
- `anthropics/claude-code#50404` was the strongest believable head because the issue body proposed a tiny fallback merge from `history.jsonl` into `dailyActivity`
- public repo inspection in a disposable clone could not locate any checked-in implementation for `stats-cache.json`, `dailyActivity`, `lastComputedDate`, or the rebuild path described by the report
- the only direct repo hit for `history.jsonl` was a changelog note, so ownership remained too ambiguous for a micro-bounty patch
- trailing shortlist item `dotnet/runtime#96798` remained stale infrastructure noise and `open-metadata/OpenMetadata#25721` remained broader ingestion behavior, so there was no reason to mine further

## Top Shortlist

- anthropics/claude-code — score 176
  title: Stats cache drops days on reinstall when session JSONLs are purged but history.jsonl retains activity
  url: https://github.com/anthropics/claude-code/issues/50404
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 32, merge 28, clarity 22, focus 6
  repo: 115535 stars, Shell, pushed 2026-04-18T01:34:30Z
- dotnet/runtime — score 174
  title: Error while retrieving client Settings for PipelineArtifact. HttpRequestException: nodename nor servname provided, or not known (vsblobprodcus3.vsblob.visualstudio.com:443)
  url: https://github.com/dotnet/runtime/issues/96798
  signals: micro-fallback
  focus: repo false, org false, topics agent, ai
  fit: impact 60, change-size 32, merge 28, clarity 22, focus 12
  repo: 17815 stars, C#, pushed 2026-04-18T17:58:26Z
- open-metadata/OpenMetadata — score 168
  title: Error while ingesting sample data for tables with JSON columns in Apache Pinot
  url: https://github.com/open-metadata/OpenMetadata/issues/25721
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 32, merge 28, clarity 22, focus 6
  repo: 11164 stars, TypeScript, pushed 2026-04-18T17:28:20Z
