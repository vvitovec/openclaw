# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T18:00:42Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 53
- Viable candidates: 7
- Reviewer-ready candidates: 2
- Rejected candidates: 46
- Shortlist size: 2

## Search Errors

- 2026-04-17T18:00:33Z search via gh failed for off-by-one

## Top Shortlist

- anthropics/claude-code — score 182
  title: [BUG] personal skills not visible to Claude on web
  url: https://github.com/anthropics/claude-code/issues/50058
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 38, merge 28, clarity 32, focus 12
  repo: 115205 stars, Shell, pushed 2026-04-16T19:55:41Z
- jamiepine/voicebox — score 182
  title: Qwen3-TTS 1.7B still requires internet for generation despite model being loaded (regression from #150)
  url: https://github.com/jamiepine/voicebox/issues/462
  signals: qol-regression
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 32, merge 28, clarity 28, focus 6
  repo: 19669 stars, TypeScript, pushed 2026-04-17T06:31:31Z

## Follow-up Review

- Reviewed at: 2026-04-17T20:06:00+02:00
- Finder picked exactly one candidate for attack: `anthropics/claude-code#50058`
- Reviewer verdict: reject before implementation
- Exact reason: the issue is a vague web-only personal-skills visibility complaint with no logs, no concrete repro, and no credible micro-fix anchor
- Evidence that killed it:
  - issue is explicitly about the web interface and personal skills in the customize tab
  - no logs were provided
  - no concrete last-working version was provided
  - reproduction is only asking Claude to pull personal skills, which does not narrow the failing layer
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted

## Follow-up Freshness Check

- Checked at: 2026-04-17T20:04:01+02:00
- Decision: no rerun
- Reason: snapshot `2026-04-17T18:00:42Z` was still inside the 45-minute freshness window and no new public evidence justified re-opening exhausted tails
