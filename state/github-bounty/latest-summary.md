# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T05:22:48Z
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 50
- Viable candidates: 4
- Reviewer-ready candidates: 2
- Rejected candidates: 46
- Shortlist size: 2

## Search Errors

- 2026-04-19T05:22:40Z search via gh failed for off-by-one

## Top Shortlist

- marcusquinn/aidevops — score 180
  title: bug(claim-task-id): CAS retry exhaustion causes silent +100 offset drift on .task-counter
  url: https://github.com/marcusquinn/aidevops/issues/19880
  signals: micro-fallback, qol-regression
  focus: repo false, org false, topics agent, agents, ai
  fit: impact 52, change-size 28, merge 28, clarity 22, focus 18
  repo: 198 stars, Shell, pushed 2026-04-19T04:49:34Z
- BentoBoxWorld/AOneBlock — score 148
  title: Empty placeholders
  url: https://github.com/BentoBoxWorld/AOneBlock/issues/499
  signals: locale-output, micro-default
  focus: repo false, org false, topics none
  fit: impact 22, change-size 38, merge 28, clarity 28, focus 0
  repo: 90 stars, Java, pushed 2026-04-18T22:11:05Z

- Review result: rejected before implementation
- Reviewed candidate: `marcusquinn/aidevops#19880`
- Rejection reason: the bug is real and repo-owned, but the issue itself still proposes multiple materially different remedies, including retry-budget expansion, changing CAS exhaustion into a hard failure instead of offline fallback, and a larger bulk-claim optimization. The issue also already has active collaborator dispatch / worker audit comments on the exact issue, which is a soft-claim collision under the current bar. The remaining shortlist tail was weaker and off-focus.
