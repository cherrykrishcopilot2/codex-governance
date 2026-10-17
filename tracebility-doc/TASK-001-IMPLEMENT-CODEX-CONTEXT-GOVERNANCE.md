# TASK: 001 - Implement scoped Codex context governance

## Understanding

Date/timezone: 17 October 2026, Asia/Calcutta.
Owner: the independent `codex-governance` workspace. Previous task: none in this workspace. The read-only discovery and design are retained in the current chat; they are not pre-existing task files.

Implement the approved minimal governance design for the current Codex home and the pilot repository `cherrykrishcopilot2/arc-runner-image-poc`, branch `release/honeywell-factory`, worktree `arc-honeywell-factory`. Preserve ASD-STE100 writing, optional diagrams, Phase 0, complete historical records, raw evidence, user changes, security checks and release gates. Do not install skills, create agents, commit, push, publish, deploy or access other repositories.

Authorization: the earlier `Continue` message was explicitly clarified as explanation-only. No implementation followed that message; only the skill-creator instructions were read. The later `Proceed with execution` message explicitly authorizes this rollout. Sandbox permissions remain separate.

Acceptance: applicable instructions and skill metadata agree; the existing pilot index remains the task authority; current state is concise and verified; Phase 0, historical task records, raw evidence and runtime source remain unchanged; links resolve; rollback copies exist. Fresh-session behavior and token savings require later measurements and must not be claimed from static checks.

## Implementation

Local rollout is complete. The governance workspace was empty and had no Git metadata or existing task directory. This is its first numbered record; no pilot task ID is reserved.

Shared changes applied: global `AGENTS.md`, the two existing skill entrypoints, and the communication skill's existing UI metadata. Global policy now owns repository boundaries and historical preservation. The traceability skill owns scoped retrieval, UIER, evidence and compaction procedures. The communication skill and its UI prompt no longer require a diagram for every final answer. Implicit invocation remains enabled. No skill was installed and no model configuration changed.

Pilot changes applied: repository `AGENTS.md`, existing task index, documentation entry point, a historical notice on the implementation plan, and one new `docs/charan-doc/CURRENT-STATE.md`. The existing index owns the active-task pointer; dependency fields retain Unknown as `Not recorded`. Only Task110's explicitly verified dependencies on Tasks106/108/109 were populated. The current task is None assigned; Task117's completed document is not an approved successor.

The implementation plan's original dated body is exact. Closed numbered task records and the parent workspace instructions are unchanged. Required factory-specific controls are explicit in repository instructions instead of relying on a parent file outside the Git root. Meeting and PSER controls are retained.

Evidence owner: this independent governance workspace. The pilot contains only its four edited existing files and one new state file for this rollout. It has no duplicate governance UIER record, index, skill, or numbered successor stub.

## Execution

Observed before target edits:

- Reused the Phase 1 discovery. The pilot has 46 task records; TASK-111 through TASK-117 are new and uncommitted. HEAD was `fd7e5ff595df162e550dbc2f5e9308dbe57b29cf`; the selected source repair is commit `6199f4f037c7176504ccb5c4b05ba8d882c67948`.
- Verified the eight proposed existing target files still match discovery contents. Listed paths and sizes before reading. Inspected existing skill metadata and the bundled validator.
- The current record and index are the first implementation artifacts. Rollback capture and validation results will be recorded below after execution.

### 17 October 2026 — Baseline, edits and verification

