# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T03:00:50Z
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 54
- Viable candidates: 8
- Reviewer-ready candidates: 5
- Rejected candidates: 46
- Shortlist size: 3

## Search Errors

- 2026-04-19T03:00:40Z search via gh failed for off-by-one

- Generated at: 2026-04-19T03:00:50Z
- Published PR: `openclaw/openclaw#68792`
- Validation verdict: APPROVE
- Why this one survived: current public code still had `cmdCommands: ["npm", "pnpm", "yarn", "npx"]` in `src/process/supervisor/adapters/child.ts`, the issue body named the exact missing `claude` shim root cause, the issue thread was empty, and no matching open PR collision surfaced.
- Verification run:
  - `corepack pnpm install --frozen-lockfile --ignore-scripts`
  - `corepack pnpm exec vitest run src/process/supervisor/adapters/child.test.ts src/process/windows-command.test.ts`
  - result: passed, `2` files and `13` tests green

## Top Shortlist

- openclaw/openclaw — score 204
  title: [Bug]: Windows: spawn claude ENOENT "claude" missing from cmdCommands shim allowlist
  url: https://github.com/openclaw/openclaw/issues/68788
  signals: micro-fallback
  focus: repo false, org false, topics agent, ai, anthropic
  fit: impact 60, change-size 38, merge 28, clarity 32, focus 18
  repo: 360101 stars, TypeScript, pushed 2026-04-19T03:00:45Z
- anthropics/claude-code — score 188
  title: New renderer (CLAUDE_CODE_NO_FLICKER=1): Japanese text clipboard copy garbled on Windows (UTF-8 → CP932 mojibake via OSC 52)
  url: https://github.com/anthropics/claude-code/issues/42417
  signals: locale-output
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 34, merge 28, clarity 32, focus 6
  repo: 115605 stars, Shell, pushed 2026-04-18T01:34:30Z
- anthropics/claude-code — score 182
  title: [BUG] CLAUDE_CODE_NO_FLICKER=1 clipboard mojibake still reproduces on WSL2
  url: https://github.com/anthropics/claude-code/issues/50605
  signals: locale-output
  focus: repo false, org false, topics ai, anthropic
  fit: impact 60, change-size 32, merge 28, clarity 22, focus 12
  repo: 115605 stars, Shell, pushed 2026-04-18T01:34:30Z
