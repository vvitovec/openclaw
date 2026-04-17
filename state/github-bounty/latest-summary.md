# GitHub Micro-Bounty Snapshot

- Reviewed at: 2026-04-17T07:44:24+02:00
- Input snapshot used: `2026-04-17T05:41:23Z`
- Snapshot freshness at review: fresh enough, no rerun needed
- Finder choice: `t3-oss/create-t3-turbo#1232`
- Reviewer verdict: reject before implementation
- Final outcome: no PR created

## Why `#1232` was rejected

- The fix still looks technically tiny.
- The value is still mostly DX / lint guardrail value, not a clearly immediate user-facing win.
- The issue is old, unlabeled, and has no maintainer response.
- Maintainer preference is ambiguous: they may prefer removing the unused dependency instead of wiring it in.
- Open draft PR `#1462` is not a direct claim, but it touches the same config file and adds avoidable merge-path noise.

## Evidence checked this turn

- Issue `#1232` is still open.
- No open PR was found referencing `#1232`.
- No open PR was found via `jsx-a11y` search.
- No open PR was found via `tooling/eslint/react.ts` search.
- `tooling/eslint/package.json` on `main` still includes `eslint-plugin-jsx-a11y`.
- `tooling/eslint/react.ts` on `main` still does not include `jsx-a11y`.
- `eslint-plugin-jsx-a11y` still documents `flatConfigs.recommended` for flat config usage.

## Next stance

Search for a candidate that beats `#1232` on both value and merge-likelihood, not just diff size.
