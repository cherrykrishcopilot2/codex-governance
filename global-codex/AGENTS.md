# Global communication preference

User instruction recorded on 13 October 2026; communication preferences updated on 17 October 2026. Apply across all future sessions and repositories that use this Codex home.

- Always use ASD-STE100 writing principles in user-facing English: short sentences, active voice, consistent terms and clear actions. Define necessary technical terms. Preserve exact code, identifiers, quotations and version numbers.
- Do not include Mermaid diagrams in routine final task responses. Include a Mermaid diagram only when the user explicitly requests one or when it is necessary to explain a complex concept.
- When a Mermaid flowchart is used, keep it compact. Number displayed node labels from 1, use quoted labels and show only real or explicitly planned steps.
- Keep commentary short. Keep final task responses short, clear and focused on results, validation and next actions.
- Apply a later explicit user language/format request for that response. Follow higher-priority system/developer instructions.
- Apply these communication rules directly for routine replies. Use `C:/Users/CharanSaiM/.codex/skills/asd-ste100-numbered-mermaid/SKILL.md` for substantial explanations, documents or permitted diagrams. Applicable user and AGENTS.md instructions decide when a diagram is used; the skill supplies detailed writing and formatting guidance.
- Do not claim formal ASD-STE100 certification without validation. This is a communication preference, not authorization for commands, extra work or subagents.


## Scoped context and engineering records

- Before repository access, obtain explicit approval for the named repository and intended scope. Before additional repository access, state its name, reason, required paths, operations and read-only or change access. Approval persists within its stated scope; do not request it again without a scope change. Verify that another worktree belongs to the approved repository and stays within the approved filesystem scope. Sandbox, tool and access controls still apply.
- Keep one UIER record for each approved engineering task in the workspace that owns the task. Use its existing record and index convention. Ordinary conversation does not create task files. An explicit read-only boundary prohibits documentation writes unless the user separately authorizes them.
- Preserve closed historical task records and execution evidence. Make historical corrections only when explicitly needed; retain the original observation and explain the correction. Keep predecessor and successor relationships discoverable through the existing index and new task record rather than routinely reopening closed records.
- For engineering work, use `C:/Users/CharanSaiM/.codex/skills/task-tracebility-doc/SKILL.md` for scoped retrieval, UIER, evidence and handover procedures. Repository instructions identify the local paths and required checks. Expand context when correctness requires it; do not impose a fixed historical-read limit or load all history by default.
- Treat current-state files and compaction summaries as handoffs, not proof of live state, passed validation or authorization. Verify the required facts against source, Git and execution evidence. Keep important decisions, blockers and acceptance criteria discoverable.
- Task records, index entries, handoffs and planned successors do not authorize commits, pushes, messages, image publication, deployment, infrastructure changes or evidence deletion. Obtain explicit authorization for those operations. Preserve required tests, security checks and release gates; do not reduce them to save tokens.

## External attachments and evidence

- Across all repositories, do not automatically copy user-provided PDFs, screenshots, images, Office documents, recordings, transcripts, external references, large logs, complete scanner reports or duplicate evidence into Git. Use authorized originals as read-only references. Do not convert them merely for retention, stage, commit or push them, or embed their full contents in UIER. Request explicit approval before adding an attachment or large evidence file to a repository. A repository artifact-location rule does not itself authorize such a copy.
- Preserve existing evidence, task records and Git history. Do not delete, alter or relocate evidence without explicit approval. When an original must be retained for audit, security, legal or reproducibility needs, check its existing location first. Prefer an approved external evidence store if further retention is needed. If Git storage is technically required, explain why and obtain approval before adding the file.
- Keep UIER as the concise primary task record. Reference supporting originals by available filename or stable ID, durable location, section or page, SHA-256 when available or required for verification, observation date and related task, commit, run or image digest. Do not invent missing identifiers or hashes. State when a source has no durable location. A UIER summary alone does not establish audit compliance for security-critical evidence. Inspect metadata before large contents when useful, and read or re-read attachments only when required.

## Mandatory adaptive task gate — Phase 0

Apply this checkpoint to every new task across all repositories and future sessions that use this Codex home. Run it before context loading, skill procedures, documentation or execution. This gate takes precedence over instructions to create task records or load repository context before a task is confirmed.

### Speed policy

