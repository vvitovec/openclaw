# GitHub Micro-Bounty Next Actions

1. Keep the bar extremely high. A candidate should die unless the final validator can defend all of these at once:
   - the diff is genuinely micro
   - the value is obvious and immediate
   - the repo clearly owns the bug
   - there is no open PR, soft claim, or merge-collision that makes the effort low leverage
   - local verification is strong enough to justify publishing
2. Newly shipped proof points:
   - `paperclipai/paperclip#4020` became PR `#4023`
   - `openclaw/openclaw#68788` became PR `#68792`
   - `openclaw/openclaw#68101` became PR `#68106`
   - `gastownhall/gastown#3673` became PR `#3674`
   Use them as the positive reference shape:
   - one obvious repo-owned failure surface
   - one micro behavioral fix plus one focused regression test at most
   - immediate operational or user-facing value, not cleanup or policy churn
   - focused repo-level verification that actually ran here
3. Do not touch `paperclipai/paperclip#4020` again from the bounty loop unless PR `#4023` gets explicit review feedback that changes the patch.
4. Do not touch `openclaw/openclaw#68788` again from the bounty loop unless PR `#68792` gets explicit review feedback that changes the patch.
5. Do not touch `openclaw/openclaw#68101` again from the bounty loop unless PR `#68106` gets explicit review feedback that changes the patch.
6. Do not touch `gastownhall/gastown#3673` again from the bounty loop unless PR `#3674` gets explicit review feedback that changes the patch.
7. Snapshot `2026-04-19T07:41:03Z` has now produced PR `paperclipai/paperclip#4023` and should be treated as exhausted. Do not rerun or mine weaker tails from it unless new public review feedback or materially new evidence appears. `doomemacs/doomemacs#8756` died immediately on focus/value economics, and `paperclipai/paperclip#4020` turned out to be the real publishable wedge because public code already resolved fallback workspaces in `server/src/services/heartbeat.ts` while `server/src/services/workspace-runtime.ts` still tried to run git-worktree logic against the non-git fallback cwd. The accepted patch stayed micro and directly guarded that mismatch. The remaining fresh tail `paperclipai/paperclip#4022` did not need more mining once the snapshot yielded a stronger accepted result.
8. Snapshot `2026-04-19T07:10:02Z` is still the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it unless materially new public evidence appears or the snapshot is superseded by a later refresh. `anthropics/claude-code#50658` looked strongest on raw scorer output and is focus-aligned on paper, but it still died before implementation because the issue body explicitly bundles two separate behaviors, missing compaction indicator and restored unsent prompt draft, while current public repo inspection did not quickly expose one clearly owned checked-in TUI source file for either behavior. Related issue references plus changelog hits widened the likely surface across protocol events, TUI remount state, and status rendering, which is hidden-surface / multi-layer ambiguity, not a defendable micro wedge. The remaining tails `garrytan/gstack#1076` and `eclipse-platform/eclipse.platform.swt#3254` are weaker, larger-surface, or worse verification economics, so they still do not justify further mining.
6. Snapshot `2026-04-19T06:45:42Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `google-gemini/gemini-cli#25216` again looked strongest on raw scorer output, but it still died before implementation because the issue remains duplicate-tainted by `#21975`, still mixes the virtual-drive crash with self-upgrade churn, and still does not narrow the right repair below multiple plausible path-handling fixes around hierarchical memory loading. That is a sharp symptom without a uniquely defensible micro wedge. The remaining tails `google-gemini/gemini-cli#22232` and `mrWheel/DSMRloggerAPI#77` are weaker, feature-shaped, off-focus, or lower-value, so they do not justify further mining.
7. Snapshot `2026-04-19T06:20:59Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `anthropics/claude-code#50654` looked strongest on raw scorer output, but it still died before implementation because the issue is a model-behavior/governance-adherence regression report with asks centered on telemetry and regression testing, while current public repo inspection did not expose any clear checked-in adherence or governance-loader module that could be patched and proportionally verified here. That is hidden model/runtime behavior, not a defendable repo-local micro bounty. The remaining tail `marcusquinn/aidevops#19825` is weaker and likely still workflow-policy ambiguity, so it does not justify further mining.
7. Snapshot `2026-04-19T06:00:43Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `gastownhall/gascity#858` looked strongest on raw scorer output, and the issue plus current public code do support a real pool-worker inbox identity mismatch. It still died before implementation because the issue body itself leaves three materially different valid remedies on the table: remove `GC_ALIAS` from pool workers, persist the pool-instance alias on bead creation, or add resolution-side fallback across env vars. That is identity-routing policy ambiguity, not one uniquely defensible micro wedge. The remaining tails `microsoft/vscode-remote-release#11599` and `openwrt/packages#27737` are weaker, off-focus, or lower-value, so they do not justify further mining.
7. Snapshot `2026-04-19T05:40:50Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `anthropics/claude-code#39189` looked strongest on raw scorer output, but it still died before implementation because the issue is explicitly about Xcode IDE OAuth callback handling, current public repo inspection did not expose any clearly owned checked-in Xcode or IDE callback module to patch, and the thread already carries duplicate pressure from `#10237` plus version-drift comments across Xcode 26.3 and 26.4. That is wrong-surface, duplicate-tainted bounty space. The remaining tails are off-focus Elasticsearch CI failures and do not justify further mining.
8. Snapshot `2026-04-19T05:22:48Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `marcusquinn/aidevops#19880` looked strongest on raw scorer output and public code does expose the owned file, but it still died before implementation because the issue itself proposes multiple materially different remedies, from longer retry budget plus uncapped backoff to changing CAS exhaustion into a hard failure instead of offline fallback, and the issue already has active collaborator dispatch / worker audit comments on the exact surface. That is solution-ambiguous, low-leverage bounty space. The remaining tail `BentoBoxWorld/AOneBlock#499` is off-focus and weaker, so it does not justify further mining.
7. Snapshot `2026-04-19T05:00:45Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `highesttt/matrix-line-messenger#121` looked strongest on raw scorer output, but it still died before implementation because the issue body itself bundles two distinct decryption failures with multiple valid fix paths: missing sender-key recovery for group messages, and malformed peer-key parsing/validation for some 1:1 messages. That is multi-cause E2EE recovery work, not one defendable micro wedge. The remaining tails are off-focus AdGuard filter reports and do not justify mining further.
7. Snapshot `2026-04-19T04:20:46Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `anthropics/claude-code#50632` looked strong on symptom clarity and apparent patch size, but it still died before implementation on ownership: current public repo inspection did not expose any checked-in launcher, bubblewrap, or sandbox-bind source containing the reported `/opt/cuda*`, `/opt/rocm*`, `bwrap`, or `--bind` logic, so the patch anchor remains hidden. The issue comments also widen the audit target from CUDA to ROCm and other optional vendor paths, which makes the real fix shape broader unless the true source is visible first. The only remaining shortlist item `fitlab-ai/agent-infra#190` was weaker and lower-value than the failed head, so there is no reason to mine further.
7. Snapshot `2026-04-19T03:42:48Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `anthropics/claude-code#43255` looked tempting because the issue thread even proposes a tiny permission guard, but it still died before implementation on ownership and freshness: the strongest public anchor is only a built `PermissionManager-*.js` asset, current public repo inspection did not expose a clearly owned checked-in source module for the Chrome-extension approval path, issue comments widen the behavior across approval-mode / Cowork-session state, and a later commenter says the bug already appears resolved. That is hidden-surface plus stale-build ambiguity, not a defendable micro bounty. The next best head `open-jarvis/OpenJarvis#263` is real and repo-owned, and public code confirms the duplicated `SystemBuilder(config).build()`, serial `discover_engines(config)` probing, and synchronous version-check path. It still died before implementation because the issue is explicitly a three-part startup-performance bundle with different fix and verification surfaces, not one exceptional micro wedge. The remaining tail `baekenough/oh-my-customcode#935` is internal scout/control-plane noise and does not justify mining further.
7. Snapshot `2026-04-19T03:15:44Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `openclaw/openclaw#68788` still topped the scorer, but it is already published as PR `#68792` and therefore off-limits unless review feedback changes it. The next best new head, `aaddrick/claude-desktop-debian#429`, is real and important but still died before implementation because the issue body itself presents multiple valid fix shapes, and current public `build.sh` shows the failure mode spread across many patch functions plus a large shared Node-based patch framework. That is patch-framework policy hardening, not a defendable micro bounty. The remaining tail `anthropics/claude-code#50609` was weaker and did not justify mining further.
6. Snapshot `2026-04-19T02:00:56Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `openssl/openssl#30895` looked like the cleanest head because the issue is fresh, crisp, and public code quickly narrows the failure to `crypto/evp/exchange.c`, but it still died before implementation on value and semantic-certainty gates: the bug is mostly error-typing fidelity for callers rather than an obviously high-value broken workflow, the issue body mentions multiple historical typed outcomes while the confirming comment narrows only one mismatch case, and this refresh was degraded by GitHub secondary rate limiting so the shortlist was not strong enough to justify stretching on a merely decent micro fix. The remaining tails `helix-editor/helix#15654` and `elastic/elasticsearch#146728` were weaker and did not justify mining further.
6. Snapshot `2026-04-19T01:15:42Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `multica-ai/multica#1325` looked like the cleanest head because the issue is fresh and sounds like a narrow Gemini-on-Windows compatibility fix, but it still died immediately on ownership and scope ambiguity: the issue body itself bundles four separate blockers, public repo inspection confirms at least two different Multica-owned fix surfaces (`server/internal/daemon/prompt.go` and `server/internal/daemon/daemon.go`), and part of the failing behavior clearly depends on external Gemini CLI behavior plus Windows detached-console semantics. That is not a defendable micro bounty. The remaining tail `memtomem/memtomem#270` was weaker and did not justify mining further.
6. Snapshot `2026-04-19T00:15:45Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `llvm/llvm-project#192728` looked like the cleanest head because the issue is fresh and has a tiny reproducer, but it still died immediately on scope and blast radius: collaborator follow-up showed the same warning and crash on ARM SVE, the visible stack points into shared `AssignmentTrackingPass` / debug-info internals, and the report also bundles an incorrect fortify warning with the compiler crash. That is not a defendable micro bounty. The remaining tails were weaker and did not justify mining further.
6. Snapshot `2026-04-18T23:15:43Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `anthropics/claude-code#50556` looked like the cleanest head because the issue is fresh and sounds like a tiny `/ultrareview` branch-history regression, but it still died immediately on duplicate pressure plus hidden-surface ownership: the issue immediately picked up bot-linked duplicate `#48823`, bundles review-scope failure with a false-positive finding, and disposable public clone inspection of current `main` found changelog/plugin mentions but no obvious checked-in implementation for the actual branch-history selection or remote review execution path. The remaining tails were weaker and did not justify mining further.
6. Snapshot `2026-04-18T22:15:47Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `google-gemini/gemini-cli#25216` looked like the cleanest head because the stack trace points at `loadServerHierarchicalMemory` and a possible tiny Windows-path guard, but it still died immediately on duplicate pressure plus solution ambiguity: the issue already links to possible duplicate `#21975`, bundles Windows virtual-drive behavior with self-upgrade churn, and does not yet narrow the right fix below multiple plausible shapes like local `realpath` fallback versus broader path normalization. The remaining tails were weaker and did not justify mining further.
6. Snapshot `2026-04-18T22:00:11Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `anthropics/claude-code#50542` looked like the cleanest head because the issue is fresh and sounds like a tiny hook-output rendering regression, but it still died immediately on hidden-surface ownership: disposable public clone inspection of current `main` found producer-side `systemMessage` hook code and examples, but no obvious checked-in terminal/UI render path like the claimed `AttachmentMessage.tsx` or `hook_system_message` persistence surface. `mozilla/sumo#2988` looked plausible as locale-routing drift, but it was off-focus and lower leverage than the failed head, so there was no reason to mine further.
6. Snapshot `2026-04-18T21:00:13Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `marcusquinn/aidevops#19719` looked like the cleanest head because the initial issue brief proposed a small workflow exclusion in `.github/workflows/issue-sync.yml`, but owner follow-up widened the bug immediately: title-fallback can also mark unrelated issues done outside the PR body's `For` set when task IDs collide, and the owner explicitly says the originally proposed `For/Ref` fix is insufficient. The thread also has active collaborator dispatch claims and worker escalation on the exact issue, so merge leverage is poor even before implementation. `ptitSeb/box64#3794` was off-focus native runtime regression work and did not justify mining further.
6. Snapshot `2026-04-18T20:00:11Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `rmcrackan/Libation#1711` looked like the only head worth a direct glance, but it died immediately because the issue is just an unfilled support/debugging thread and owner comments still point at DB access, antivirus, permission, disk, or file-lock causes instead of one repo-owned micro wedge. `cameri/nostream#507` was explicit test work rather than a broken-user-behavior fix, so there was no reason to mine further.
6. Snapshot `2026-04-18T19:00:49Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. The run degraded again on GitHub secondary rate limiting, so distrust the shortlist beyond the directly reviewed head. `anthropics/claude-code#50404` looked like the cleanest new head because the issue body proposed a tiny `history.jsonl` fallback for `dailyActivity`, but it still died immediately on hidden-surface ownership: disposable public clone inspection of current `main` could not locate any checked-in implementation for `stats-cache.json`, `dailyActivity`, `lastComputedDate`, or the rebuild path described by the report. `dotnet/runtime#96798` was stale `Known Build Error` noise and `open-metadata/OpenMetadata#25721` was broader ingestion behavior, so there was no reason to mine further.
6. Snapshot `2026-04-18T18:20:14Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `anthropics/claude-code#50478` looked like the cleanest head on raw patch size, but it still died immediately on ownership ambiguity: the issue itself says the broken surface is the desktop/web chat shell, while public repo evidence in this pass did not narrow the behavior to one clearly owned checked-in module. `freeCodeCamp/freeCodeCamp#66991` remained docs-only drift, and the remaining tails were weaker, so there was no reason to mine further.
6. Snapshot `2026-04-18T17:30:03Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `backstage/backstage#33886` looked like the cleanest new head because public code quickly narrows to `plugins/user-settings/src/components/SettingsPage/SettingsPage.tsx`, but it still died before implementation: the issue itself offers multiple valid fix shapes such as wrapper support or a render-function escape hatch, and it immediately picked up a fresh contributor soft-claim. That is not high-leverage enough for the current bar. The trailing shortlist items were weaker and did not justify further mining after the best head already failed.
6. Snapshot `2026-04-18T17:02:27Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. The run degraded again on GitHub secondary rate limiting, so distrust the shortlist beyond the directly reviewed heads. `anthropics/claude-code#50437` died immediately because it is a broad desktop-app crash in a CLI repo with no public micro-fix anchor. `nextlevelbuilder/goclaw#954` looked like the only plausible repo-owned alternative, but it still died on patch-economics: the issue itself widens across permanent system-recovery semantics, owner-ID validation, tenant ownership transfer, and recovery/reset tooling. That is security/config design work, not a defensible micro patch.
6. Snapshot `2026-04-18T16:15:48Z` is now the freshest previously reviewed snapshot and is exhausted. Do not rerun or mine weaker tails from it. `openclaw/openclaw#68237` is a real regression and much sharper than recent false positives, but it still died on patch-economics: public evidence narrows the symptom to SecretRef-backed Slack socket-mode final replies between `2026.4.14` and `2026.4.15`, yet the likely fix point remains split across shared reply-runtime secret resolution, raw-config account rereads, and final reply dispatch. That is not clearly micro enough.
6. Snapshot `2026-04-18T15:23:38Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. The run was degraded by GitHub secondary rate limiting, so distrust the shortlist beyond the directly reviewed head. `anthropics/claude-code#49282` died because the public thread itself widens the fix from a symlink idea into stable macOS `.app` bundle plus launcher-stub packaging work, which is not micro scope. `camunda/connectors#72` remained explicit dependency-dashboard automation noise, and `cnighswonger/claude-code-cache-fix#39` remained owner-task / product-behavior work rather than a crisp broken bug wedge.
6. Snapshot `2026-04-18T14:40:12Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. `anthropics/claude-code#50405` died because it is only a broad Mac desktop app textarea scroll symptom with no maintainer narrowing, no code anchor, and no defendable one-file micro patch thesis. `anthropics/claude-code#50390` remained wrong-surface web/backend behavior, and `foryourhealth111-pixel/Vibe-Skills#182` remained weaker than the failed head and did not justify further mining.
6. Snapshot `2026-04-18T13:40:11Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. `openclaw/openclaw#68113` died because open PR `#68089` already appears to own the same Mattermost slash-command 503 failure surface. `pimutils/khal#1410` remained weaker and off-focus, so it did not justify further mining.
6. Snapshot `2026-04-18T12:40:11Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. `openclaw/openclaw#57738` died because the public evidence widens across Telegram long polling, IPv4/IPv6 fallback, group-policy gating, mention routing, and session persistence, so there is no clear one-file micro patch anchor. `openclaw/openclaw#68545` remained weaker than the failed head and did not justify further mining.
6. Snapshot `2026-04-18T11:40:11Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. `brave/brave-browser#54712` died because the issue only narrows to Linux/X11 VP9 rendering failure that disappears when accelerated decode is disabled, which points toward Chromium/GPU/video pipeline diagnosis rather than a clear Brave-owned micro patch. `lumeland/lume#834` remained weaker than the failed head and did not justify further mining.
6. Snapshot `2026-04-18T10:40:10Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. `anthropics/claude-code#34134` died on stale-plus-duplicate pressure and a broad shared RTL rendering surface across platforms/terminals. `bevyengine/bevy#22733` remained graphics-stack validation behavior rather than a micro patch.
6. Snapshot `2026-04-18T09:40:11Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. `anthropics/claude-code#50322` died because the issue’s own follow-up widened the likely fix surface into PNG canonicalization or API-side image decoding, plus duplicate pressure. `anthropics/claude-code#50336` remained a generic app-crash wrong-surface report, and `CherryHQ/cherry-studio#14368` remained broad scheduler/integration behavior rather than a micro patch.
7. Snapshot `2026-04-18T08:40:12Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. `anthropics/claude-code#50315` died on explicit invalid repo ownership plus Claude web/service surface. `Forsakringskassan/designsystem#3` remained dependency-dashboard automation noise.
6. Snapshot `2026-04-18T07:40:12Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. `anthropics/claude-code#50310` died because the issue itself widens the fix across schema variants, permission routing, and lead approval UX. `anthropics/claude-code#50305` died on billing/account-entitlement ownership. `ptitSeb/box64#2398` died on off-focus emulator/runtime setup plus already-worked-around original symptom.
7. Snapshot `2026-04-18T06:40:12Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. `anthropics/claude-code#50298` died on explicit invalid repo ownership and hidden connector/backend surface. `anthropics/claude-code#42041` died on desktop-app ownership ambiguity plus nearby notification/plugin PR noise.
8. Snapshot `2026-04-18T05:45:47Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. `Forsakringskassan/designsystem#3` died as dependency-dashboard automation noise, and `Mnehmos/mnehmos.rpg.mcp#50` died because direct public code inspection revealed split combat-action ownership across a fake-success consolidated `dash` wrapper, legacy move enforcement, and already-correct engine-level dash state.
8. Snapshot `2026-04-18T05:00:11Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. `anthropics/claude-code#50273` died on invalid repo ownership, `bmad-code-org/BMAD-METHOD#2280` died on workflow/policy redesign scope, and `marcusquinn/aidevops#19632` died on diagnosis-heavy owner-task scope.
8. Snapshot `2026-04-18T04:00:10Z` is exhausted historical context only. Do not rerun or mine weaker tails from it. Its only shortlist item `anthropics/claude-code#50258` failed on solution ambiguity, duplicate-taint, and weak repo-local code narrowing.
9. Snapshot `2026-04-18T03:00:11Z` is also exhausted historical context only. Do not rerun or mine weaker tails from it. Its top hit `Cannoneers-of-Create/CreateBigCannons#864` failed on config-sensitive world-state ambiguity, and its second hit `1024pix/pix#5637` is only dependency-dashboard noise.
10. `t3-oss/create-t3-turbo#1232` has now failed the stricter publish gate. Do not implement it unless new public evidence materially changes one of these:
   - maintainer intent becomes explicit that wiring in `jsx-a11y` is preferred over removing the dependency
   - the value thesis improves beyond mostly DX / lint guardrail value
   - merge-path noise around `tooling/eslint/react.ts` disappears or the repo signals clear appetite for the fix
