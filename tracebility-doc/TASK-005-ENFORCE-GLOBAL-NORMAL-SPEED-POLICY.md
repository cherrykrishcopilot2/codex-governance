# TASK: 005 - Enforce the global Normal speed policy

## Understanding

Date/timezone: 17 October 2026, Asia/Calcutta. Predecessor: [Task004](TASK-004-UPGRADE-PHASE0-ADAPTIVE-PROMPT-OPTIMIZATION.md).

The user authorized a minimal update to the existing global instructions. Recommend Normal speed for every task. Never recommend or intentionally select Fast. Apply the rule to Phase 0, execution and ordinary follow-ups. Keep speed separate from model and reasoning choices. Do not claim the active setting is Normal unless verified. If Fast is confirmed, pause before execution and ask the user to switch. Preserve prompt optimization, RUN_TASK, UIER, evidence, context, security and repository rules. Do not change `config.toml` or application repositories.

## Implementation

Added a Speed policy under Phase 0 in `C:/Users/CharanSaiM/.codex/AGENTS.md`. Updated the Phase 0 response fields to include `Speed: Normal` and an optimized execution prompt. Updated the action step to require Normal speed before resubmission. Added execution and follow-up handling for detected Fast and unknown settings. The policy states that editing instructions does not change the interface setting.

No skill, application repository, historical task document or `config.toml` was intentionally modified. This task record and the existing task index provide UIER traceability.

## Execution

Observed: listed the sizes of the global instructions, task index and predecessor record. Read those files. No application repository was accessed.

The scoped patch changed only Phase 0. A text comparison confirms that all content before Phase 0 matches the pre-edit file. Static checks pass for: Normal as the recommended speed; no Fast recommendation or selection; independence from model and effort; stop on confirmed Fast; no claim when unknown; the Phase 0 speed field and required action; execution/follow-up coverage; preserved adaptive prompt optimization and RUN_TASK behavior; and retained evidence, UIER and security rules.

The current global `AGENTS.md` SHA-256 is `03CBE5967B4904F0307CA7245806D4D667DA7F507BD35E1B72C1CED4A5FCDE9A`. The current `config.toml` SHA-256 is `BE7AAE7115C3A49A0F393F0E5A49D922B568539C74D1CFCA9C41CE4029B40090`, which matches the value recorded in Task004. No command or patch targeted `config.toml`.

No interface speed setting was inspected. No model or speed was selected by this task. No fresh-session behavior test ran. There is no commit or workflow run ID.

## Results

Status: Complete for the authorized instruction update. Phase 0 now recommends Normal and includes the requested optimized prompt field and action. Execution and ordinary follow-ups must follow the same speed policy. Runtime speed remains unknown until the interface reports it; editing `AGENTS.md` does not set it.

Next task: Not assigned.
