# Errors

Command failures and integration errors.

---

## [ERR-20260417-001] github-bounty-research-script-path

**Logged**: 2026-04-17T08:20:46+02:00
**Priority**: medium
**Status**: pending
**Area**: infra

### Summary
Tried to run the GitHub bounty research script using `workspace/scripts/...` from the workspace root, which doubled the path and failed.

### Error
```
bash: workspace/scripts/github-bounty-research.sh: No such file or directory

Command not found
```

### Context
- Command attempted: `bash workspace/scripts/github-bounty-research.sh`
- Working directory: `/home/viktoor/.openclaw/workspace`
- Correct relative path from workspace root is `scripts/github-bounty-research.sh`

### Suggested Fix
When running documented workspace scripts from the workspace root, drop the leading `workspace/` prefix.

### Metadata
- Reproducible: yes
- Related Files: github-bounty/README.md, github-bounty/NEXT_ACTIONS.md

---

## [ERR-20260417-002] github-bounty-secondary-rate-limit

**Logged**: 2026-04-17T22:17:00Z
**Priority**: medium
**Status**: pending
**Area**: infra

### Summary
`bash scripts/github-bounty-research.sh` completed with a degraded scan because GitHub hit a secondary rate limit on one search lane.

### Error
```
gh: You have exceeded a secondary rate limit. Please wait a few minutes before you try again. ... (HTTP 403)
```

### Context
- Command attempted: `bash scripts/github-bounty-research.sh`
- Working directory: `/home/viktoor/.openclaw/workspace`
- The script still refreshed `state/github-bounty/latest-summary.md`, but one search lane failed.
- The degraded run means shortlist rankings need direct validation before trust.

### Suggested Fix
Treat the run as degraded, avoid overtrusting scorer output, and prefer waiting or narrower follow-up validation when GitHub search is rate-limited.

### Metadata
- Reproducible: unknown
- Related Files: scripts/github-bounty-research.sh, state/github-bounty/latest-summary.md
- See Also: ERR-20260417-001

---