3. The refresh gate has now been satisfied with a healthier `gh-auth` scan, but scorer output still needs direct code validation before trust.
4. Until the current snapshot ages past 45 minutes or materially new public evidence appears, do not rerun and do not recycle already-killed shortlist items. Snapshot `2026-04-19T04:20:46Z` is still inside that gate after rejecting `anthropics/claude-code#50632`; do not spend another turn on the weaker remaining tail `fitlab-ai/agent-infra#190` unless new evidence materially upgrades it.
5. Expand search again only toward candidates that are stronger than `#1232` on both value and merge-likelihood, not just patch size.
6. Add a diagnosis-ambiguity gate before implementation:
   - reject if the issue has a clear symptom but the actual failing layer is still uncertain
   - reject if public evidence supports multiple explanations like transport-selection, fallback behavior, session state, or config parsing
   - reject if code search does not quickly narrow the issue to one obvious local fix surface
7. Add a solution-ambiguity gate before implementation:
   - reject if issue comments reveal multiple materially different fix paths
   - reject if maintainers are still discussing whether the right answer is code change versus configuration or metadata
   - reject if the best defense is "the UI bug is obvious, so the fix must be small"
8. Add a soft-claim gate before implementation:
   - reject if a maintainer, contributor, or repo automation agent explicitly says they are fixing it now
   - reject if the issue already has an in-progress todo list that reaches commit/PR creation, even before an actual PR exists
   - treat active contributor-agent work comments as low-leverage collision signals, not as free space