1. Ran `verify-governance.ps1 -Mode Capture`. It verified origin and branch with read-only Git commands using `--no-optional-locks -c core.longpaths=true`. The per-command option saves no configuration. Captured exact bytes for eight existing target files and SHA-256 fingerprints for 428 protected files. Baseline HEAD remains `fd7e5ff595df162e550dbc2f5e9308dbe57b29cf`.
2. Saved [global patches](evidence/task-001/global-changes.patch) and [pilot patches](evidence/task-001/pilot-changes.patch). Checked every target hash against the baseline and required the new state path to be absent. Split the saved patch bundles into nine individual update/add blocks to stay below Windows native argument limits. Applied them through `C:/Users/CharanSaiM/AppData/Local/OpenAI/Codex/bin/e78bad9887fa50cf/codex.exe --codex-run-as-apply-patch`. Each returned success. Only the eight approved existing files and new state file were targeted. Checked the unchanged Phase 0 suffix after every patch.
3. Ran `verify-governance.ps1 -Mode Verify`. All ten preservation checks passed: protected files, rollback bytes, Phase 0, HEAD, staging, runtime source, new-file scope, index metadata, links and historical plan body. The report checked 64 entry-point file links. All 46 old index rows retain their original ID/topic/status/date/record-link values.
4. Invoked the bundled `skill-creator/scripts/quick_validate.py` for each updated skill with the bundled Python, `-B -X utf8`. Both exited 1 before validation with `ModuleNotFoundError: No module named 'yaml'`, from `import yaml` at line 10. This is a validator environment failure, not a passing skill validation. Checked existing bundled Python/Node/PowerShell parser availability; no suitable existing PyYAML parser was found. Installed nothing. A broad runtime inventory returned truncated output; parser selection used the explicit availability results, not omitted inventory contents.
5. Ran [review-skill-metadata.py](evidence/task-001/review-skill-metadata.py) with the same Python and `-B -X utf8`. All three restricted metadata checks passed. The helper checks the two plain-string YAML frontmatter mappings and the UI file's quoted-string/boolean mappings. It is not a general YAML parser or a substitute claim that the bundled validator passed.
6. Reviewed ten realistic policy cases directly in [POLICY-REVIEW.md](evidence/task-001/POLICY-REVIEW.md). No independent agent or new session ran. The updated global instructions were reinjected into this chat after the edit, which establishes current-session visibility only.
7. Rechecked the nine edited/new target hashes against the completed verification report. Wrote [metrics.json](evidence/task-001/metrics.json). Shared global policy, two skills and UI metadata total 16,454 bytes after the change versus 18,306 before. These are measured file bytes, not model input tokens, cached usage or demonstrated task savings. Active model/effort and token counters are unavailable. Configuration still says `gpt-6.1-sol` / `high`; configuration is not evidence of the active selection.
8. Checked the governance task/index navigation: all 12 file links resolve. The record has all four UIER sections and an unassigned successor footer. Reviewed the final preservation report rather than repeating unchanged runtime tests.
9. The host refreshed its available-skills catalog with both revised descriptions during this session. This verifies current-session discovery metadata, not automatic activation or a fresh-session behavioral result. The user's follow-up did not authorize dependency installation or another agent.

Primary evidence:

- [Baseline and exact rollback-copy mapping](evidence/task-001/baseline.json).
- [Preservation helper and executed Git checks](evidence/task-001/verify-governance.ps1).
- [Preservation verification: PASS, ten checks](evidence/task-001/verification-001.json).
- [Restricted metadata results and retained bundled-validator failure](evidence/task-001/skill-metadata-review.json).
- [Measurements and explicitly unavailable counters](evidence/task-001/metrics.json).

The 428 protected files include 46 numbered task records, 266 evidence files and 67 runtime files, plus other repository material, global configuration and parent instructions. Git internals and the existing large `.out` build tree were excluded from byte-fingerprint coverage; no operation targeted them. A fingerprint check establishes retained bytes at the recorded verification time, not a passing runtime or cloud gate.

## Results

Status: Local implementation complete. Ten preservation checks and three restricted metadata checks PASS. The bundled skill validator remains blocked by missing PyYAML. Fresh-session discovery/behavior and representative before/after token measurements remain untested; no savings or universal future-session behavior is claimed.

No runtime source, tests, release gates, historical task records, raw evidence, model configuration or parent instructions changed. No commit, staging change, push, image publication, infrastructure action, external message or additional agent occurred.

### Rollback procedure

Rollback has not been executed and requires an explicit request. Use the baseline's eight `managed` entries to map exact `before/*.before` copies to their original absolute paths. Before restoring a target, compare its current SHA-256 with the corresponding `managedAfter` value in the successful verification report. If it differs, stop and reconcile the newer change rather than overwriting it. Restore only that rollout-owned target from its verified backup; obtain the required sandbox permission for external paths.

Do not use a broad Git reset, checkout, clean or recursive removal. Preserve all pre-existing uncommitted document moves and new tasks. Retain the new current-state file as a superseded artifact if reverting adoption; do not delete execution evidence. Record the rollback outcome in this task without rewriting closed factory records.

### Handover

- Starting point: this record and [task index](tasks.md). Use the execution evidence produced under `evidence/task-001/`.
- Remaining verification: in a user-started fresh session, check global/repository loading, one routing header for a new task, no extra routing checkpoint for a follow-up, routine replies without diagrams, read-only work without writes, and cross-repository access approval. No fresh-session test has yet occurred.
- Measurement follow-up: compare maintenance, regression and dependency-heavy tasks at comparable scope/revisions. Capture actual tokens/cache/model/effort, returned content, historical reads, tool calls, agents, retries, elapsed time and validation quality in their existing task evidence. Do not treat file-byte reduction as measured token savings.
- Acceptance met locally: the protected hashes, Phase 0, Git state, source/test preservation, index relationships, current navigation and restricted metadata checks. Bundled validator and fresh-session behavior remain limited as stated above.
- Authorization: local rollout complete. No further technical implementation, dependency installation, commit, push, remote operation or agent is approved by this handover. The user's explicit future task controls the next action.

Next task: Not assigned.
