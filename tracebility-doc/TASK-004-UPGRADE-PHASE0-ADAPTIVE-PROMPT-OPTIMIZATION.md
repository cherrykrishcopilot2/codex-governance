# TASK: 004 - Upgrade Phase 0 with adaptive prompt optimization

## Understanding

Date/timezone: 17 October 2026, Asia/Calcutta. Predecessor: [Task003](TASK-003-UIER-FIRST-EVIDENCE-POLICY.md).

The user authorized an update to the existing global Phase 0 instructions. Add prompt assessment and proportional optimization to the pre-execution gate. Preserve `RUN_TASK:` behavior, UIER, evidence, context, security and verification rules. Do not change `config.toml`, skills, application repositories or historical records. Do not commit, push, deploy or install tools.

Acceptance: an unprefixed new task receives a prompt-only assessment, optimization choice, model/effort recommendation and ready-to-paste `RUN_TASK:` prompt, then stops. A prefixed task bypasses Phase 0 and follows normal permissions. The response stays proportional. Unknown model availability is not invented.

## Implementation

Replaced only the existing Phase 0 section in `C:/Users/CharanSaiM/.codex/AGENTS.md`. The new section classifies objective, complexity, risk, scope, type and workload. It defines unchanged, light and structured prompt optimization; requires preservation of intent and explicit unknowns; prohibits tools and file access before confirmation; and supplies the requested response template. It retains the RUN_TASK bypass, follow-up behavior, model compatibility and execution safeguards.

No other instruction, skill, application repository, historical task record or model configuration was intentionally changed. This task record and the existing task index are the governance workspace's required UIER traceability.

## Execution

Observed: listed the sizes of the global file, task index and predecessor record before reading them. Read the current global instructions, existing index and Task003. No application repository was accessed.

The first patch attempt failed because its context did not match the current Phase 0 text. It made no change. I reread the exact live section and applied a replacement targeted from the Phase 0 heading to the end of the file.

Static checks passed: exactly one Phase 0 section exists; all text before it matches the pre-edit text; the required assessment and optimization fields are present; the prompt-only ban on tools/files is present; the ready-to-paste prompt begins with `RUN_TASK:`; prefixed tasks skip Phase 0; ordinary follow-ups do not repeat it; normal permissions, uncertainty handling and no permanent model table remain explicit. Phase 0 also retains the existing execution safeguards. No runtime or fresh-session behavior test ran.

`config.toml` was not a patch target and no command wrote to it. Its current SHA-256 is `BE7AAE7115C3A49A0F393F0E5A49D922B568539C74D1CFCA9C41CE4029B40090`. Task003 recorded an earlier hash, `D22449BFAF6B88CB6033A366CCA98FC0431E0F83468836C07A787A47CD08FA03`. This task did not capture a pre-edit hash, so the time or cause of that difference is unknown. Do not attribute it to this change without further evidence.

## Results

Status: Complete for the authorized global instruction update. The current global file SHA-256 is `4B56A3CD668043CA38C868A03FF84010B18E46D649211D37163DDA1566B2F9BD`. No model was selected or changed. There is no commit or workflow run ID. Future-session behavior remains unverified until observed.

Next task: Not assigned.