9. Add an already-fixed gate before implementation:
   - inspect current `main` for the complained-about code path
   - search merged PRs for the exact warning, error string, or root-cause phrasing
   - reject issues that are more likely unreleased-build lag or stale reporter state than fresh patch opportunities
10. Before any implementation or PR creation, run a PR-collision gate:
   - search for open PRs referencing the issue number
   - search for open PRs with the same fix phrase or target file path
   - reject the candidate if an existing PR already owns the surface
5. Before any implementation or PR creation, run a soft-claim gate:
   - if a maintainer or contributor says they are already working on it, reject unless the signal is stale and clearly abandoned
6. Before any implementation or PR creation, run a micro-scope gate:
   - reject anything that needs broad audit, integration-matrix work, or multi-file design decisions
   - reject anything whose issue body suggests multiple plausible root causes
   - reject anything whose best defense is "still probably small"
7. Final-validator rules:
   - default to reject
   - treat uncertainty as failure
   - reject cleanup-only, cosmetic-only, or speculative wins
   - reject if verification is narrow but the blast radius is broad
   - reject if the PR body cannot explain the value crisply in a few sentences
8. Scan-health rules:
   - treat repeated 403 repo-fetch failures as degraded metadata
   - treat repeated 5xx search failures as degraded search coverage
   - do not trust shortlist rankings or reviewer-ready counts from degraded runs
   - preserve the previously validated candidate when a fresh run is incomplete
