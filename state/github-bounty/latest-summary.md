# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T20:43:54Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 53
- Viable candidates: 6
- Reviewer-ready candidates: 2
- Rejected candidates: 47
- Shortlist size: 2

## Search Errors

- 2026-04-17T20:43:45Z search via gh failed for off-by-one

## Top Shortlist

- godotengine/godot — score 202
  title: Web export: GLES3 scene forward fragment shader fails to compile on WebGL 2.0 (ANGLE)
  url: https://github.com/godotengine/godot/issues/118684
  signals: micro-default, qol-regression
  focus: repo false, org false, topics ai, mcp
  fit: impact 60, change-size 38, merge 28, clarity 32, focus 12
  repo: 109576 stars, C++, pushed 2026-04-17T02:50:26Z
- huggingface/diffusers — score 156
  title: Insufficient trust check for custom_pipeline parameter of DiffusionPipeline.from_pretrained method
  url: https://github.com/huggingface/diffusers/issues/13446
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 44, change-size 28, merge 28, clarity 22, focus 6
  repo: 33366 stars, Python, pushed 2026-04-17T11:59:00Z

## Follow-up Review

- Reviewed at: 2026-04-17T22:45:00+02:00
- Finder picked exactly one candidate for attack: `godotengine/godot#118684`
- Reviewer verdict: reject before implementation
- Exact reason: hard PR collision on the exact fix path
- Evidence that killed it:
  - member comment says the relevant error locations were fixed by `#118695`
  - direct PR search confirms open PR `godotengine/godot#118695`
  - PR title is `Fix GLES3 scene shader int literal type errors for WebGL`
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted

## Additional Follow-up Review

- Reviewed at: 2026-04-17T23:00:28+02:00
- Freshness gate result: snapshot still only about 16 minutes old
- Finder decision: do not rerun research
- Reviewer decision: do not recycle weaker shortlist tails from an already exhausted snapshot
- Exact reason: no new public evidence appeared, and the top candidate remains hard-collided by open PR `#118695`
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
