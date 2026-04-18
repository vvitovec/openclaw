# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T22:15:47Z
- Scout mode: gh-auth
- Search window start: 2026-03-28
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

- 2026-04-18T22:15:36Z search via gh failed for off-by-one

## Top Shortlist

- google-gemini/gemini-cli — score 170
  title: Gemini failed to open in a temporary path A:\
  url: https://github.com/google-gemini/gemini-cli/issues/25216
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 44, change-size 32, merge 28, clarity 32, focus 6
  repo: 101692 stars, TypeScript, pushed 2026-04-18T20:00:33Z
- anomalyco/opencode — score 146
  title: [BUG] OpenCode Beta is cooked on Windows
  url: https://github.com/anomalyco/opencode/issues/23349
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 32, merge 28, clarity 22, focus 6
  repo: 145504 stars, TypeScript, pushed 2026-04-18T22:05:00Z
- dataxid/dataxid-python — score 116
  title: Column statistics are non-deterministic, same data produces different results each run
  url: https://github.com/dataxid/dataxid-python/issues/15
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 0, change-size 32, merge 28, clarity 22, focus 6
  repo: 17 stars, Python, pushed 2026-04-13T17:24:06Z

## Review outcome

- No candidate survived reviewer
- `google-gemini/gemini-cli#25216` was the only head worth a direct glance, but the issue already has duplicate pressure via linked `#21975` and still widens across Windows virtual-drive behavior, self-upgrade churn, and hierarchical-memory initialization rather than one isolated micro fix
- nearby open PR and issue context also leave multiple plausible fix paths alive, so certainty stayed too low for implementation
- the remaining shortlist tails were weaker and did not justify further mining after the top head already failed on ambiguity and collision risk
- Fresh-window recheck at `2026-04-18T23:00:27Z`, still no change
