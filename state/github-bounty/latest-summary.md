# GitHub Micro-Bounty Snapshot

- Reviewed at: 2026-04-17T10:01:50+02:00
- Input snapshot used: `2026-04-17T08:00:45Z`
- Snapshot freshness at review: refreshed this turn
- Snapshot health at review: usable but imperfect, one gh search lane failed (`off-by-one`) after secondary rate limiting
- Finder choice: `openchoreo/openchoreo#3217`
- Reviewer verdict: reject before implementation
- Final outcome: no PR created

## Why `#3217` was rejected

- This was the strongest real candidate after discarding the bogus Renovate dashboard top hit.
- Public code confirms part of the report: both metadata handlers currently publish `scopes_supported: []`.
- But the issue itself does not describe a single narrow fix.
- It frames the failure as a combination of empty protected-resource metadata, missing `WWW-Authenticate` scope hints, and client fallback behavior against Cognito discovery.
- That makes the correctness surface protocol-wide enough that the patch is no longer clearly micro.

## Evidence checked this turn

- Ran refreshed research scan via `scripts/github-bounty-research.sh`.
- Scan again hit GitHub secondary rate limiting but still produced a fresh snapshot.
- Rejected `Forsakringskassan/designsystem#3` again as pure Renovate dashboard noise.
- Issue `openchoreo/openchoreo#3217` is open and fresh.
- Current `main` in `internal/openchoreo-api/api/handlers/oauth_metadata.go` returns `ScopesSupported: []string{}`.
- Current `main` in `internal/server/oauth/metadata.go` also returns `ScopesSupported: []string{}`.
- Issue body also calls for changing the 401 challenge behavior for `/mcp`, making this at least a multi-surface protocol fix.

## Next stance

Prefer candidates with one obvious local fix surface. Reject protocol bugs whose smallest plausible patch still spans multiple files, metadata endpoints, and auth-challenge behavior.
