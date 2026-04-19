# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T04:20:46Z
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 52
- Viable candidates: 9
- Reviewer-ready candidates: 2
- Rejected candidates: 43
- Shortlist size: 2

## Search Errors

- 2026-04-19T04:20:37Z search via gh failed for off-by-one

## Top Shortlist

- anthropics/claude-code — score 176
  title: bwrap launcher uses --bind for optional hardware paths (/opt/cuda*); fails on systems without CUDA installed
  url: https://github.com/anthropics/claude-code/issues/50632
  signals: qol-regression
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 32, merge 28, clarity 22, focus 6
  repo: 115617 stars, Shell, pushed 2026-04-18T01:34:30Z
- fitlab-ai/agent-infra — score 138
  title: bug(test): windows 基线测试存在问题
  url: https://github.com/fitlab-ai/agent-infra/issues/190
  signals: micro-default, micro-fallback
  focus: repo false, org false, topics agent, agents, ai
  fit: impact 22, change-size 24, merge 28, clarity 14, focus 18
  repo: 51 stars, JavaScript, pushed 2026-04-18T14:03:28Z

- Review result: rejected before implementation
- Reviewed candidate: `anthropics/claude-code#50632`
- Rejection reason: the issue report is crisp and the fix sketch sounds tiny, but current public repo inspection still does not expose any checked-in launcher, bubblewrap, or sandbox-bind source containing `/opt/cuda*`, `/opt/rocm*`, `bwrap`, or `--bind` logic. That makes repo ownership and patch verification too fuzzy for a defendable micro bounty. The remaining shortlist tail was weaker and did not justify mining further.
