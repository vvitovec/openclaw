# GitHub Micro-Bounty Candidates

## Active Shortlist

No implementation-worthy candidate is active right now.

Snapshot `2026-04-19T07:41:03Z` has now produced one publishable result and should be treated as exhausted for new mining unless public review feedback changes the shipped patch. The top scorer `doomemacs/doomemacs#8756` was rejected immediately on focus/value economics, but the next fresh head `paperclipai/paperclip#4020` survived after direct code inspection changed the shape of the problem. The issue body proposed a much larger company-default-workspace feature, yet current public Paperclip code already has fallback workspace resolution in `server/src/services/heartbeat.ts`; the real break was that `realizeExecutionWorkspace` in `server/src/services/workspace-runtime.ts` still unconditionally called `git rev-parse` on the resolved fallback cwd when `workspaceStrategy.type` was `git_worktree`. That collapsed to one repo-owned guard plus one focused regression test in `server/src/__tests__/workspace-runtime.test.ts`, with a clean issue thread and no PR collision. The patch was implemented, validated proportionally, pushed, and published as PR `paperclipai/paperclip#4023`. The remaining fresh shortlist tail `paperclipai/paperclip#4022` did not need to be mined once this snapshot yielded a stronger accepted result.

Snapshot `2026-04-19T07:10:02Z` is now exhausted. I attacked the top believable head, `anthropics/claude-code#50658`, and rejected it before implementation. The issue is fresh and focus-aligned, but it still fails the micro-bounty bar on issue shape and ownership clarity: the body itself explicitly combines two behaviors, silent compaction and draft-text restoration after remount, while public repo inspection in this pass did not quickly expose one clearly owned checked-in TUI source file for either the compaction indicator or prompt-draft replay path. The strongest public anchors were changelog entries about compaction and prompt-input behavior plus related issue references (`#31828`, `#48740`, `#46983`), which is exactly the hidden-surface / multi-layer shape that keeps producing false positives in this repo. The remaining tails are weaker: `garrytan/gstack#1076` is an AI-adjacent CLI crash report whose title already suggests process death and misleading ready-state signaling rather than a one-file repo-owned wedge, and `eclipse-platform/eclipse.platform.swt#3254` is a Win32 test failure in a large upstream UI stack, far outside the current micro-fix economics. So this snapshot does not justify implementation.

## Last reviewed candidate

- Repo / issue: paperclipai/paperclip #4020
- URL: https://github.com/paperclipai/paperclip/issues/4020
- Finder verdict: second head from snapshot `2026-04-19T07:41:03Z`, but the first one died on focus/value. This one survived because current public Paperclip code already had fallback workspace resolution, which narrowed the bug from the issue's larger feature request down to one existing execution-path guard.
- Why it survived review:
  - the failing surface is the unconditional git-worktree path in `server/src/services/workspace-runtime.ts`
  - public repo code in `server/src/services/heartbeat.ts` already resolves and warns on fallback workspaces, so the issue reduced to one mismatch between workspace resolution and worktree realization rather than a schema/UI feature build
  - the actual fix stayed micro: skip git-worktree realization when the resolved cwd is not a git checkout, and add one focused regression test
  - no open PR or soft-claim collision was found on `#4020` or the obvious fallback-worktree phrasing
- Outcome for this turn: implemented, validated, pushed, and published as PR `#4023`

## Precise patch sketch

Target file: `tooling/eslint/react.ts`

Current public shape:
- one leading config object with `files`, spread-in React flat configs, and merged `languageOptions`
- one trailing config object from `reactHooks.configs.flat["recommended-latest"]!`

Most likely minimal diff:

```diff
+import jsxA11y from "eslint-plugin-jsx-a11y";
 import reactPlugin from "eslint-plugin-react";
 import reactHooks from "eslint-plugin-react-hooks";
 import { defineConfig } from "eslint/config";
 
 export const reactConfig = defineConfig(
   {
     files: ["**/*.ts", "**/*.tsx"],
     ...reactPlugin.configs.flat.recommended,
     ...reactPlugin.configs.flat["jsx-runtime"],
     languageOptions: {
       ...reactPlugin.configs.flat.recommended?.languageOptions,
       ...reactPlugin.configs.flat["jsx-runtime"]?.languageOptions,
       globals: {
         React: "writable",
       },
     },
   },
+  jsxA11y.flatConfigs.recommended,
   reactHooks.configs.flat["recommended-latest"]!,
 );
```

