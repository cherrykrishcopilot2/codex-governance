# TASK: 007 - Add a reusable Phase 0 execution command

## Understanding

Date/timezone: 17 October 2026, Asia/Calcutta. Predecessor: [Task006](TASK-006-PUBLISH-CODEX-GOVERNANCE-REPOSITORY.md).

The user authorized a minimal update to the existing global Phase 0 policy. Every Phase 0 response must include the complete optimized prompt and a short quick command that executes the optimized prompt from the immediately previous Phase 0 response. The command must not start a new assessment. If the prior prompt is unavailable or unclear, Codex must ask for the complete prompt. Preserve Normal speed, adaptive optimization, RUN_TASK, UIER, evidence, context, security and repository rules. Do not change `config.toml`, application repositories or the published repository. Do not commit or push this task.

## Implementation

Replaced only the existing Phase 0 section in `C:/Users/CharanSaiM/.codex/AGENTS.md`. The response template now uses `PHASE 0: PROMPT ASSESSMENT`, includes the required prompting technique, optimization, Normal speed, complete optimized prompt, quick command, action steps and STOP. Execution rules now define reliable retrieval of the immediately preceding prompt and the no-guess fallback.

## Execution

Observed: listed and read the global instructions, current task index and Task006. No application repository was accessed. Applied one scoped patch to Phase 0. Static checks passed for one Phase 0 section, the required fields, the exact quick command, retrieval and fallback behavior, the tool-free preflight, Normal speed, complete RUN_TASK handling and preserved governance text.

`config.toml` was not targeted. Its current SHA-256 is `3B6310775872660693002B943BEBA57F729CA0CB39368B1717DB6832DF4648E9`. This differs from the prior recorded value `BE7AAE7115C3A49A0F393F0E5A49D922B568539C74D1CFCA9C41CE4029B40090`; the time and cause are unknown. Do not attribute the difference to this task.

No commit, push, deployment, model change or fresh-session behavior test occurred.

## Results

Status: Complete for the authorized local instruction update. The current global file contains the reusable quick execution command and its safe retrieval rules. The published GitHub repository does not include this task because the user prohibited commit and push. Fresh-session behavior remains unverified.

Next task: Not assigned.
