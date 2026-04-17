# GitHub Micro-Bounty Snapshot

- Reviewed at: 2026-04-17T13:03:30+02:00
- Input snapshot used: `2026-04-17T11:01:01Z`
- Snapshot freshness at review: refreshed this turn
- Snapshot health at review: usable but imperfect, one gh search lane failed (`off-by-one`)
- Finder choice: `anthropics/claude-code#49870`
- Reviewer verdict: reject before implementation
- Final outcome: no PR created

## Why `#49870` was rejected

- The symptom is clear, but the fix surface is not micro.
- Public evidence already widens the bug across task-update schema, persisted task state / list round-trip, and scheduled runtime model resolution.
- GitHub Actions also immediately flagged likely older root issues.
- That makes it product-path diagnosis and plumbing work, not a defendable micro-bounty patch.

## Evidence checked this turn

- Fresh snapshot `2026-04-17T11:01:01Z` completed with one failed search lane.
- Issue `anthropics/claude-code#49870` is open and clearly user-visible.
- Issue body says `update_scheduled_task` has no model parameter and `list_scheduled_tasks` exposes no stored model field.
- First comment says fixing it likely requires schema, storage, and round-trip changes, and may also involve scheduler model inheritance.
- Duplicate bot points to issues `#36496`, `#48976`, and `#44768`.
- No open PR collision was found on the issue number or obvious fix phrase.

## Next stance

Prefer bugs whose user-visible symptom maps to one visible missing behavior in one layer. Reject reports that simultaneously require schema additions, persisted-state changes, and executor/runtime behavior changes.
