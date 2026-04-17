# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T19:01:05Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 53
- Viable candidates: 8
- Reviewer-ready candidates: 4
- Rejected candidates: 45
- Shortlist size: 3

## Search Errors

- 2026-04-17T19:00:51Z search via gh failed for off-by-one

## Top Shortlist

- dotnet/runtime — score 178
  title: Error while retrieving client Settings for PipelineArtifact. HttpRequestException: nodename nor servname provided, or not known (vsblobprodcus3.vsblob.visualstudio.com:443)
  url: https://github.com/dotnet/runtime/issues/96798
  signals: micro-default, micro-fallback
  focus: repo false, org false, topics agent, ai
  fit: impact 60, change-size 32, merge 28, clarity 22, focus 12
  repo: 17811 stars, C#, pushed 2026-04-17T18:55:58Z
- golang/go — score 162
  title: x/vulndb: TestLintReports/data/reports/GO-2026-4744.yaml failures
  url: https://github.com/golang/go/issues/78830
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 38, merge 28, clarity 32, focus 6
  repo: 133509 stars, Go, pushed 2026-04-17T18:16:56Z
- cline/cline — score 158
  title: [Bug] OpenAI-compatible provider (NVIDIA SDK): context token count inflates to very High Number, <think> tags render as plain text, and tool calls appear unparsed in UI
  url: https://github.com/cline/cline/issues/10306
  signals: micro-fallback
  focus: repo false, org false, topics ai, anthropic, openai
  fit: impact 30, change-size 32, merge 28, clarity 22, focus 18
  repo: 60396 stars, TypeScript, pushed 2026-04-17T18:51:48Z

## Follow-up Review

- Reviewed at: 2026-04-17T21:03:00+02:00
- Finder picked exactly one candidate for attack: `dotnet/runtime#96798`
- Reviewer verdict: reject before implementation
- Exact reason: the issue is old known build-infrastructure noise, not a credible micro patch opportunity
- Evidence that killed it:
  - labeled `Known Build Error`
  - centered on Azure/PipelineArtifact host resolution in huge CI infrastructure
  - issue dates back to 2024 and is tracked as recurring build noise
  - a repo member already removed `blocking-clean-ci`, weakening urgency and fix anchoring further
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted
