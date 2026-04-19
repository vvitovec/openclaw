# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T05:00:45Z
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 50
- Viable candidates: 7
- Reviewer-ready candidates: 5
- Rejected candidates: 43
- Shortlist size: 3

## Search Errors

- 2026-04-19T05:00:36Z search via gh failed for off-by-one

## Top Shortlist

- highesttt/matrix-line-messenger — score 172
  title: bug: 🐛 E2EE decryption failures — missing sender keys & malformed peer key
  url: https://github.com/highesttt/matrix-line-messenger/issues/121
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 46, change-size 32, merge 28, clarity 32, focus 6
  repo: 24 stars, Go, pushed 2026-04-15T23:22:37Z
- AdguardTeam/AdguardFilters — score 166
  title: www.theweathernetwork.com
  url: https://github.com/AdguardTeam/AdguardFilters/issues/229249
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 40, change-size 32, merge 28, clarity 32, focus 6
  repo: 4238 stars, Adblock Filter List, pushed 2026-04-18T19:18:11Z
- AdguardTeam/AdguardFilters — score 156
  title: gameboost.com
  url: https://github.com/AdguardTeam/AdguardFilters/issues/229230
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 40, change-size 32, merge 28, clarity 22, focus 6
  repo: 4238 stars, Adblock Filter List, pushed 2026-04-18T19:18:11Z

- Review result: rejected before implementation
- Reviewed candidate: `highesttt/matrix-line-messenger#121`
- Rejection reason: the issue is real, but it explicitly bundles two distinct E2EE decryption failures with multiple valid fix paths, including sender-key recovery, group-member key prefetch, peer-key parser narrowing, and stricter invalid-key rejection. That is multi-cause crypto/session recovery work, not a defendable micro bounty. The remaining shortlist tails were weaker off-focus filter reports.
