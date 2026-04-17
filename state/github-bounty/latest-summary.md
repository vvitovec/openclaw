# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T15:45:46Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 52
- Viable candidates: 6
- Reviewer-ready candidates: 4
- Rejected candidates: 46
- Shortlist size: 3

## Search Errors

- 2026-04-17T15:45:36Z search via gh failed for off-by-one

## Top Shortlist

- Azure/azure-sdk-for-net — score 158
  title: [BUG] Azure.Storage.Blobs token acquisition requesting typod scope?
  url: https://github.com/Azure/azure-sdk-for-net/issues/58295
  signals: typo-fix
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 38, merge 28, clarity 28, focus 6
  repo: 5972 stars, C#, pushed 2026-04-17T15:34:47Z
- BerriAI/litellm — score 158
  title: [Bug]: effort="max" hardcoded as Opus 4.6 only — Opus 4.7 rejected even though Anthropic API accepts it
  url: https://github.com/BerriAI/litellm/issues/25957
  signals: micro-fallback
  focus: repo false, org false, topics ai, anthropic, llm
  fit: impact 30, change-size 32, merge 28, clarity 22, focus 18
  repo: 43681 stars, Python, pushed 2026-04-17T13:31:08Z
- funkelab/motile_tracker — score 156
  title: Bug importing area/volume measurements from CSV
  url: https://github.com/funkelab/motile_tracker/issues/382
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 32, merge 28, clarity 32, focus 6
  repo: 10 stars, Python, pushed 2026-04-15T15:18:19Z

## Follow-up Review

- Reviewed at: 2026-04-17T18:05:20+02:00
- Finder picked exactly one candidate for attack: `Azure/azure-sdk-for-net#58295`
- Reviewer verdict: reject before implementation
- Exact reason: current public code widens the apparent typo into shared storage audience/scope behavior, while the user value is minor and no maintainer-confirmed fix direction exists yet
- Evidence that killed it:
  - `sdk/storage/Azure.Storage.Common/src/Shared/StorageClientOptions.cs` already uses `https://storage.azure.com/.default`
  - `sdk/storage/Azure.Storage.Common/src/Shared/Constants.cs` defines `DefaultScope = "/.default"`
  - multiple audience constants in storage packages end with `https://storage.azure.com/`, including blobs, queues, shares, and data lake
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted
