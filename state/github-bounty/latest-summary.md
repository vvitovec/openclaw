# GitHub Micro-Bounty Snapshot

- Reviewed at: 2026-04-17T14:12:00+02:00
- Input snapshot used: `2026-04-17T12:00:49Z`
- Snapshot freshness at review: fresh enough, no rerun needed
- Snapshot health at review: usable with one failed `off-by-one` gh search lane
- Finder choice: `openclaw/openclaw#68101`
- Reviewer verdict: survive to implementation
- Final-validator verdict: APPROVE
- Final outcome: PR created

## Why `#68101` survived

- The bug is clearly repo-owned and narrowed quickly to `extensions/lobster/src/lobster-runner.ts`.
- The actual fault was tiny and local: `detectWorkflowFile()` swallowed workflow-resolution failures and fell back to pipeline parsing.
- No open PR or issue-thread claim owned `#68101` or the same fix surface.
- The user impact is real and immediate because missing relative workflow files currently produce a misleading `Unknown command` error.

## Implemented patch

- Repo: `openclaw/openclaw`
- Branch: `fix/lobster-relative-workflow-path-error`
- Commit: `7a13c7f` `fix(lobster): surface workflow path errors`
- PR: `#68106` <https://github.com/openclaw/openclaw/pull/68106>

Diff summary:
- only treat workflow-looking filename inputs as workflow files by recognized extension
- stop swallowing workflow file resolution errors for those inputs
- add a regression test covering missing relative workflow files

## Verification

- `corepack pnpm install --filter @openclaw/lobster... --ignore-scripts --frozen-lockfile`
- `corepack pnpm exec vitest run --project extensions extensions/lobster/src/lobster-runner.test.ts`
- Result: passed, `1` test file and `13` tests green

## Final-validator reasoning

- Diff size: APPROVE, tiny and local
- Value: APPROVE, fixes a misleading runtime error on a real execution path
- Repo ownership: APPROVE, public code and issue both point to one local wrapper module
- Collision risk: APPROVE, no open PR or soft claim found
- Verification depth: APPROVE, focused repo-level regression coverage passed
- PR clarity: APPROVE, title/body explain the failure mode and why fallback should stop

## Follow-up review at 2026-04-17T14:20:38+02:00

- Snapshot status: still fresh, no rerun allowed yet under the 45-minute gate
- Finder choice: no new candidate selected
- Reviewer verdict: defer, not reject
- Exact defer reason: the current freshness window already produced PR `#68106`, and there is no remaining shortlist item from this same snapshot that clearly beats the existing bar. Re-mining the same run would be duplicate churn, not leverage.
