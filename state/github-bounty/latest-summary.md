# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T02:02:40Z
- Reviewed at: 2026-04-18T04:08:00+02:00
- Scout mode: gh-auth
- Search window start: 2026-03-28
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

- 2026-04-18T02:02:30Z search via gh failed for off-by-one

## Top Shortlist

- gastownhall/gastown — score 198
  title: Bug: /handoff skill confirmation prompt blocks autonomous agents (Deacon, polecats, etc.)
  url: https://github.com/gastownhall/gastown/issues/3673
  signals: micro-default
  focus: repo false, org false, topics agent, agents, ai
  fit: impact 60, change-size 32, merge 28, clarity 32, focus 18
  repo: 14257 stars, Go, pushed 2026-04-15T21:50:33Z
- dotnet/runtime — score 148
  title: [8.0] JIT regression: DevDiv_255294.sh assert failed
  url: https://github.com/dotnet/runtime/issues/111752
  signals: qol-regression
  focus: repo false, org false, topics ai
  fit: impact 44, change-size 28, merge 28, clarity 22, focus 6
  repo: 17812 stars, C#, pushed 2026-04-18T01:31:25Z

## Reviewer Outcome

- Reviewed candidate: `gastownhall/gastown#3673`
- Verdict: APPROVE
- Why it survived:
  - direct public code inspection narrowed the failing surface to the embedded Claude handoff template at `internal/templates/commands/bodies/handoff.md`
  - the actual fix stayed micro and local: remove the redundant interactive confirmation, keep `gt handoff -y`, add one focused regression test
  - public role templates already describe autonomous execution without waiting, so the shipped confirmation prompt was in direct conflict with repo behavior
  - no open PR or soft-claim collision was found

## Tail Review After PR

- Reviewed remaining candidate: `dotnet/runtime#111752`
- Verdict: reject before implementation
- Why:
  - labels and issue shape mark it as long-running CI/build triage, not a crisp user bug
  - public comments still debate root cause, including memory-pressure / SIGKILL explanations
  - the failing surface stays broad across ReadyToRun and JIT infrastructure instead of collapsing to one micro patch

## Fresh-Window Decision

- Snapshot age check: still within the 45-minute gate at decision time
- Finder result: no candidate worth implementation
- Why:
  - the only shipped-worthy item from this snapshot already became PR `#3674`
  - the only remaining shortlist tail was already explicitly rejected
  - no materially new public evidence appeared to reopen any rejected path

## Turn Result

- No new implementation
- No new branch
- No new PR
- No new Discord notification
- Existing PR from this snapshot remains: https://github.com/gastownhall/gastown/pull/3674
- Snapshot remains exhausted
