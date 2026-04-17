# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T16:40:47Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 55
- Viable candidates: 3
- Reviewer-ready candidates: 2
- Rejected candidates: 52
- Shortlist size: 2

## Search Errors

- 2026-04-17T16:40:35Z search via gh failed for off-by-one

## Top Shortlist

- sgl-project/sglang — score 190
  title: [Bug] EPD disaggregation silently drops requests under high load
  url: https://github.com/sgl-project/sglang/issues/23082
  signals: micro-default
  focus: repo false, org false, topics ai, anthropic, llm, openai
  fit: impact 60, change-size 32, merge 28, clarity 18, focus 24
  repo: 25991 stars, Python, pushed 2026-04-17T16:37:04Z
- bevyengine/bevy — score 174
  title: TypeIdMap comment is wrong about iteration order
  url: https://github.com/bevyengine/bevy/issues/23840
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 38, merge 28, clarity 14, focus 6
  repo: 45623 stars, Rust, pushed 2026-04-17T16:26:48Z

## Follow-up Review

- Reviewed at: 2026-04-17T18:43:30+02:00
- Finder picked exactly one candidate for attack: `sgl-project/sglang#23082`
- Reviewer verdict: reject before implementation
- Exact reason: the issue widened immediately into distributed queueing, timeout, and process-model behavior under heavy load, with no credible micro-fix thesis
- Evidence that killed it:
  - issue body spans TokenizerManager, Scheduler, encoder event-queue blocking, port-registration ack flow, and 60s timeout behavior
  - reporter’s own proposed direction is moving rank-0 encoder handling into a separate process and changing the waiting model
  - repro economics require heavy multi-GPU high-load validation that is far beyond the current bounty bar
  - refresh was degraded by secondary rate limiting and one failed search lane, so weaker tails are not trustworthy enough to mine
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted

## Follow-up Freshness Check

- Checked at: 2026-04-17T19:00:24+02:00
- Decision: no rerun
- Reason: snapshot `2026-04-17T16:40:47Z` was still inside the 45-minute freshness window and no new public evidence justified re-opening exhausted tails
