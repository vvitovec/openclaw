# GitHub Micro-Bounty Snapshot

- Reviewed at: 2026-04-17T09:00:25+02:00
- Input snapshot used: `2026-04-17T07:00:43Z`
- Snapshot freshness at review: refreshed this turn
- Snapshot health at review: usable but imperfect, one gh search lane failed (`off-by-one`) after secondary rate limiting
- Finder choice: `github/copilot-cli#2790`
- Reviewer verdict: reject before implementation
- Final outcome: no PR created

## Why `#2790` was rejected

- The symptom is crisp and the reproduction is good.
- But the actual failing layer is still too ambiguous for a micro-bounty patch bet.
- Public evidence supports several possible causes: transport misclassification, bad fallback choice, HTTP negotiation, or streamable-HTTP/session handling.
- That is diagnosis-heavy bug work, not a clean one-file micro fix from current public evidence.

## Evidence checked this turn

- Ran refreshed research scan via `scripts/github-bounty-research.sh`.
- Scan completed with one gh search lane failure and produced a new snapshot.
- Issue `github/copilot-cli#2790` is open and has no open PR directly claiming it.
- Related issue `#1360` exists for streamable-HTTP/session behavior in the same repo family.
- Public code search did not quickly reveal one obvious local fix surface.

## Next stance

Prefer candidates whose public evidence narrows quickly to one obvious fix layer. Reject bugs that still require significant diagnosis before a defensible micro patch can even be scoped.
