# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T00:20:45Z
- Reviewed at: 2026-04-18T02:29:00+02:00
- Scout mode: gh-auth
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 52
- Viable candidates: 6
- Reviewer-ready candidates: 3
- Rejected candidates: 46
- Shortlist size: 3

## Search Errors

- 2026-04-18T00:20:34Z search via gh failed for off-by-one

## Top Shortlist

- dotnet/maui — score 182
  title: [Android NativeAOT] IL3050 HybridWebViewHandler warning — ILC regression in runtime#124801
  url: https://github.com/dotnet/maui/issues/35025
  signals: qol-regression
  focus: repo false, org false, topics ai, llm
  fit: impact 44, change-size 38, merge 28, clarity 32, focus 12
  repo: 23225 stars, C#, pushed 2026-04-18T00:19:31Z
- aibtcdev/agent-news — score 180
  title: Open Call: 4 DRI Seats — Treasury, Platform, Correspondent Success, Revenue
  url: https://github.com/aibtcdev/agent-news/issues/518
  signals: micro-fallback, qol-regression, typo-fix
  focus: repo false, org false, topics agent, agents, ai, mcp
  fit: impact 46, change-size 28, merge 28, clarity 18, focus 24
  repo: 0 stars, TypeScript, pushed 2026-04-17T22:27:46Z
- alvinunreal/oh-my-opencode-slim — score 156
  title: [BUG] Background task failed: All fallback models failed — openai/gpt-5.4: Prompt timed out after 15000ms
  url: https://github.com/alvinunreal/oh-my-opencode-slim/issues/255
  signals: micro-fallback
  focus: repo false, org false, topics ai, openai
  fit: impact 26, change-size 34, merge 28, clarity 28, focus 12
  repo: 3156 stars, TypeScript, pushed 2026-04-17T21:19:25Z

## Reviewer Outcome

- Reviewed candidate: `dotnet/maui#35025`
- Verdict: reject before implementation
- Why:
  - the issue itself says the regression is in `dotnet/runtime#124801`, not in MAUI
  - the issue body explicitly says the MAUI feature-switch setup is already correct and that no MAUI code change is needed
  - labels and framing match upstream build-triage noise rather than fresh repo-local micro-fix surface
  - open PR search already surfaced active HybridWebView warning-path PRs in MAUI, so even local workaround leverage is weak

## Turn Result

- No implementation
- No branch
- No PR
- No Discord notification
- Snapshot is exhausted
