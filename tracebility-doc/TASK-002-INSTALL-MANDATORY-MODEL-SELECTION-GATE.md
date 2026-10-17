# TASK: 002 - Install the mandatory model selection gate

## Understanding

Date/timezone: 17 October 2026, Asia/Calcutta.
Previous task: [Task001](TASK-001-IMPLEMENT-CODEX-CONTEXT-GOVERNANCE.md).

The user explicitly authorized this configuration-update request to execute without the new preflight. Replace only Phase 0 in the existing global `C:/Users/CharanSaiM/.codex/AGENTS.md`. New tasks without `RUN_TASK:` must receive only the specified recommendation and stop before tool use, repository access, records or execution. A prefixed task proceeds under normal permissions. Ordinary follow-ups stay with that task. Preserve the other global sections and all existing security/traceability requirements. Do not change configuration, select a model, install skills or access project repositories.

## Implementation

Status: Implemented. Replaced the previous conditional routing and model table with the mandatory prompt-only gate, exact response template, RUN_TASK confirmation rule, ordinary follow-up handling and future-compatible model guidance. Preserved non-conflicting escalation, measurement and authorization safeguards within Phase 0. All sections before Phase 0 remain exact.

This workspace owns one UIER record for the authorized configuration change. No preflight task record will be created for future unprefixed tasks under the new policy. No pilot task ID is assigned.

## Execution

Observed: listed the global file before reading it; confirmed its current Phase 0 and preceding communication/context sections. No global `AGENTS.override.md` is present. Captured the current `config.toml` hash without reading its contents. Used only the current governance index and task filenames to select ID002; no closed task was reopened.

The current configuration hash differs from the older Task001 snapshot. Treat that intervening state as user-owned. Preserve the current value; do not restore an older configuration.

Execution evidence:

1. Ran [verify-phase0.ps1](evidence/task-002/verify-phase0.ps1) with `-Mode Capture`. Saved the current global file as [global-agents.before](evidence/task-002/global-agents.before) and its SHA-256 plus the current configuration hash in [baseline.json](evidence/task-002/baseline.json). Verified the rollback copy against the original.
2. Prepared [phase0.patch](evidence/task-002/phase0.patch), targeting only the old Phase 0 section in the existing global file. Checked the target's hash again before applying the patch through the existing Codex apply-patch engine. The sandbox approval applied only to this scoped global edit and its verification.
3. Ran the same helper with `-Mode Verify`. [verification.json](evidence/task-002/verification.json) records PASS for all 11 static checks: unchanged preceding sections, unchanged current config, exact rollback copy, one Phase 0 section, removal of conflicting old routing/table, mandatory tool-free stop, prefix/follow-up rules, no automatic model change, future compatibility, no global override and the exact recommendation template.
4. The host reinjected the updated global file into this session. This confirms current-session instruction visibility. No independent session or model-selection test ran. No model or reasoning effort was selected or claimed to have changed.

No pilot or other project repository was accessed. No AGENTS.md or SKILL.md duplicate was created. Skills and `config.toml` were not modified. Task001 remains immutable; its verified successor relationship was added only to this workspace's existing index.

## Results

Status: Complete. The global instruction gate is installed and statically verified. Future separate tasks without the prefix must stop at the specified recommendation, even when the current model appears suitable. Prefixed tasks and their ordinary follow-ups proceed within normal permissions.

This is an instruction policy, not a new technical sandbox or an automatic model selector. Fresh-session behavioral compliance is not established by the file checks. The installation request's explicit exemption remains valid through verification and reporting; it does not create a permanent configuration-task bypass.

Rollback, if explicitly requested: compare the current global SHA-256 with the post-change value in `verification.json`. If it differs, reconcile newer user edits before restoring. Restore only the verified `global-agents.before` copy to the named global file with required sandbox permission. Do not touch configuration, skills, prior records or project repositories.

### Handover

- Starting point: this record and [task index](tasks.md).
- Remaining work: none for this authorized installation. Fresh-session behavior is untested and should be observed during future user tasks without bypassing the gate for a diagnostic.
- Acceptance met: the mandatory stop, exact response format, RUN_TASK execution rule, follow-up handling and future-model guidance are present; conflicting old routing is absent; other global content and the current configuration are unchanged.
- Authorization: this configuration installation is exempt from its new gate. That exemption ends with this task and is not a standing bypass for future tasks.

Next task: Not assigned.
