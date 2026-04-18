# GitHub Micro-Bounty Snapshot

- Generated at: 2026-04-18T18:20:14Z
- Scout mode: curl-public
- Search window start: 2026-03-28
- Focus topics: ai, llm, agent, agents, mcp, model context protocol, openai, anthropic
- Preferred orgs: t3-oss
- Preferred repos: t3-oss/create-t3-app, t3-oss/create-t3-turbo
- Require topic match: false
- Error count: 0
- Candidate pool: 53
- Viable candidates: 7
- Reviewer-ready candidates: 4
- Rejected candidates: 46
- Shortlist size: 3

## Review outcome

- No candidate survived reviewer
- Fresh-window recheck at `2026-04-18T18:43:33Z`, still no change
- `anthropics/claude-code#50478` was the strongest head on raw size, but the issue itself says the broken surface is the desktop/web chat shell rather than the terminal CLI path described by the public repo README
- public evidence in this pass did not narrow the `Show in Finder` handler to one clearly owned checked-in module, so ownership remained too ambiguous for a micro-bounty patch
- no open PR collision was visible for `#50478`, but hidden-surface ambiguity still fails the bar
- trailing shortlist item `freeCodeCamp/freeCodeCamp#66991` remained docs-only drift and therefore too low value to pursue

## Top Shortlist

- anthropics/claude-code — score 186
  title: [BUG]
  url: https://github.com/anthropics/claude-code/issues/50478
  signals: micro-default, qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 60, change-size 32, merge 28, clarity 22, focus 12
  repo: 115523 stars, Shell, pushed 2026-04-18T01:34:30Z
- anthropics/claude-code — score 182
  title: [BUG] Claude Code stalls mid-task after announcing tool call, burning credits without writing output
  url: https://github.com/anthropics/claude-code/issues/50477
  signals: qol-regression
  focus: repo false, org false, topics ai, anthropic
  fit: impact 44, change-size 38, merge 28, clarity 32, focus 12
  repo: 115523 stars, Shell, pushed 2026-04-18T01:34:30Z
- freeCodeCamp/freeCodeCamp — score 162
  title: No explanation of default behaviour if no arguments included in toFixed() method
  url: https://github.com/freeCodeCamp/freeCodeCamp/issues/66991
  signals: micro-default
  focus: repo false, org false, topics ai
  fit: impact 30, change-size 38, merge 28, clarity 32, focus 6
  repo: 443140 stars, TypeScript, pushed 2026-04-18T16:51:39Z
