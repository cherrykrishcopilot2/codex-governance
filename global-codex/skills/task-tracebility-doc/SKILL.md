---
name: task-tracebility-doc
description: Maintain UIER records, scoped context retrieval, evidence and handoffs for approved engineering tasks, explicit task-documentation requests and existing-task continuation. Ordinary conversation and read-only work without documentation-write authorization do not create files.
---

# Task traceability and scoped handover

Use the applicable global instructions for shared policy and authorization. Use repository instructions for local paths, commands, security controls and release gates. This procedure does not grant access or expand an approved task.

## Activate and choose the record

- Use this workflow for approved engineering work, an explicit request to document a task, or continuation of an existing task. Respect read-only boundaries. Give read-only results in the requested channel; do not create a record merely because this skill is available.
- Resolve the owning workspace before writing. Use its existing task directory and index. Use `tracebility-doc/tasks.md` and `tracebility-doc/TASK-###-SPECIFIC-TASK-NAME.md` only when no local convention exists. Do not create duplicate records across repositories or worktrees.
- Continue the same record for the same approved task. Choose the next unused ID from file names and the index for a distinct task. Account for parallel work. Do not reserve empty successor files or infer approval from a planned successor.
- Select meaningful updates and handover points. Do not repeat the entire conversation, add a second UIER recap or create a new task for each response. A documentation-only result does not establish implementation or deployment.

## Load relevant context

1. Confirm the approved repository and applicable instructions. Verify repository identity, branch, revision and working-tree state without changing them.
2. List relevant file paths and sizes before reading contents. Use file names, the existing index and targeted searches; keep tool output bounded and recover required evidence after truncation.
3. Read the current-state file identified by repository instructions. Read the existing task index and its active-task pointer. If either is absent or stale, identify the gap and verify the required state from Git and targeted records; do not invent missing state or create replacements without write authorization.
4. Read the active task and its immediate predecessor when relevant to acceptance, decisions or unfinished work. A previous number is not by itself a verified dependency. If no active task is assigned, do not declare the latest completed task active.
5. Inspect source files and validation requirements needed for the approved work. Load complete selected instruction files; load skill references or long templates only when the selected workflow requires them.
6. Before opening older history, state the exact document and reason. Required reasons include a dependency, unresolved decision, regression, security control or validation requirement. Ask before nonessential historical reads. Follow the applicable repository approval rule before crossing a boundary, including links to sibling sources.

There is no fixed limit on relevant reads. Re-read a file when it changed, a compacted context lost necessary detail or a new requirement makes the content relevant. Do not treat truncated output, a file name or an index status as inspected execution evidence.

## Handle attachments and original evidence

- Inspect filenames and metadata before large attachments when useful. Read only the parts needed for the current task. Re-read previously analyzed material when revalidation or a new requirement makes it necessary.
- Use authorized user attachments as read-only sources. Do not automatically copy, convert for retention, stage, commit or push PDFs, screenshots, images, Office files, recordings, transcripts, external references, large logs, complete scanner reports or duplicates into an application repository. Do not paste full attachment contents into UIER. Ask for explicit approval before adding an attachment or large evidence file to Git. Preserve existing evidence and history; do not delete, alter or relocate it without approval.
- For each material decision or verified result, cite the original evidence in UIER with available filename or stable ID, durable location or link, relevant section or page, SHA-256 when available or needed for verification, observation date, and related task, commit, workflow run or image digest. Do not invent missing values; state when no durable location exists. A summary does not replace retained original evidence for a security or audit requirement.
- When retention is required, check whether the original location suffices. Prefer an approved external evidence store when it does not. Link the retained original from UIER. Explain a technical need for repository storage and obtain explicit approval before committing the attachment.

## Write one concise UIER record

Head the record `TASK: ### - <specific task name>`. Retain the project's existing numbering and meaningful historical observations.

### Understanding

Record the user's request, requirements, context, constraints, assumptions, date/timezone, approved scope and observable acceptance criteria. Link the predecessor and actual dependencies. Distinguish assumptions from verified decisions.

### Implementation

Identify the repository/worktree, branch, base or tested revision, changed files, dependencies, design decisions and important technical reasoning. Record commits only when verified. Identify uncommitted overlays explicitly. Link evidence instead of copying long source blocks. Do not record credentials or private keys.

### Execution

Record commands actually executed, tests performed, observed results, failed gates, retries and errors. Distinguish planned work from execution. Do not claim a test passed without supporting evidence. Keep extensive transcripts, scanner outputs and stdout/stderr at their existing durable location or in an approved external evidence store when retention is required. Use a repository evidence area for necessary task-generated records only when its policy permits; do not automatically copy external attachments or large outputs there. Retain exact command, environment, time, revision, artifact identity, exit outcome and hashes where needed for provenance. Keep links portable where possible and record stable external references when evidence is outside the repository.

Distinguish Observed, Configured, Planned, User-provided evidence and Illustrative output. Preserve failed results. A report upload or successful build is not a passing security or release gate.

When reporting scans, label Local scan and GitHub Actions scan separately. Include image tag/digest, scan date, scanner/version, severity counts and gate outcome. Include tested commit and run URL/ID for Actions, and database provenance when relevant. A result for one image or profile does not approve another. Preserve the original evidence bytes; restrict access to sensitive evidence rather than copying secrets into the record.

Record an independent review only when it actually occurred. Follow the user and repository rules for agents. Do not add reviewers, tests or repeated execution solely to inflate evidence. Preserve all checks required by the affected engineering work.

### Results

State complete, partial, blocked or planned, with supporting evidence. Separate implementation, validation, publication and deployment outcomes. Include verified commits and run IDs when available, remaining risks and blockers, and:

- Starting point: branch, verified revision or overlay, current-state/index pointers and key evidence.
- Remaining work: concrete steps and blockers, with observed failures retained.
- Acceptance: checks already met and checks still required.
- Authorization/dependencies: permissions and external decisions still needed.
- Next Task: successor ID, objective and dependencies when assigned; otherwise end with `Next task: Not assigned.`

Update the existing index and concise state handoff after meaningful verified progress. Keep their facts consistent with evidence. The index owns the active-task pointer; the state file links to it. Keep current state short without imposing a limit that drops necessary facts.

For closed records, add predecessor/successor relationships through the index and the new task. Do not rewrite a closed predecessor for each new task. Distinguish an old planned successor from the actual successor. Make explicit historical corrections as dated notes that retain the original result.

## Compact and resume safely

At a meaningful milestone or before handover/compaction when possible, retain the objective, approved scope, decisions, acceptance criteria, exact revision/dirty state, evidence paths, failures, blockers and next action in the existing record and state file. Read-only tasks retain this handoff in the permitted response instead of writing files.

After compaction, re-read the applicable instructions, current state and active index entry. Recheck required live Git state and evidence. Mark missing information Unknown and retrieve only what resolves it. Do not invent past execution, silently drop a failed gate or infer an authorization from a summary.

## Measure without extra governance files

Use the current task's evidence and Results section for available model/effort, input/output/cached tokens, tool calls, returned content volume, historical reads, agents, retries, elapsed time, completion and validation quality. Mark unavailable counters as unavailable. File bytes are an inventory measure, not model tokens or proven savings. Account-level quota percentages do not establish per-task token usage.

Compare representative tasks at comparable scope and revisions before claiming benefits. Distinguish recorded measurements from estimates. Do not create a separate audit, agent or UIER record solely for model selection.
