# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T06:45:42Z
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 54
- Viable candidates: 6
- Reviewer-ready candidates: 3
- Rejected candidates: 48
- Shortlist size: 3

## Search Errors

- 2026-04-19T06:45:33Z search via gh failed for off-by-one

## Top Shortlist

- google-gemini/gemini-cli — score 170
  title: Gemini failed to open in a temporary path A:\
  url: https://github.com/google-gemini/gemini-cli/issues/25216
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 44, change-size 32, merge 28, clarity 32, focus 6
  repo: 101719 stars, TypeScript, pushed 2026-04-19T00:33:35Z
  verdict: rejected before implementation
  why: duplicate-tainted by `#21975`, mixed with self-upgrade churn in the same issue body, and still not narrowed to one uniquely defensible path-handling fix around hierarchical memory loading
- google-gemini/gemini-cli — score 152
  title: Enhance browser_agent resilience: Automatic session takeover and lock recovery
  url: https://github.com/google-gemini/gemini-cli/issues/22232
  signals: micro-fallback
  focus: repo false, org false, topics agent, ai, mcp
  fit: impact 30, change-size 38, merge 28, clarity 14, focus 18
  repo: 101719 stars, TypeScript, pushed 2026-04-19T00:33:35Z
  verdict: not attacked
  why: weaker than the top head and reads like resilience / feature-spec work, not one broken micro wedge
- mrWheel/DSMRloggerAPI — score 138
  title: ESPHome 2026 :)
  url: https://github.com/mrWheel/DSMRloggerAPI/issues/77
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 16, change-size 32, merge 28, clarity 28, focus 6
  repo: 19 stars, C++, pushed 2026-04-19T06:42:57Z
  verdict: not attacked
  why: off-focus and low leverage relative to the current bar
