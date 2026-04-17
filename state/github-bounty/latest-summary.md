# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T16:23:05Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 54
- Viable candidates: 11
- Reviewer-ready candidates: 7
- Rejected candidates: 43
- Shortlist size: 3

## Search Errors

- 2026-04-17T16:22:54Z search via gh failed for off-by-one

## Top Shortlist

- anthropics/claude-code — score 186
  title: [BUG] Custom keybindings in Chat context silently ignored since v2.1.105–2.1.107 (regression from 2.1.104)
  url: https://github.com/anthropics/claude-code/issues/50020
  signals: qol-regression
  focus: repo false, org false, topics anthropic
  fit: impact 60, change-size 32, merge 28, clarity 32, focus 6
  repo: 115187 stars, Shell, pushed 2026-04-16T19:55:41Z
- anthropics/claude-code — score 182
  title: [BUG] Regression: /plugin command not recognized in v1.3109.0 on macOS
  url: https://github.com/anthropics/claude-code/issues/46642
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 38, merge 28, clarity 32, focus 12
  repo: 115187 stars, Shell, pushed 2026-04-16T19:55:41Z
- intel/compute-runtime — score 176
  title: USM device allocation fails with UR_RESULT_ERROR_OUT_OF_DEVICE_MEMORY when Level Zero context spans 2 discrete Arc A770 GPUs (regression from 25.40 to 26.09)
  url: https://github.com/intel/compute-runtime/issues/916
  signals: micro-default, qol-regression
  focus: repo false, org false, topics ai
  fit: impact 56, change-size 32, merge 28, clarity 22, focus 6
  repo: 1370 stars, C++, pushed 2026-04-17T14:43:29Z

## Follow-up Review

- Reviewed at: 2026-04-17T18:33:00+02:00
- Finder picked exactly one candidate for attack: `anthropics/claude-code#50020`
- Reviewer verdict: reject before implementation
- Exact reason: duplicate pressure and public-code ambiguity widened it from a crisp repro into a repeated TUI/keybinding regression with no obvious local micro-fix anchor
- Evidence that killed it:
  - GitHub Actions immediately flagged likely duplicate `#48023`
  - issue `#48023` is itself still open but labeled `duplicate` after being linked to older keybinding issues
  - quick public code skim surfaced only changelog entries for repeated keybinding fixes/regressions, not one obvious implementation file to patch
  - refresh was degraded by secondary rate limiting and one failed search lane, so weaker tails are not trustworthy enough to mine
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted
