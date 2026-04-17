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
