# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T22:00:43Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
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

- 2026-04-17T22:00:33Z search via gh failed for off-by-one

## Top Shortlist

- github/copilot-cli — score 192
  title: @github/copilot@1.0.31 native binary (copilot-darwin-arm64) crashes with SIGSEGV on macOS arm64, CLI exits silently with no output
  url: https://github.com/github/copilot-cli/issues/2812
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 38, merge 28, clarity 32, focus 6
  repo: 10130 stars, Shell, pushed 2026-04-17T21:51:47Z
- edwardtfn/NSPanel-Easy — score 138
  title: `Bug` Issues with nspanel_esphome_addon_display_light.yaml
  url: https://github.com/edwardtfn/NSPanel-Easy/issues/136
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 22, change-size 32, merge 28, clarity 22, focus 6
  repo: 61 stars, C++, pushed 2026-04-17T21:53:20Z

## Follow-up Review

- Reviewed at: 2026-04-18T00:02:00+02:00
- Finder picked exactly one candidate for attack: `github/copilot-cli#2812`
- Reviewer verdict: reject before implementation
- Exact reason: native-binary crash with no clear patch anchor in public repo code
- Evidence that killed it:
  - issue reports SIGSEGV in `@github/copilot-darwin-arm64`
  - public `github/copilot-cli` repo clone surfaced mostly install/docs/workflow files
  - no exposed native runtime source or clear wrapper implementation file was visible for a defensible micro patch
  - direct PR search found no exact open PR, but repo ownership still failed the bar
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted
