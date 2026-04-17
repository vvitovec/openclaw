# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-17T17:20:43Z
- Scout mode: gh-auth
- Search window start: 2026-03-27
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 52
- Viable candidates: 6
- Reviewer-ready candidates: 3
- Rejected candidates: 46
- Shortlist size: 3

## Search Errors

- 2026-04-17T17:20:33Z search via gh failed for off-by-one

## Top Shortlist

- mozilla-mobile/firefox-ios — score 192
  title: [Homepage Stories] Hero image on stories cards sometimes appears very small
  url: https://github.com/mozilla-mobile/firefox-ios/issues/33141
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 60, change-size 38, merge 28, clarity 32, focus 6
  repo: 12883 stars, Swift, pushed 2026-04-17T16:12:00Z
- misskey-dev/misskey — score 180
  title: Dependency Dashboard
  url: https://github.com/misskey-dev/misskey/issues/15478
  signals: locale-output
  focus: repo false, org false, topics agent, ai, llm
  fit: impact 60, change-size 32, merge 28, clarity 22, focus 18
  repo: 11123 stars, TypeScript, pushed 2026-04-17T17:20:11Z
- JuliaIO/HDF5.jl — score 174
  title: HDF5.jl 0.17.3 crashes with external Intel MPI in pure MPI+HDF5 script; 0.17.2 passes
  url: https://github.com/JuliaIO/HDF5.jl/issues/1226
  signals: qol-regression
  focus: repo false, org false, topics ai
  fit: impact 52, change-size 32, merge 28, clarity 28, focus 6
  repo: 411 stars, Julia, pushed 2026-04-13T04:24:55Z

## Follow-up Review

- Reviewed at: 2026-04-17T19:26:00+02:00
- Finder picked exactly one candidate for attack: `mozilla-mobile/firefox-ios#33141`
- Reviewer verdict: reject before implementation
- Exact reason: the issue is an intermittent fast-scroll image-sizing glitch with sparse environment info, active non-repro evidence, and no credible micro-fix anchor
- Evidence that killed it:
  - repro depends on stories refresh timing plus fast scrolling
  - issue body leaves device, build version, and first-seen version as `N/A`
  - another tester explicitly reported they could not reproduce it
  - public evidence does not narrow the fault below a broad async image-loading / layout-timing surface
- Outcome: no implementer activation, no final-validator pass, no PR, no notification
- Snapshot status: exhausted

## Follow-up Freshness Check

- Checked at: 2026-04-17T19:40:28+02:00
- Decision: no rerun
- Reason: snapshot `2026-04-17T17:20:43Z` was still inside the 45-minute freshness window and no new public evidence justified re-opening exhausted tails
