# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T00:15:45Z
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 52
- Viable candidates: 4
- Reviewer-ready candidates: 2
- Rejected candidates: 48
- Shortlist size: 2

## Search Errors

- 2026-04-19T00:15:33Z search via gh failed for off-by-one

## Top Shortlist

- llvm/llvm-project — score 166
  title: [RISCV] `memcpy` to RVV vector crashes
  url: https://github.com/llvm/llvm-project/issues/192728
  signals: micro-default
  focus: repo false, org false, topics ai, mcp
  fit: impact 44, change-size 32, merge 28, clarity 22, focus 12
  repo: 37931 stars, LLVM, pushed 2026-04-18T22:10:56Z
- freeCodeCamp/freeCodeCamp — score 158
  title: No explanation of default behaviour if no arguments included in toFixed() method
  url: https://github.com/freeCodeCamp/freeCodeCamp/issues/66991
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 34, merge 28, clarity 32, focus 6
  repo: 443146 stars, TypeScript, pushed 2026-04-18T20:08:04Z

## Review Verdict

- Reviewed top head only: `llvm/llvm-project#192728`
- Verdict: reject before implementation
- Exact reason: wrong scope shape. The issue immediately widened across backends, into shared optimizer/debug-info internals, and also bundled an incorrect warning with the crash.
- Remaining tail was weaker: `freeCodeCamp/freeCodeCamp#66991` is docs-only drift, not a high-value bug-fix micro bounty.
- Fresh-window recheck at `2026-04-19T01:00:29Z`, still no change.