9. Discord rules:
   - never send candidate, blocker, or periodic summary messages from the automated loop
   - only send a message after a PR URL exists
   - the PR message must say what changed, why it matters, and why the patch is high value
10. Add an automation-noise gate before implementation:
   - reject dependency dashboards, release approval tickets, stale-bot housekeeping, and other repo-ops workflow artifacts immediately
   - reject bot-authored issues whose body is only checkbox/control-plane maintenance rather than a user bug report
   - treat renovate/mend/release-management dashboards as scoring failures, not near-miss candidates
11. Add a roadmap-control-plane gate before implementation:
   - reject milestone epics, execution-order issues, ADR trackers, and agent-prompt/control issues even when they are fresh and focus-aligned
   - reject issues labeled `type:meta`, `track:product`, roadmap, or equivalent unless there is a separate concrete defect issue with a patchable code path
   - treat owner-authored execution prompts and release-gate checklists as scorer noise, not bounty surface
12. Add a protocol-surface gate before implementation:
   - reject issues whose own fix sketch spans metadata endpoints, auth headers, and client negotiation behavior
   - reject protocol bugs that look small only because each individual change is small while the total correctness surface is not
   - reject when the issue body says the bug is a combination of multiple scope-selection or fallback layers
12. Strengthen the collision gate to read issue comments, not just PR search results:
   - reject when a commenter explicitly says they opened a PR, even if `gh pr list --search` misses it
   - treat issue-thread PR links and assignment requests as hard collision evidence
   - do not rely on search indexing alone for freshness claims
