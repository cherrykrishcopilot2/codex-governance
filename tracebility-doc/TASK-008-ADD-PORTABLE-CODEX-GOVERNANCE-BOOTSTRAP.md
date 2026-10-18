# TASK: 008 - Add portable Codex governance bootstrap

## Understanding

Date/timezone: 18 October 2026, Asia/Calcutta. Predecessor: [Task007](TASK-007-ADD-REUSABLE-PHASE0-EXECUTION-COMMAND.md).

The user approved change access only for `C:/Users/CharanSaiM/Documents/codex-governance`. The user clarified that `hands-on-learning` is out of scope. The tool must support any future repository path supplied on another Windows laptop. It must provide plan, apply, validation, backup and rollback behavior. No commit, push, deployment, cloud change or deletion is authorized.

## Implementation

Added `scripts/Install-CodexGovernance.ps1`, `BOOTSTRAP.md`, `repository-template/AGENTS.md`, and the repository root `AGENTS.md`. Updated `README.md`, `.gitignore`, and `global-codex/AGENTS.md`. The global source now uses skill names instead of a user-specific path. It also includes the approved Phase 0 quick command from Task007. The script finds its source from its own location. It selects `CODEX_HOME` or the current user profile for the global target. It accepts an explicit Git repository root for the repository target. It skips matching files, backs up changed files, writes a JSON manifest, compares SHA-256 hashes, and supports rollback.

## Execution

Observed at revision `e0c3d34` plus uncommitted changes on 18 October 2026:

- PowerShell parser validation passed. Global Plan listed one replacement and three matching skill files in the current Codex home. It changed no global files.
- The initial isolated test command included recursive cleanup and was rejected by the execution tool. It created no files. A later test used ignored fixture directories without recursive cleanup.
- Isolated Global Apply created four files in `.bootstrap-test/home`. Validate passed for four files. A second Apply reported all files matching. Rollback removed the four files created by that test.
- Isolated Repository Apply backed up an existing fixture `AGENTS.md`, installed the template, and passed Validate. Rollback restored the original SHA-256 hash. Validate then returned exit code 1, as expected for a target that differs from the template.
- Repository Plan for this governance repository reported one create. Apply created root `AGENTS.md`. Validate passed. A second Apply reported a match and made no change.
- `git diff --check` and PowerShell syntax checks passed. The Codex interface speed was not visible. No actual second PC was tested.
- Final repository Validate passed after CLI discovery and Git status reporting were added. The script detected the local `codex.exe` and reported ten changed or untracked paths before validation. A search of the deployable source, template, script, and guide found no user-specific Windows paths.

The fixture directories remain ignored under `.bootstrap-test/` and `.bootstrap-backup-test/`. Existing uncommitted Task007 files were not overwritten. No global Codex file or application repository was changed.

## Results

Status: Complete for the approved repository scope. The bootstrap tool and usage guide are present. Global and repository behavior passed isolated tests. The current governance repository passed its repository installation check. Global installation on another laptop remains a user action.

Starting point: `main`, revision `e0c3d34`, with modified `tracebility-doc/tasks.md` and untracked Task007 record. No commit or push is authorized.

Acceptance: syntax, Plan, isolated Apply/Validate/Rollback, negative validation, and repeated Apply checks PASS. An actual second laptop run remains unverified. No commit or push occurred. Backup manifests are in the ignored fixture area for tests and the temporary system directory for the current repository Apply.

Next task: Not assigned.
