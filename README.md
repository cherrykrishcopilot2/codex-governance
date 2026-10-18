# Codex Governance

This private repository stores the reusable Codex governance work developed in this project. It preserves global instruction copies, reusable skills, numbered UIER task records, and supporting execution evidence.

## Layout

- `global-codex/AGENTS.md`: repository copy of the global Codex instructions.
- `global-codex/skills/`: repository copies of the reusable skills changed by this project.
- `tracebility-doc/tasks.md`: task index and dependency links.
- `tracebility-doc/TASK-###-*.md`: one UIER record for each approved engineering task.
- `tracebility-doc/evidence/task-###/`: retained verification files, saved patches, and execution evidence.

The existing `TASK-###` naming is preserved. Each task record uses Understanding, Implementation, Execution, and Results sections.

## Use

Review the task index before you open older records. Read only the files needed for the current task. Preserve historical records and evidence.

The files under `global-codex/` are reference copies. Cloning this repository does not install them, change global Codex settings, select a model, or change the interface speed. Apply a global file only through a separately approved and verified update.

For the Windows bootstrap commands, see [BOOTSTRAP.md](BOOTSTRAP.md). The script starts in Plan mode. It accepts a target Git repository path when you want repository instructions.

User attachments, credentials, `config.toml`, application repositories, and unrelated files are excluded. Do not add large or confidential evidence without explicit approval.
