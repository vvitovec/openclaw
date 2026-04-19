# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T02:00:56Z
- Reviewer verdict: REJECT on `openssl/openssl#30895`
- Why: the local fix surface is real, but the value is mostly error-typing fidelity, the exact semantic mapping is not fully settled from public evidence, and the refresh was degraded by GitHub secondary rate limiting.
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 53
- Viable candidates: 6
- Reviewer-ready candidates: 3
- Rejected candidates: 47
- Shortlist size: 3

## Search Errors

- 2026-04-19T02:00:46Z search via gh failed for off-by-one

## Top Shortlist

- openssl/openssl — score 150
  title: `EVP_PKEY_derive_set_peer()` raises `EVP_R_INTERNAL_ERROR` on key-type mismatch instead of a typed error
  url: https://github.com/openssl/openssl/issues/30895
  signals: micro-fallback, qol-regression
  focus: repo false, org false, topics ai
  fit: impact 14, change-size 38, merge 28, clarity 32, focus 6
  repo: 30006 stars, C, pushed 2026-04-17T17:33:36Z
  review: rejected, one-file fix surface but not enough user value or semantic certainty for the current bar, especially in a degraded scan
- helix-editor/helix — score 146
  title: Exits with non-zero error code due to LSP timeouts
  url: https://github.com/helix-editor/helix/issues/15654
  signals: typo-fix
  focus: repo false, org false, topics ai
  fit: impact 14, change-size 38, merge 28, clarity 32, focus 6
  repo: 43996 stars, Rust, pushed 2026-04-15T02:51:45Z
- elastic/elasticsearch — score 146
  title: [CI] RemoteClusterClientTests testRemoteClusterServiceNotEnabled failing
  url: https://github.com/elastic/elasticsearch/issues/146728
  signals: locale-output
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 32, merge 28, clarity 22, focus 6
  repo: 76538 stars, Java, pushed 2026-04-19T01:46:48Z
