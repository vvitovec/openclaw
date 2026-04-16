# GitHub Micro-Bounty Next Actions

1. Keep `workspace/state/github-bounty/latest-summary.md` fresh. Refresh if older than 45 minutes.
2. Treat the current search as a candidate market scan, not a quota.
3. On each turn, do one highest-leverage step:
   - tighten or apply the current focus from `FOCUS.json`
   - tighten the search queries
   - validate the best current candidate
   - reject a weak candidate explicitly
   - prepare a precise patch plan for one exceptional candidate
4. Add an early scope gate before patch thinking:
   - confirm the reported product surface actually belongs to the repo
   - strongly downrank issues already labeled `invalid`
   - strongly downrank issues with duplicate-bot auto-close comments unless the root issue still suggests a tiny patch in-repo
5. Prioritize issues that combine:
   - obvious user or maintainer pain
   - very small change surface
   - active maintainers and recent repo activity
   - low ambiguity about the intended behavior
   - clear repo ownership of the bug
6. Reject anything that smells like:
   - refactor bait
   - feature work disguised as a bug
   - stale issue archaeology
   - low-value cleanup
   - downstream or sibling-product bugs filed against the wrong repo
7. Ping only when reviewer confirms a candidate is worth patching now, or when a blocker truly needs the operator.
8. If Viktoor redirects focus to a topic, org, or repo family, update `FOCUS.json` first, then let the search adapt.
