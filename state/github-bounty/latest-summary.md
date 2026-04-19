# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-19T05:40:50Z
- Scout mode: gh-auth
- Search window start: 2026-03-29
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 1
- Candidate pool: 53
- Viable candidates: 6
- Reviewer-ready candidates: 4
- Rejected candidates: 47
- Shortlist size: 3

## Search Errors

- 2026-04-19T05:40:41Z search via gh failed for off-by-one

## Top Shortlist

- anthropics/claude-code — score 196
  title: [BUG] Claude Agent OAuth sign-in fails in Xcode 26.3 for Enterprise SSO — browser completes but Xcode never receives callback
  url: https://github.com/anthropics/claude-code/issues/39189
  signals: qol-regression
  focus: repo false, org false, topics agent, ai, anthropic
  fit: impact 60, change-size 34, merge 28, clarity 32, focus 18
  repo: 115628 stars, Shell, pushed 2026-04-18T01:34:30Z
- elastic/elasticsearch — score 156
  title: [CI] SynonymsManagementAPIServiceTests testPutSynonymRuleUpgradeGuardRejectsOnOldCluster failing
  url: https://github.com/elastic/elasticsearch/issues/146743
  signals: locale-output
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 32, merge 28, clarity 32, focus 6
  repo: 76538 stars, Java, pushed 2026-04-19T05:36:07Z
- elastic/elasticsearch — score 156
  title: [CI] InboundAggregatorTests testInboundUnknownAction failing
  url: https://github.com/elastic/elasticsearch/issues/146744
  signals: locale-output
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 32, merge 28, clarity 32, focus 6
  repo: 76538 stars, Java, pushed 2026-04-19T05:36:07Z

- Review result: rejected before implementation
- Reviewed candidate: `anthropics/claude-code#39189`
- Rejection reason: the symptom is crisp, but it is explicitly an Xcode IDE OAuth callback flow under `area:ide`, current public repo inspection did not expose a clearly owned checked-in Xcode or IDE callback handler, and the issue already carries duplicate pressure from `#10237` plus follow-up comments showing behavior drift across Xcode versions. The remaining shortlist tails were weaker off-focus Elasticsearch CI failures.
