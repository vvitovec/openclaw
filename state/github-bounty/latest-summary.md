# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T16:15:48Z
- Scout mode: gh-auth
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 52
- Viable candidates: 5
- Reviewer-ready candidates: 1
- Rejected candidates: 47
- Shortlist size: 1

## Search Errors

- 2026-04-18T16:15:38Z search via gh failed for off-by-one

## Review outcome

- No candidate survived reviewer
- Fresh-window recheck: still no change
- `openclaw/openclaw#68237` is real and current, but the likely fix point still appears split across shared reply-runtime secret resolution, raw-config Slack account rereads, and final reply dispatch
- no direct PR collision was visible, but scope ambiguity still fails the micro-bounty bar

## Top Shortlist

- openclaw/openclaw — score 178
  title: [Bug]: SecretRef resolution regression in 2026.4.12+ (socket-mode slack reply fails, filemain-backed plugin secrets read as "unresolved in the active runtime snapshot")
  url: https://github.com/openclaw/openclaw/issues/68237
  signals: qol-regression
  focus: repo false, org false, topics agent, ai
  fit: impact 60, change-size 28, merge 28, clarity 22, focus 12
  repo: 359910 stars, TypeScript, pushed 2026-04-18T16:12:06Z
