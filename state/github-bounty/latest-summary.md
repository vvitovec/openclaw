# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T06:00:43Z
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 54
- Viable candidates: 5
- Reviewer-ready candidates: 3
- Rejected candidates: 50
- Shortlist size: 3

## Search Errors

- 2026-04-19T06:00:35Z search via gh failed for off-by-one

## Review Outcome

- Top believable head reviewed: `gastownhall/gascity#858`
- Verdict: REJECT before implementation
- Why:
  - repo ownership is plausible and public code supports the alias mismatch symptom
  - but the issue still leaves multiple materially different remedies on an identity-resolution boundary
  - that makes the fix shape policy-ambiguous rather than one uniquely defensible micro patch
  - weaker remaining tails do not beat the current bar

## Top Shortlist

- gastownhall/gascity — score 184 — REVIEWED, REJECTED
  title: bug: gc mail inbox fails for pool workers: GC_ALIAS resolves to pool-template-suffixed identifier that is not on the session bead
  url: https://github.com/gastownhall/gascity/issues/858
  signals: micro-fallback
  focus: repo false, org false, topics agent, ai
  fit: impact 52, change-size 32, merge 28, clarity 32, focus 12
  repo: 268 stars, Go, pushed 2026-04-19T05:57:28Z
  reject: public code supports the symptom, but the issue itself leaves multiple valid fixes, including removing `GC_ALIAS`, persisting alias on bead creation, or adding resolution fallback
- microsoft/vscode-remote-release — score 144
  title: Extension host crashes with "callback not provided" when DISPLAY forwarding target is unreachable
  url: https://github.com/microsoft/vscode-remote-release/issues/11599
  signals: micro-fallback
  focus: repo false, org false, topics ai
  fit: impact 56, change-size 32, merge 16, clarity 18, focus 6
  repo: 4094 stars, Dockerfile, pushed 2026-01-23T10:34:52Z
- openwrt/packages — score 120
  title: ddns-scripts: /usr/lib/ddns/dynamic_dns_updater.sh opc 0 per wiki is a syntax error
  url: https://github.com/openwrt/packages/issues/27737
  signals: typo-fix
  focus: repo false, org false, topics ai
  fit: impact 10, change-size 24, merge 28, clarity 32, focus 6
  repo: 4475 stars, Makefile, pushed 2026-04-18T17:09:20Z
