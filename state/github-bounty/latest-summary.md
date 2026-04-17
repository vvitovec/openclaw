# GitHub Micro-Bounty Snapshot

- Reviewed at: 2026-04-17T11:44:30+02:00
- Input snapshot used: `2026-04-17T09:40:50Z`
- Snapshot freshness at review: refreshed this turn
- Snapshot health at review: usable but imperfect, one gh search lane failed (`off-by-one`)
- Finder choice: `cline/kanban#357`
- Reviewer verdict: reject before implementation
- Final outcome: no PR created

## Why `#357` was rejected

- The mismatch is real, but the best public evidence already lives in current repo metadata.
- `package.json` on `main` already declares Node `>=22`.
- The conflicting claim is on an external docs page, and the issue's own install instructions also drift from the repo package name.
- That makes this more like docs/distribution drift than an exceptional repo-owned micro-bounty.

## Evidence checked this turn

- Fresh snapshot `2026-04-17T09:40:50Z` completed with one failed search lane.
- Issue `cline/kanban#357` is open and current.
- External getting-started page still says `Node.js 18 or higher` and `npm i -g cline`.
- Current `main` `package.json` says package name `kanban` and engines `>=22`.
- No open PR collision was found on the obvious issue terms.

## Next stance

Prefer candidates where the bug and the fix both live in public repo code. Reject docs-floor mismatches when repo metadata already states the correct requirement and the remaining patch is mostly external docs or packaging-message cleanup.