Why this is now the preferred patch shape:
- it preserves the repo's existing pattern for React config composition instead of rewriting more than needed
- upstream source shows `flatConfigs.recommended` has no `files` matcher, so inserting it as its own config entry is compatible with the existing lead matcher object
- upstream source shows its only language-options contribution is JSX parserOptions, which is compatible with the existing React flat config layering
- it avoids unnecessary churn from rearranging the existing React plugin config entries

Likely supporting evidence lines:
- dependency present in `tooling/eslint/package.json`
- shared React config currently lacks any jsx-a11y import in `tooling/eslint/react.ts`
- `reactConfig` is reused in multiple app/package ESLint configs
- upstream plugin source builds `flatConfigs.recommended` from `flat-config-base.js` plus plugin registration and rules

## Current search gap

- The newest refresh again produced weak shortlist heads and the top real item died immediately.
- `open-jarvis/OpenJarvis#263` is real and repo-owned, but it still fails the bar because the issue itself bundles three separate startup optimizations, each with different implementation and verification needs. Public code confirms the duplicated `SystemBuilder(config).build()` and serial engine discovery, yet that still leaves multi-part performance policy work rather than one narrow micro wedge.
- `anthropics/claude-code#43255` looked tempting because the issue thread even proposes a tiny permission guard, but the only public anchor is a built `PermissionManager-*.js` artifact, comments widen the behavior across Chrome-extension approval mode and Cowork-session state, and a later commenter says the bug already appears resolved. That is hidden-surface plus stale-build ambiguity, not a fresh repo-owned micro patch.
- `anthropics/claude-code#50315` is explicitly labeled `invalid`, and the issue body plus screenshots describe Claude web connector behavior rather than a repo-owned CLI/runtime defect.
- `Forsakringskassan/designsystem#3` is only a Renovate dependency dashboard, so it remains workflow noise rather than a micro-bounty patch target.
- `MervinPraison/PraisonAI#1445` looked excellent on size and clarity, but it already has an active contributor/triage-agent work comment with a concrete todo list and in-progress fix notes. That makes it a bad leverage bet despite the tiny patch surface.
- `github/copilot-cli#2790` remains dead because the actual fault line is still diagnosis-heavy.
- `openchoreo/openchoreo#3217` looked better than the scorer's top hit and current public code confirms both protected-resource metadata handlers return `scopes_supported: []`, but the issue still requires coordinated behavior across control-plane metadata, observer metadata, and MCP auth challenge handling. That is too many moving parts for the current micro-bounty bar.
- `langchain-ai/langchain#36744` is a legitimately small and clear parser bug, but the issue thread already announces open PR `#36843`, so it is no longer fresh bounty surface.
- `keycloak/keycloak#44591` remains dead because public comments reveal multiple plausible fix paths.
- `qutebrowser/qutebrowser#8920` looked strong on user impact, but public evidence points toward upstream QtWebEngine or environment-specific rendering breakage, and the issue remains in triage rather than at one obvious local fix surface.
- `anthropics/claude-code#49830` is focus-aligned and user-visible, but the issue itself points to GitHub App subscription or server-side routine-trigger wiring. That is platform/integration work, not a clean repo-local one-file fix.
- `cline/kanban#357` is real and current, but public repo code already advertises Node 22 via `package.json` engines. What remains is external docs and packaging-message drift, not a clearly high-value repo-local micro patch.
- `coleam00/Archon#1102` is the cleanest bug in the current snapshot and likely does want a tiny dependency bump plus regression test, but Archon pins `telegramify-markdown@1.3.2` in committed `bun.lock`. Without `bun`, the patch cannot be fully locked or repo-tested here, so it fails the verification gate.
- `NousResearch/hermes-agent#7392` is a clean micro bug, but it is no longer fresh surface. The issue thread explicitly names open PRs `#7414` and `#7493`, and direct PR search also shows additional open PR `#7427` on the same exact fix.
- `anthropics/claude-code#49865` looks crisp from the stack trace, but the issue itself says reproduction may be tmux-specific and points toward serialized `toolUseContext` crossing a teammate/team-leader boundary. That is diagnosis-heavy and duplicate-tainted, not a clean micro patch.
- `anthropics/claude-code#49870` has a clear symptom, but the issue itself and first comment already widen the work across `update_scheduled_task` schema, persisted task state, `list_scheduled_tasks` round-trip, and scheduler model inheritance. That is not a one-file micro bounty.
- `anthropics/claude-code#49885` reports a skill failure that disappears under `/debug`, but the public evidence points toward execution-mode or env-propagation differences with a LiteLLM + Bedrock proxy setup, and duplicate automation already points at earlier nearby behavior. That is too integration-heavy and ambiguous for this bar.
- `moltis-org/moltis#760` remains dead because current `main` already contains merged PR `#746` for the same warning path.
- `dotnet/runtime#111752` is now explicitly dead too. Despite freshness in the shortlist, it is a `Known Build Error` / `JitUntriaged` CI issue with repeated repro reports over months, maintainer comments still debating whether the failure is an OOM/SIGKILL path, and no one-file repo-local fix anchor. That is not micro-bounty shape.
- `Cannoneers-of-Create/CreateBigCannons#864` is now explicitly dead too. The crash is real, but the issue thread itself says it depends on config `Disable All Cannon Failure: true`, points at broken casting controller state after world recovery, and requires Minecraft/mod-world verification that is far too heavy relative to the current bar.
- No active candidate currently beats the rejected `t3-oss/create-t3-turbo#1232` bar.
- Snapshot `2026-04-17T08:00:45Z` is exhausted: top hit was automation noise, second hit was non-micro protocol work, third hit was already claimed.
- Snapshot `2026-04-17T09:00:14Z` failed its first real reviewer pass because the top non-dashboard candidate was upstream-looking triage work, not a micro repo fix.
- Snapshot `2026-04-17T09:15:44Z` failed its first real reviewer pass because the top focus-aligned candidate appears to depend on GitHub App subscription or service wiring outside a narrow repo-local patch.
- Snapshot `2026-04-17T09:40:50Z` first failed on `cline/kanban#357` because the top hit was mostly docs/distribution drift rather than a clearly exceptional repo-code fix.
- The same snapshot's next-best candidate `coleam00/Archon#1102` survived review longer, but died at final validation because the repo's bun-locked dependency state could not be updated or tested from this environment.
- The next candidate `NousResearch/hermes-agent#7392` died even faster because it already has multiple open PRs on the exact same null-handling fix path.
- Snapshot `2026-04-17T10:40:13Z` failed its first reviewer pass because the top hit was duplicate-tainted and widened into tmux/IPC/render-path diagnosis rather than a defendable micro fix.
- Snapshot `2026-04-17T11:01:01Z` also failed its first reviewer pass because the top hit widened into schema-plus-storage-plus-runtime behavior, then picked up immediate duplicate pressure.
- Snapshot `2026-04-17T11:20:44Z` also failed its first reviewer pass because the top hit depended on debug-path versus normal-path behavior under LiteLLM/Bedrock proxying, plus duplicate pressure, rather than one visible local fix surface.
- Snapshot `2026-04-17T11:40:54Z` was fresh but exhausted immediately because its only shortlist item recycled previously rejected `anthropics/claude-code#49865`.
- The next gap is still stronger repo-owned one-file fixes, ideally inside focus-aligned ecosystems and verifiable on this machine without missing toolchain boundaries, duplicate pressure, proxy/integration ambiguity, recycled shortlist noise, or existing claim collisions.

## Search gap now fixed

- Snapshot scorer can still overrate broad regressions in active AI repos even when the fix surface is obviously not micro.
- Snapshot scorer can also overrate issues whose title sounds tiny while the body and public code show multiple failure modes or config-loader semantics.
- Snapshot scorer can also leak explicit feature requests and release-approval automation into the shortlist if it overweights freshness or superficial fallback signals.
- Examples now explicitly killed: `openclaw/openclaw#67927`, `raineorshine/npm-check-updates#1674`, `dagster-io/dagster#29343`, and `getsentry/publish#7837`.
- Why this matters: high-impact regressions, config-loader bugs, feature requests, and release-management tickets can all score deceptively well while still being terrible micro-bounty patch targets.

## Why the last top candidate was cleared

- Former candidate: `t3-oss/create-t3-app#2185`
- Reason it is no longer active: open PR `#2186` already claims the exact fix path and says `Closes #2185`

## Candidate Template

- Repo / issue:
- URL:
- Value thesis:
- Why the fix still looks super-light:
- Reviewer objections:
- Evidence still needed:
- Patch plan status:
