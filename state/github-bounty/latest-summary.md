# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T12:40:50Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 53
- Viable candidates: 3
- Reviewer-ready candidates: 3
- Rejected candidates: 50
- Shortlist size: 3

## Search Errors

- 2026-04-17T12:40:39Z search via gh failed for off-by-one

## Top Shortlist

- i18next/next-i18next — score 180
  title: Docs: README getting current langage from getT is incorrect
  url: https://github.com/i18next/next-i18next/issues/2340
  signals: locale-output, micro-default
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 32, merge 22, clarity 28, focus 6
  repo: 6138 stars, TypeScript, pushed 2026-04-08T07:17:06Z
- llvm/llvm-project — score 156
  title: Clang fails to resolve namespace alias in dependent member access (Two-Phase Lookup divergence from GCC)
  url: https://github.com/llvm/llvm-project/issues/190146
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 32, merge 28, clarity 32, focus 6
  repo: 37906 stars, LLVM, pushed 2026-04-17T12:36:04Z
- larksuite/cli — score 142
  title: Feature request: Support delete or replace attachment files in records
  url: https://github.com/larksuite/cli/issues/543
  signals: typo-fix
  focus: repo false, org false, topics ai
  fit: impact 14, change-size 38, merge 28, clarity 28, focus 6
  repo: 8121 stars, Go, pushed 2026-04-17T12:24:32Z

## Follow-up Review

- Reviewed at: 2026-04-17T14:40:28+02:00
- Finder picked exactly one candidate for attack: `i18next/next-i18next#2340`
- Reviewer verdict: reject before implementation
- Exact reason: the top-ranked issue is explicitly a README/example correction, not a repo-code micro bug fix. The remaining shortlist tails are worse on category alone: one is an obviously non-micro compiler correctness bug and one is explicit feature work.
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted
