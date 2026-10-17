# TASK: 006 - Publish the Codex governance repository

## Understanding

The user authorized creation of a private GitHub repository named `codex-governance`. The repository must preserve the existing TASK-### naming and include a concise README, governance task records, relevant evidence, saved change bundles, and copies of the global instruction and skill files changed in this project.

Exclude user attachments, credentials, `config.toml`, application repositories, and unrelated files. Copy source files; do not move or delete originals. Review the file list before committing. Do not merge a pull request.

Predecessor: [Task005](TASK-005-ENFORCE-GLOBAL-NORMAL-SPEED-POLICY.md).

## Implementation

Status: In progress.

Prepared `README.md` and `.gitignore`. Copied the current global `AGENTS.md`, traceability skill, communication skill, and its metadata into `global-codex/`. The source files remain in the Codex home. Existing task records and evidence remain under `tracebility-doc/`.

## Execution

Observed that the workspace was not a Git repository. `gh auth status` reported invalid tokens for the configured GitHub accounts. A credential-pattern scan found no matching GitHub tokens, AWS access keys, private-key headers, or common password/token/secret assignments in the proposed source set.

The `.codex-remote-attachments/` directory contains one user attachment and is excluded. The repository file list and staged diff must be reviewed before the first commit. GitHub authentication, remote creation, push, and final remote verification remain pending.

## Results

Status: In progress. No repository URL, commit, push, or pull request exists yet.

Next task: Not assigned.
