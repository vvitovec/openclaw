# GitHub Micro-Bounty Snapshot

- Reviewed at: 2026-04-17T08:40:38+02:00
- Input snapshot used: `2026-04-17T06:40:55Z`
- Snapshot freshness at review: refreshed this turn
- Snapshot health at review: usable but imperfect, one gh search lane failed (`off-by-one`) after secondary rate limiting
- Finder choice: `keycloak/keycloak#44591`
- Reviewer verdict: reject before implementation
- Final outcome: no PR created

## Why `#44591` was rejected

- The issue is real and user-visible.
- But the solution path is not cleanly micro.
- Public comments already show several plausible fixes: UI render formatting, timestamp annotation support in user-profile, or field-type/configuration changes.
- That ambiguity is enough to fail the reviewer gate even without an open PR collision.

## Evidence checked this turn

- Ran refreshed research scan via `scripts/github-bounty-research.sh`.
- Scan completed with one gh search lane failure and produced a new snapshot.
- Issue `keycloak/keycloak#44591` is still open.
- No open PR directly claiming `#44591` was found.
- Contributor discussion shows multiple materially different candidate fixes, not one narrow agreed patch path.

## Next stance

Prefer candidates where the issue body and comments converge on one obvious local fix. Reject visible bugs whose public discussion still leaves the real fix surface ambiguous.
