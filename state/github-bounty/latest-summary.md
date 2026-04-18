# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T00:00:44Z
- Reviewed at: 2026-04-18T02:06:00+02:00
- Scout mode: gh-auth
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 54
- Viable candidates: 6
- Reviewer-ready candidates: 1
- Rejected candidates: 48
- Shortlist size: 1

## Search Errors

- 2026-04-18T00:00:34Z search via gh failed for off-by-one

## Top Shortlist

- clubcode-uf/VoyageIQ — score 178
  title: Add a global error handler and request validation middleware (#14)
  url: https://github.com/clubcode-uf/VoyageIQ/issues/16
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 46, change-size 38, merge 28, clarity 32, focus 6
  repo: 1 stars, TypeScript, pushed 2026-04-16T21:51:02Z

## Reviewer Outcome

- Reviewed candidate: `clubcode-uf/VoyageIQ#16`
- Verdict: reject before implementation
- Why:
  - the issue is explicit feature/build work for global error handling, validation middleware behavior, and route-wide consistency changes
  - the issue body asks for multiple coordinated additions and rewrites, not one small corrective patch
  - current public repo layout appears TypeScript-based while the issue text references FastAPI/Python files, which weakens repo-surface alignment
  - no PR collision was required to reject; category and scope alone fail the bar

## Turn Result

- No implementation
- No branch
- No PR
- No Discord notification
- Snapshot is exhausted
