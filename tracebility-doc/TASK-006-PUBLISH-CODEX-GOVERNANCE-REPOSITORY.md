# TASK: 006 - Publish the Codex governance repository

## Understanding

The user authorized creation of a private GitHub repository named `codex-governance`. The repository must preserve the existing TASK-### naming and include a concise README, governance task records, relevant evidence, saved change bundles, and copies of the global instruction and skill files changed in this project.

Exclude user attachments, credentials, `config.toml`, application repositories, and unrelated files. Copy source files; do not move or delete originals. Review the file list before committing. Do not merge a pull request.

Predecessor: [Task005](TASK-005-ENFORCE-GLOBAL-NORMAL-SPEED-POLICY.md).

## Implementation

Status: Implemented.

Prepared `README.md` and `.gitignore`. Copied the current global `AGENTS.md`, traceability skill, communication skill, and its metadata into `global-codex/`. The source files remain in the Codex home. Existing task records and evidence remain under `tracebility-doc/`.

## Execution

Observed that the workspace was not a Git repository. `gh auth status` reported invalid tokens for the configured GitHub accounts. GitHub device authentication then completed for `cherrykrishcopilot2`. A credential-pattern scan found no matching GitHub tokens, AWS access keys, private-key headers, or common password/token/secret assignments in the proposed source set.

Reviewed 35 staged files and the staged diff before commit. The four copied global files matched their sources by SHA-256. The `.codex-remote-attachments/` directory contains one user attachment; `.gitignore` excludes it. Preserved one trailing-whitespace result inside the historical `pilot-changes.patch` evidence file instead of altering that evidence.

Created root commit `c1419b373f1d9cba787437c9a22c83bed4287baa` with subject `Initialize Codex governance repository`. Created private repository [cherrykrishcopilot2/codex-governance](https://github.com/cherrykrishcopilot2/codex-governance) and pushed `main`. The repository has no separate base branch, so no pull request was created.

## Results

Status: Complete. The private repository exists and the reviewed governance package is on `main`. The original local and global files remain in place. Exclusions: one user attachment, credentials, `config.toml`, application repositories and unrelated files. Repository copies under `global-codex/` do not install or change Codex settings.

Next task: Not assigned.
