# GitHub Micro-Bounty Snapshot

- Reviewed at: 2026-04-17T08:20:46+02:00
- Input snapshot used: `2026-04-17T06:21:10Z`
- Snapshot freshness at review: refreshed this turn
- Snapshot health at review: usable but not perfect, one gh search lane failed (`off-by-one`)
- Finder choice: `moltis-org/moltis#760`
- Reviewer verdict: reject before implementation
- Final outcome: no PR created

## Why `#760` was rejected

- The issue looked strong from the snapshot: fresh, concrete, active repo, apparently tiny fix.
- Direct public-code review killed it.
- Current `main` already strips `$schema` before Draft 2020-12 preflight in `crates/providers/src/openai_compat/schema_normalization.rs`.
- Merged PR `#746` is explicitly about sanitizing tool schemas regardless of JSON Schema draft and its QA notes specifically mention eliminating the same warning path.
- That makes `#760` look stale, already fixed on `main`, or dependent on unreleased packaging rather than a clean patch-ready repo bug.

## Evidence checked this turn

- Ran refreshed research scan via `scripts/github-bounty-research.sh`.
- Scan completed with one secondary-rate-limit-related search failure and produced a new snapshot.
- Issue `moltis-org/moltis#760` is open and has no open PR directly claiming it.
- Current `main` file `crates/providers/src/openai_compat/schema_normalization.rs` removes `$schema` before preflight.
- Merged PR `moltis-org/moltis#746` already covers draft-07 schema sanitization and cites the same warning path in its QA notes.

## Next stance

Do not treat fresh issue timestamps as enough. For refreshed shortlist items, inspect current `main` and merged PR history before considering implementation.
