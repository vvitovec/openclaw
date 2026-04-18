# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T09:40:11Z
- Scout mode: curl-public
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 0
- Candidate pool: 56
- Viable candidates: 5
- Reviewer-ready candidates: 3
- Rejected candidates: 51
- Shortlist size: 3

## Review outcome

- No candidate survived reviewer
- Fresh-window recheck: still no change
- Second fresh-window recheck: still no change
- `anthropics/claude-code#50322` widens into PNG canonicalization or API-side image decoding, plus duplicate pressure
- `anthropics/claude-code#50336` is a generic Claude App crash report, not a narrow repo-owned bug surface
- `CherryHQ/cherry-studio#14368` is broad scheduler/process-lifecycle behavior, not a micro patch target

## Top Shortlist

- anthropics/claude-code — score 182
  title: [BUG] Image paste via X11 CLIPBOARD creates chip but API returns 400 'Could not process image' on Linux/Xvfb (Claude Code 2.1.114)
  url: https://github.com/anthropics/claude-code/issues/50322
  signals: micro-default
  focus: repo false, org false, topics agent, ai
  fit: impact 60, change-size 32, merge 28, clarity 22, focus 12
  repo: 115389 stars, Shell, pushed 2026-04-18T01:34:30Z
- anthropics/claude-code — score 176
  title: [BUG] Crash Claude App
  url: https://github.com/anthropics/claude-code/issues/50336
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 32, merge 28, clarity 32, focus 12
  repo: 115389 stars, Shell, pushed 2026-04-18T01:34:30Z
- CherryHQ/cherry-studio — score 154
  title: [Bug]:  Windows 开机后 Cherry Studio 后台定时任务反复激活 Python 型 MCP server，导致 Explorer 卡死和 CPU 飙升
  url: https://github.com/CherryHQ/cherry-studio/issues/14368
  signals: micro-fallback
  focus: repo false, org false, topics agent, ai, mcp
  fit: impact 30, change-size 32, merge 28, clarity 18, focus 18
  repo: 43743 stars, TypeScript, pushed 2026-04-18T09:32:21Z