13. When the top believable shortlist items from a fresh snapshot have all been directly invalidated, record the snapshot as exhausted and stop. Do not keep squeezing weaker tails just to produce motion.
14. Add an upstream-ownership gate before implementation:
   - reject when maintainers explicitly say the problem is likely elsewhere
   - reject `can't reproduce` plus `needs triage` crash reports unless public evidence already narrows the fix to one repo-local file
   - reject environment-sensitive Qt/Chromium/rendering failures that still look like dependency or platform breakage rather than app logic
15. Add a hidden-backend/integration gate before implementation:
   - reject issues whose likely root cause depends on GitHub App subscriptions, webhook/event delivery, or server-side trigger plumbing not visible in public repo code
   - reject bugs where the user-facing symptom is in the client surface but the probable fix owner is platform infrastructure
   - reject unless public code quickly narrows the issue to one local file under repo control
16. Add a permissions-policy / trust-boundary gate before implementation:
   - reject when the issue sounds tiny but the actual public fix sketch is policy wiring, allowlisting, or security posture rather than one clear bug in repo-owned runtime code
   - reject when the strongest public mitigation is a config or hook example instead of an obvious product code patch
   - reject stale security-flavored reports unless public code quickly narrows the problem to one module and one verifiable behavior change
17. Add a docs-surface / distribution-drift gate before implementation:
   - reject when public repo code already encodes the correct behavior or requirement and the reported mismatch mainly lives in external docs, package naming, or install messaging
   - reject when the likely patch is just version-floor wording unless the repo-owned docs change is clearly the canonical user entry point and the value is unusually high
   - reject when issue instructions and current repo packaging already disagree in ways that make fix ownership ambiguous
17. Add a toolchain-lock gate before publishing:
   - reject dependency-bump candidates when the repo commits a package-manager lockfile that cannot be updated from the current environment
   - reject if the repo's primary test runner or installer is missing and there is no equally credible local verification path
   - treat independent package repros as supporting evidence, not as a substitute for repo-level lock/test validation
18. Strengthen the collision gate for crowded micro-bugs:
   - reject immediately when the issue thread already enumerates open PRs for the same exact fix
   - reject when PR search reveals multiple parallel patches on the same one-line surface, even if none is merged yet
   - treat “good bug, many active PRs” as exhausted bounty surface, not as competition to join
19. Add a duplicate-taint / team-routing gate before implementation:
   - reject when duplicate automation already points to older root issues in the same area unless public evidence cleanly separates the new report
   - reject team/leader/sub-agent permission bugs when the issue body itself widens the fault surface across IPC, rendering, tmux panes, or extension/remote-control transport layers
   - reject unless public code or maintainer comments quickly narrow the failure to one local module under repo control
20. Add a schema-storage-runtime gate before implementation:
   - reject when a bug report spans API schema, persistence/round-trip state, and runtime execution behavior at once
   - reject when the issue's own fix sketch requires adding fields, storing them, and changing executor behavior before the user-visible bug can disappear
   - reject unless one of those layers is clearly proven to be the only missing piece
