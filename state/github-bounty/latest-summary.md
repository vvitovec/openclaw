# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T22:00:11Z
- Scout mode: curl-public
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 0
- Candidate pool: 50
- Viable candidates: 4
- Reviewer-ready candidates: 2
- Rejected candidates: 46
- Shortlist size: 2

## Top Shortlist

- anthropics/claude-code — score 156
  title: Stop hook systemMessage JSON not rendered as visible Line in v2.1.114 (plugin-scope dispatch)
  url: https://github.com/anthropics/claude-code/issues/50542
  signals: qol-regression
  focus: repo false, org false, topics ai
  fit: impact 44, change-size 32, merge 28, clarity 18, focus 6
  repo: 115557 stars, Shell, pushed 2026-04-18T01:34:30Z
- mozilla/sumo — score 118
  title: Switching language from localized KB via footer can still produce 404
  url: https://github.com/mozilla/sumo/issues/2988
  signals: locale-output
  focus: repo false, org false, topics none
  fit: impact 16, change-size 38, merge 16, clarity 32, focus 0
  repo: 22 stars, unknown, pushed 2026-02-12T16:47:12Z

## Review outcome

- No candidate survived reviewer
- `anthropics/claude-code#50542` was the only head worth a direct glance, but public repo inspection of current `main` exposed producer-side `systemMessage` hook code and examples rather than the claimed terminal/UI persistence path, so repo ownership stayed hidden-surface ambiguous
- the observed bug is also transient-render behavior rather than one stable broken branch, which further weakens the one-file micro patch thesis
- `mozilla/sumo#2988` remained off-focus and lower leverage, so there was no reason to mine further tails after the top head already failed on ownership
