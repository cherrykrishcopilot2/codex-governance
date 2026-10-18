# Codex governance bootstrap

Use `scripts\Install-CodexGovernance.ps1` from this repository.

The script has two targets:

- `Global`: installs `global-codex\AGENTS.md` and its skills under the current user profile at `%USERPROFILE%\.codex`.
- `Repository`: installs the repository template at a supplied Git repository root.

The default mode is `Plan`. It does not change files.

## First setup on a laptop

Clone this repository. Open PowerShell in its root. Review the plan:

```powershell
.\scripts\Install-CodexGovernance.ps1 -Target Global -Mode Plan
```

Apply the plan after review:

```powershell
.\scripts\Install-CodexGovernance.ps1 -Target Global -Mode Apply
```

The script uses `CODEX_HOME` when it is set. Otherwise, it uses `%USERPROFILE%\.codex`. Use `-CodexHome` to select another location. It does not use a fixed user name. It stores backups and a manifest under `%LOCALAPPDATA%\CodexGovernance\backups` by default.

The script reports whether it finds a `codex` command on `PATH`. The desktop app can still use the global files when that command is absent.

## Apply governance to any repository

Pass the Git repository root. The repository must already exist. The script writes its `AGENTS.md` template at that root. It backs up an existing `AGENTS.md` first.

```powershell
.\scripts\Install-CodexGovernance.ps1 -Target Repository -RepositoryPath 'D:\src\example' -Mode Plan
.\scripts\Install-CodexGovernance.ps1 -Target Repository -RepositoryPath 'D:\src\example' -Mode Apply
```

Use `-Target Both` to apply both global and repository files in one run.

## Validate and roll back

Validate the installed files against the cloned source:

```powershell
.\scripts\Install-CodexGovernance.ps1 -Target Global -Mode Validate
```

Use the backup directory shown by Apply to restore files:

```powershell
.\scripts\Install-CodexGovernance.ps1 -Mode Rollback -BackupRoot 'C:\path\to\backup-run'
```

Rollback restores files that existed before Apply. It removes only files created by that Apply run. It stops if an installed file or backup changed after Apply. Review `manifest.json` before rollback. If Apply stops partway, use the backup directory shown in the error to inspect and restore completed changes.

## Safety and limits

The script is repeatable. Matching files stay unchanged. Changed files receive a backup before replacement. Apply refuses an existing backup directory. Its console output reports each action. Validate compares SHA-256 hashes and returns a nonzero exit code when a file differs or is missing.

The script changes only the selected governance files. It does not change `config.toml` or the Codex interface setting. Review `git status` in a target repository after a Repository run. The repository template assumes that a global Codex installation supplies the Phase 0 rules and the two named skills.
