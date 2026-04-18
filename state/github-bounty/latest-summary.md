# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T00:43:04Z
- Reviewed at: 2026-04-18T02:44:00+02:00
- Scout mode: gh-auth
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 50
- Viable candidates: 4
- Reviewer-ready candidates: 2
- Rejected candidates: 46
- Shortlist size: 2

## Search Errors

- 2026-04-18T00:42:54Z search via gh failed for off-by-one

## Top Shortlist

- FreeCAD/FreeCAD — score 136
  title: Closing tab with a document that has links creates more tabs of linked documents
  url: https://github.com/FreeCAD/FreeCAD/issues/15682
  signals: locale-output, micro-default
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 34, merge 28, clarity 14, focus 6
  repo: 30422 stars, C++, pushed 2026-04-17T20:17:58Z
- FreeCAD/FreeCAD — score 134
  title: Sketcher: Discrete degrees of freedom not counted – under-determined sketches are reported to have 0 degrees of freedom
  url: https://github.com/FreeCAD/FreeCAD/issues/15850
  signals: locale-output
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 28, merge 28, clarity 22, focus 6
  repo: 30422 stars, C++, pushed 2026-04-17T20:17:58Z

## Reviewer Outcome

- Reviewed candidate: `FreeCAD/FreeCAD#15682`
- Verdict: reject before implementation
- Why:
  - the issue is stale, opened in 2024 and still labeled `Status: Stale`
  - the thread contains only stale-bot nudges plus user confirmations, with no maintainer narrowing toward a fix file or root cause
  - the symptom sits in broad core document-tab and linked-document lifecycle behavior, not one obviously micro local surface
  - open PR search already showed nearby interfile-link workflow traffic in the repo, including `#29360`, which adds merge-path noise

## Turn Result

- No implementation
- No branch
- No PR
- No Discord notification
- Snapshot is exhausted