21. Add a config-sensitive world-state gate before implementation:
   - reject issues whose reproduction or fix thesis depends on non-default config toggles unless the public code still narrows the change to one tiny owned branch
22. Add a split-surface ownership gate before implementation:
   - reject when the issue symptom is clear but public code shows the behavior is split across a wrapper path, a legacy handler path, and a deeper engine/state layer
   - reject when one layer already implements the expected behavior correctly and the actual bug is disagreement between multiple exposed APIs
   - reject unless the correct fix point is still obviously one tiny file with proportional verification
   - reject bugs that require world save recovery, exact block coordinates, or in-world surgery to recover from corruption unless the failing code path is already tightly isolated
   - reject mod/plugin/game-world crashes when proportional local verification would require heavy runtime setup rather than a focused repo-level test
22. Add an owner-task / internal-brief gate before implementation:
   - reject maintainer-authored task briefs that already prescribe diagnosis steps, multiple fix paths, deploy steps, and live-service verification unless the actual patch still collapses to one tiny repo-local change
   - reject issues that read like internal work tickets or TODO sync output rather than open user bug reports with one narrow failing surface
   - reject when the issue itself expects multi-file edits plus operational deployment before the value thesis is proven
23. Add an invalid-surface gate before implementation:
   - reject immediately when the repo labels the issue `invalid` because the reported product or surface is outside repo ownership
   - do not promote desktop-app, billing, or service issues inside a CLI repo unless public code clearly narrows the fix back into the repo
24. Add a desktop-app surface gate before implementation:
   - reject desktop notification, tray, dock, or window-behavior bugs in CLI repos unless the issue body and public code clearly narrow the problem to a checked-in desktop wrapper under repo control
   - reject when the reporter is clearly describing Claude.ai / app behavior rather than a repo-owned CLI/runtime path
   - treat nearby plugin or hook PRs for similar user-visible behavior as merge-path noise unless one exact code path is obviously owned here
22. Add a product-behavior ambiguity gate before implementation:
   - reject issues when the reporter or first comments present multiple materially different valid fixes, such as behavior change versus filtering option versus documentation change
   - reject notification or monitor bugs when duplicate automation already points at nearby routing or event-delivery issues unless public code cleanly isolates the new defect
   - reject unless direct repo inspection quickly identifies one obvious implementation file and one proportional verification path
22. Add a debug-path / proxy-integration gate before implementation:
   - reject when a bug only reproduces behind a proxy or custom base URL and disappears under `/debug` or another alternate execution path
   - reject when the issue's own theory depends on env propagation differences, wrapped provider behavior, or hidden request routing rather than one visible local file
   - reject unless public code or maintainer comments quickly narrow the failure to a single repo-owned module with no proxy-specific ambiguity
