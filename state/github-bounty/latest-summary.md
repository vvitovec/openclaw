# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T21:20:43Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 56
- Viable candidates: 14
- Reviewer-ready candidates: 10
- Rejected candidates: 42
- Shortlist size: 3

## Search Errors

- 2026-04-17T21:20:33Z search via gh failed for off-by-one

## Top Shortlist

- anthropics/claude-code — score 192
  title: [BUG] Window goes blank after laptop sleep/wake; session state is already persisted and could be restored without restart #ux
  url: https://github.com/anthropics/claude-code/issues/49987
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 60, change-size 32, merge 28, clarity 32, focus 12
  repo: 115237 stars, Shell, pushed 2026-04-17T19:34:41Z
- anthropics/claude-code — score 182
  title: [BUG] Thinking blocks not visible in UI with Claude Opus 4.7
  url: https://github.com/anthropics/claude-code/issues/50171
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 38, merge 28, clarity 32, focus 12
  repo: 115237 stars, Shell, pushed 2026-04-17T19:34:41Z
- James-Yu/LaTeX-Workshop — score 178
  title: Internal PDF viewer render blank page with animations
  url: https://github.com/James-Yu/LaTeX-Workshop/issues/4855
  signals: micro-default
  focus: repo false, org false, topics agent, ai
  fit: impact 60, change-size 32, merge 28, clarity 18, focus 12
  repo: 11992 stars, TypeScript, pushed 2026-04-17T21:15:08Z

## Follow-up Review

- Reviewed at: 2026-04-17T23:22:00+02:00
- Finder picked exactly one candidate for attack: `anthropics/claude-code#49987`
- Reviewer verdict: reject before implementation
- Exact reason: duplicate-tainted desktop-app bug with no clear patch anchor in public repo code
- Evidence that killed it:
  - duplicate automation points to `#23637`, `#21803`, and `#49551`
  - issue targets blank-window behavior inside the Windows desktop app after sleep/wake
  - reporter's fix sketch is still inference about reconnect/render-state behavior, not repo-anchored code evidence
  - direct PR search found no exact open PR, but repo ownership and patch anchoring still failed the bar
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted

## Additional Follow-up Review

- Reviewed at: 2026-04-17T23:40:26+02:00
- Freshness gate result: snapshot still only about 20 minutes old
- Finder decision: do not rerun research
- Reviewer decision: do not recycle weaker shortlist tails from an already exhausted snapshot
- Exact reason: no new public evidence appeared, and the top candidate remains duplicate-tainted with no clear public-code patch anchor
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