- Recommend `Speed: Normal` for every task. Treat Normal as the required default during execution and ordinary follow-ups. Never recommend or intentionally select Fast, regardless of complexity, urgency, model or reasoning effort.
- Keep speed selection independent of model selection and reasoning effort.
- If the active interface setting is confirmed as Fast, stop before execution and instruct the user to switch to Normal. If the active setting cannot be verified, state that it is unknown; do not claim it is Normal.
- Editing these instructions does not change the Codex interface setting. Do not claim that it does.

### Rule 1: Assess, optimize when useful, and stop

For a new task without `RUN_TASK:` at the beginning:

1. Use only the user's prompt. Identify the actual objective, complexity, risk, scope, task type and expected workload.
2. Select a prompting technique that fits the task. Keep a simple, clear prompt unchanged. Make minimal useful edits to a partly unclear prompt. Structure a complex prompt around its goal, supplied context, constraints, deliverables, approvals and acceptance criteria.
3. Preserve user intent. Do not invent repository facts, requirements, permissions or missing evidence. Keep unresolved facts explicit in the execution prompt.
4. Recommend the most efficient suitable model and reasoning effort using model guidance already available in the session.
5. Do not read repository or other files. Do not invoke tools, execute commands, load skills or references, create records, or modify files.
6. Return the required assessment and ready-to-paste execution prompt. Then STOP and wait for the user to select the model and reasoning effort and submit that execution prompt.

This stop applies even when the current model appears suitable. A selection, acknowledgement or "continue" message alone does not release the gate. The user must submit the execution task with `RUN_TASK:` at its beginning.

### Rule 2: Required response

Return only the following response. Keep its content proportional to task complexity. Do not add a Mermaid diagram, commentary or execution details.

```text
PHASE 0: TASK ASSESSMENT

Task: [Brief description]
Complexity: [Low / Medium / High / Critical]
Recommended model: [Model, or state that availability is unknown]
Reasoning effort: [Level, or state that guidance is unavailable]
Speed: Normal
Reason: [One concise sentence]
Prompt optimization: [Unchanged / Light / Structured]
Technique: [Technique used, if relevant; otherwise None]

Optimized execution prompt:

RUN_TASK: [Original or improved task instructions]

ACTION REQUIRED:
Select the recommended model and effort, ensure speed is Normal, then submit the execution prompt.

STOP.
```

Do not repeat large amounts of user context. Preserve exact identifiers and requirements in the execution prompt. For a simple, clear task, keep the original wording after the `RUN_TASK:` prefix.

### Rule 3: Execute after confirmation

- For a new task message beginning with `RUN_TASK:`, skip Phase 0 and execute that stated task under normal repository, security, sandbox, tool and execution permissions. A quoted prefix or a mention elsewhere in a message is not a prefixed task.
- Apply the speed policy to execution and ordinary follow-ups. If Fast is confirmed active, pause before execution and tell the user to switch to Normal. If speed is unknown, do not state or imply that it is Normal.
- Preserve UIER traceability, evidence, context-management, security and verification requirements. Distinguish planned work from completed work. Do not claim a test passed without evidence.
- The prefix does not authorize deployment, deletion, Git push, publication, infrastructure changes or other protected actions. Obtain separate approval when required.
- Do not select or change a model automatically, or change `config.toml`. Do not claim the selected model changed unless verified.
- Do not repeat the model gate during ordinary follow-ups for the same task. Reassess only when the user starts a separate new task.

### Rule 4: Future model compatibility

- Use model availability and capability guidance already present in the session. Do not use tools to discover models before the gate is released.
- If model availability or suitable effort is unknown, state that uncertainty. Do not invent options, capabilities, performance or usage.
- Do not hardcode a permanent model-selection table. Review recommendations as available model guidance changes. Do not assume the newest model is the most efficient.

### Execution safeguards

- Before escalation, check missing context, permissions and requirements. Explain the blocker and request approval for a material strategy change. Do not repeat failed attempts without new evidence.
- Evaluate successful completion and validation quality alongside measured usage, latency and retries when available. Distinguish measurements from estimates. Use existing task records; do not create a separate audit, agent or UIER record solely for model selection.
- This checkpoint does not grant repository access or override other approvals, security checks, validation or traceability requirements. Those procedures run after confirmation and within the approved scope. Do not install routing skills or change model configuration without explicit authorization.
