# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T21:00:13Z
- Scout mode: curl-public
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 0
- Candidate pool: 53
- Viable candidates: 6
- Reviewer-ready candidates: 2
- Rejected candidates: 47
- Shortlist size: 2

## Top Shortlist

- marcusquinn/aidevops — score 176
  title: t2219: fix(ci): issue-sync.yml title-fallback applies status:done to non-parent issues referenced via `For #NNN`
  url: https://github.com/marcusquinn/aidevops/issues/19719
  signals: qol-regression
  focus: repo false, org false, topics agent, agents, ai
  fit: impact 52, change-size 28, merge 28, clarity 22, focus 18
  repo: 195 stars, Shell, pushed 2026-04-18T20:55:47Z
- ptitSeb/box64 — score 166
  title: Possible regression with newer libgcc versions
  url: https://github.com/ptitSeb/box64/issues/3794
  signals: qol-regression
  focus: repo false, org false, topics ai
  fit: impact 44, change-size 32, merge 28, clarity 28, focus 6
  repo: 5345 stars, C, pushed 2026-04-18T18:57:22Z

## Review outcome

- No candidate survived reviewer
- `marcusquinn/aidevops#19719` was the only head worth a direct glance, but owner follow-up on the issue itself says the initially proposed `For/Ref` exclusion is insufficient because title-fallback can also hit unrelated issues outside the PR body's `For` set when task IDs collide
- the same thread already has active collaborator dispatch claims and worker escalation, so soft-claim / merge-path collision pressure is high even before implementation
- `ptitSeb/box64#3794` remained off-focus native runtime regression work, so there was no reason to mine further tails after the top head already failed on scope and collision risk
- Fresh-window recheck at `2026-04-18T21:20:28Z`, still no change