22. Add a multi-error integration gate before implementation:
   - reject when one issue report mixes different failure modes, such as stream-part mismatches plus tool-call count mismatches, without proving one shared local root cause
   - reject when the report is mostly setup/configuration narrative for a proxy stack like LiteLLM + Bedrock rather than a narrowed repo defect
   - reject unless direct code search quickly collapses the blame surface to one file and one tiny behavior change
23. Add a shared-surface gate before implementation:
   - reject when the issue's own fix sketch says the logic should be moved into shared core handling for multiple commands or runtimes
   - reject when public code shows the current behavior already spans parser plus loader/resolver surfaces, even if the symptom sounds like one missing validate check
   - reject parser/resolver/LSP reuse work unless the diff is still obviously one-file and verification remains tiny
23. Add a duplicate-bot / rollup-noise gate before implementation:
   - reject when the top candidate already has a duplicate-bot pointer to an older issue unless public evidence clearly separates the new report
   - reject when labels like `workstream-rollup` or equivalent epic-tracking tags are present and the issue still lacks a tight standalone patch anchor
   - treat large active repos with recurring rollup-labeled shortlist hits as scorer noise unless direct code evidence narrows the fix fast
24. Add a feature-spec gate after refresh:
   - reject issues whose body is already a build spec for new middleware, handlers, wrappers, or route-wide consistency work
   - reject issues labeled as intermediate project work when the acceptance criteria require multiple coordinated behavior changes
   - reject when the issue text reads like "what to build" across several files instead of describing one clear broken behavior
25. Add a long-lived CI-known-issue gate after refresh:
   - reject issues labeled `Known Build Error`, `blocking-clean-ci`, `JitUntriaged`, or equivalent infra-triage labels unless public code already narrows the bug to one small owned fix surface
   - reject build-log issues whose comments span months and still debate root cause such as OOM, SIGKILL, flaky infra, or broad subsystem instability
   - reject recurring ReadyToRun/JIT/CI failure threads when the best public explanation is still subsystem triage rather than a tiny patch thesis
26. Add an explicit-upstream gate after refresh:
   - reject when the issue title or body directly says the regression lives in another repo or upstream runtime/component
   - reject when the issue text explicitly says no local repo code change is needed
   - reject when same-surface PR traffic already exists in the local repo while the issue still points upstream for the real fix
26. Add a stale-core-surface gate after refresh:
   - reject stale issues in very large repos when the thread only contains stale-bot nudges plus user confirmations, with no maintainer narrowing toward a fix file or root cause
   - reject document-tab, GUI-state, or linked-resource lifecycle bugs when the public symptom spans shared core behavior rather than one obvious local guard
   - reject when nearby PR traffic already touches the same broad surface, even if no PR explicitly references the issue number
27. Add an open-call / staffing gate after refresh:
   - reject issues that are calls for hires, DRIs, owners, contributors, bounties, or role allocation even if they contain focus keywords like agent, platform, or revenue
   - reject project-governance, editorial-policy, or operating-model discussions that do not describe a broken code path
   - treat focus-aligned vocabulary without a concrete defect as scorer noise, not bounty surface
28. Add a billing / account-state gate after refresh:
   - reject issues about credits, subscriptions, billing balances, plan expiration, or entitlement state unless public repo code clearly owns the failing behavior
   - reject when the strongest ownership signal is labels like cost, billing, subscription, credits, or account rather than a repo module
   - reject when the likely fix owner is hidden service/accounting infrastructure and the issue body offers no repo-local patch anchor
29. Add a maintainer-reserved / rollup gate after refresh:
   - reject issues labeled `maintainer only`, `internal`, `do not contribute`, `rollup`, epic, or equivalent ownership-control labels even if the symptom sounds small
   - reject when a supposed bug issue is simultaneously acting as workstream tracking or roadmap aggregation
   - reject when same-surface PRs already exist under maintainer-owned issue control, because leverage is already gone
30. Add a shortlist-shape gate after refresh:
   - if the top believable candidate is docs-only drift, explicit feature work, obviously non-micro compiler/runtime work, already claimed by an open PR/member fix comment, or blocked by large-surface verification requirements like API-key-gated repro in a huge repo, mark the snapshot exhausted and stop
   - do not keep squeezing weaker tails once the best item already fails the bar on category, collision, or verification economics alone
   - prefer waiting for a genuinely new candidate over generating duplicate rejection churn
31. If the final validator rejects, record the exact rejection locally and move on without publishing anything.
32. If Viktoor redirects focus to a topic, org, or repo family, update `FOCUS.json` first, then let the search adapt.
