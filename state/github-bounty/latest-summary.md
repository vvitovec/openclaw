# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T01:40:48Z
- Reviewed at: 2026-04-18T03:41:00+02:00
- Scout mode: gh-auth
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 55
- Viable candidates: 7
- Reviewer-ready candidates: 3
- Rejected candidates: 48
- Shortlist size: 3

## Search Errors

- 2026-04-18T01:40:37Z search via gh failed for off-by-one

## Top Shortlist

- google-gemini/gemini-cli — score 190
  title: BUG: `codebase_investigator` Agent Fails to Initialize in Gemini CLI
  url: https://github.com/google-gemini/gemini-cli/issues/17648
  signals: micro-fallback
  focus: repo false, org false, topics agent, ai
  fit: impact 60, change-size 38, merge 28, clarity 32, focus 12
  repo: 101602 stars, TypeScript, pushed 2026-04-18T01:33:46Z
- anthropics/claude-code — score 182
  title: [BUG] Opus 4.7 Hallucinations
  url: https://github.com/anthropics/claude-code/issues/50235
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 38, merge 28, clarity 32, focus 12
  repo: 115283 stars, Shell, pushed 2026-04-18T01:34:30Z
- anthropics/claude-code — score 178
  title: [BUG] new sessions will **never** hit a (full)cache
  url: https://github.com/anthropics/claude-code/issues/47098
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 60, change-size 18, merge 28, clarity 32, focus 12
  repo: 115283 stars, Shell, pushed 2026-04-18T01:34:30Z

## Reviewer Outcome

- Reviewed candidate: `google-gemini/gemini-cli#17648`
- Verdict: reject before implementation
- Why:
  - labels include `workstream-rollup` and `🔒 maintainer only`, which already mark the issue as maintainer-owned roadmap/control surface
  - the issue body proposes multiple causes and multiple fix directions rather than one narrowly anchored repo-local defect
  - open PR search already found same-surface fix PR `#23113` plus related agent-path traffic
  - maintainer-reserved issue plus active same-surface PRs makes leverage too low for bounty work

## Turn Result

- No implementation
- No branch
- No PR
- No Discord notification
- Snapshot is exhausted
