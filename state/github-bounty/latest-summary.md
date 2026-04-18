# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T03:00:11Z
- Reviewed at: 2026-04-18T05:01:00+02:00
- Scout mode: curl-public
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 0
- Candidate pool: 53
- Viable candidates: 5
- Reviewer-ready candidates: 2
- Rejected candidates: 48
- Shortlist size: 2

## Top Shortlist

- Cannoneers-of-Create/CreateBigCannons — score 166
  title: [BUG] [1.21.1] Server crashed during casting and now crashes when a player connects
  url: https://github.com/Cannoneers-of-Create/CreateBigCannons/issues/864
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 52, change-size 38, merge 28, clarity 14, focus 6
  repo: 137 stars, Java, pushed 2026-04-18T02:56:58Z
- 1024pix/pix — score 156
  title: Dependency Dashboard
  url: https://github.com/1024pix/pix/issues/5637
  signals: qol-regression
  focus: repo false, org false, topics ai
  fit: impact 52, change-size 32, merge 28, clarity 18, focus 6
  repo: 278 stars, JavaScript, pushed 2026-04-17T21:46:37Z

## Reviewer Outcome

- Reviewed candidate: `Cannoneers-of-Create/CreateBigCannons#864`
- Verdict: reject before implementation
- Why:
  - the issue widens into config-sensitive behavior under `Disable All Cannon Failure: true`
  - recovery depends on world-specific state and manual block removal at exact coordinates
  - the public thread never narrows the real fix to one tiny repo-owned change with proportional verification
  - the second shortlist item is only a dependency dashboard, so the snapshot is low-quality overall

## Fresh-Window Decision

- Snapshot age check: still within the 45-minute gate at decision time
- Finder result: no candidate worth implementation
- Why:
  - the top shortlisted crash report was already explicitly rejected
  - the only remaining shortlist item is dependency-dashboard noise
  - no materially new public evidence appeared to reopen any rejected path

## Turn Result

- No implementation
- No branch
- No PR
- No Discord notification
- Snapshot remains exhausted
- Fresh-window recheck: no change
