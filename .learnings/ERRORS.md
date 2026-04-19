# Errors

Command failures and integration errors.

---

## [ERR-20260418-001] github-bounty-research-gh-secondary-limit

**Logged**: 2026-04-18T17:03:00Z
**Priority**: medium
**Status**: pending
**Area**: infra

### Summary
GitHub micro-bounty refresh hit a secondary rate limit during `gh`-based search, degrading shortlist trust.

### Error
```
gh: You have exceeded a secondary rate limit. Please wait a few minutes before you try again. (HTTP 403)
```

### Context
- Command/operation attempted: `/home/viktoor/.openclaw/workspace/scripts/github-bounty-research.sh`
- Impact: refresh still completed and wrote a new snapshot, but search coverage was degraded and only the strongest non-noise head was trusted for review
- Environment: OpenClaw workspace bounty loop using `gh` authenticated search

### Suggested Fix
Add stronger backoff or lower request burstiness in the research script so fresh scans fail degraded less often.

### Metadata
- Reproducible: yes
- Related Files: workspace/scripts/github-bounty-research.sh, workspace/state/github-bounty/latest-summary.md

---

## [ERR-20260418-001] github-bounty-research-path

**Logged**: 2026-04-18T15:20:50Z
**Priority**: medium
**Status**: pending
**Area**: infra

### Summary
Used the wrong workspace-relative path for the bounty refresh script from the workspace root

### Error
```
/bin/sh: 1: ./workspace/scripts/github-bounty-research.sh: not found
```

### Context
- Command attempted: `./workspace/scripts/github-bounty-research.sh`
- Correct workspace-root command: `scripts/github-bounty-research.sh`
- The runbook path is written as workspace-relative from outside the repo root, but direct exec here starts in `/home/viktoor/.openclaw/workspace`

### Suggested Fix
Use repo-root-relative script paths when running from `/home/viktoor/.openclaw/workspace`, especially for `scripts/github-bounty-*.sh` commands.

### Metadata
- Reproducible: yes
- Related Files: scripts/github-bounty-research.sh, github-bounty/README.md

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

## [ERR-20260418-001] github-bounty-gh-secondary-rate-limit-off-by-one

**Logged**: 2026-04-18T05:46:00Z
**Priority**: medium
**Status**: pending
**Area**: infra

### Summary
`bash scripts/github-bounty-research.sh` refreshed the snapshot, but `gh` hit a secondary rate limit again and one search lane failed.

### Error
```
gh: You have exceeded a secondary rate limit. Please wait a few minutes before you try again. For more on scraping GitHub and how it may affect your rights, please review our Terms of Service (https://docs.github.com/en/site-policy/github-terms/github-terms-of-service) If you reach out to GitHub Support for help, please include the request ID 9ADE:1C7B4B:14F411C:13E6D5E:69E31A81. (HTTP 403)
```

### Context
- Command attempted: `bash scripts/github-bounty-research.sh`
- Working directory: `/home/viktoor/.openclaw/workspace`
- The script still refreshed `state/github-bounty/latest-summary.md` at `2026-04-18T05:45:47Z`.
- The run reported `search via gh failed for off-by-one`, so shortlist output is degraded and must not be trusted without direct validation.

### Suggested Fix
Treat this run as degraded, avoid overtrusting shortlist rankings, and prefer waiting for rate-limit recovery unless a candidate is strong enough to justify direct manual validation.

### Metadata
- Reproducible: unknown
- Related Files: scripts/github-bounty-research.sh, state/github-bounty/latest-summary.md
- See Also: ERR-20260417-002

---
## [ERR-20260419-001] github-bounty command assumptions

**Logged**: 2026-04-19T09:45:00+02:00
**Priority**: medium
**Status**: pending
**Area**: infra

### Summary
A repo edit-and-test command assumed `python` and bare `pnpm` existed, but this host only had `node` and `corepack pnpm` available.

### Error
```
/bin/sh: 1: python: not found
/bin/sh: 76: pnpm: not found
```

### Context
- Attempted to patch and test `/tmp/github-bounty-paperclip-8fprBC/repo`
- Used inline `python` for file editing and plain `pnpm exec vitest`
- This workspace should prefer `node`/shell tools already on host and `corepack pnpm`

### Suggested Fix
Use `node -e` or `perl -0pi` for ad hoc file edits and `corepack pnpm ...` for Node package commands.

### Metadata
- Reproducible: yes
- Related Files: .learnings/ERRORS.md

---
