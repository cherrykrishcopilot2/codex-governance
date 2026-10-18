[CmdletBinding()]
param(
    [ValidateSet('Plan', 'Apply', 'Validate', 'Rollback')][string]$Mode = 'Plan',
    [ValidateSet('Global', 'Repository', 'Both')][string]$Target = 'Global',
    [string]$RepositoryPath,
    [string]$CodexHome,
    [string]$BackupRoot
)

$ErrorActionPreference = 'Stop'
$sourceRoot = Split-Path -Parent $PSScriptRoot
$sourceGlobal = Join-Path $sourceRoot 'global-codex'
$sourceRepository = Join-Path $sourceRoot 'repository-template'
$targetHome = if ($CodexHome) { [IO.Path]::GetFullPath($CodexHome) } elseif ($env:CODEX_HOME) { [IO.Path]::GetFullPath($env:CODEX_HOME) } else { Join-Path ([Environment]::GetFolderPath('UserProfile')) '.codex' }
$targetRepo = if ($RepositoryPath) { [IO.Path]::GetFullPath($RepositoryPath) } else { $null }
$codexCommand = Get-Command codex -ErrorAction SilentlyContinue

function Assert-File([string]$Path) { if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) { throw "File is missing: $Path" } }
function Get-Hash([string]$Path) { (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash }
function Report([string]$Action, [string]$Path, [string]$Detail) { Write-Host ("{0}: {1} ({2})" -f $Action, $Path, $Detail) }
function Assert-Within([string]$Parent, [string]$Child) {
    $base = [IO.Path]::GetFullPath($Parent).TrimEnd('\') + '\'
    $path = [IO.Path]::GetFullPath($Child)
    if (-not $path.StartsWith($base, [StringComparison]::OrdinalIgnoreCase)) { throw "Path is outside selected destination: $path" }
}

$plans = [Collections.Generic.List[object]]::new()
function Add-Plan([string]$Source, [string]$Destination, [string]$Root) {
    Assert-File $Source
    if ((Test-Path -LiteralPath $Destination) -and -not (Test-Path -LiteralPath $Destination -PathType Leaf)) { throw "Target is not a file: $Destination" }
    $status = if (-not (Test-Path -LiteralPath $Destination)) { 'CREATE' } elseif ((Get-Hash $Source) -eq (Get-Hash $Destination)) { 'MATCH' } else { 'REPLACE' }
    $plans.Add([pscustomobject]@{ source = $Source; destination = $Destination; targetRoot = $Root; status = $status })
}

if ($Mode -ne 'Rollback') {
    if ($codexCommand) { Report 'CODEX CLI' $codexCommand.Source 'detected' }
    else { Report 'CODEX CLI' 'not found on PATH' 'file installation can continue' }
    Assert-File (Join-Path $sourceGlobal 'AGENTS.md')
    Assert-File (Join-Path $sourceRepository 'AGENTS.md')
    if ($Target -in @('Repository', 'Both')) {
        if (-not $targetRepo) { throw '-RepositoryPath is required for Repository or Both.' }
        if (-not (Test-Path -LiteralPath $targetRepo -PathType Container)) { throw "Repository directory is missing: $targetRepo" }
        $gitRoot = & git -C $targetRepo rev-parse --show-toplevel 2>$null
        if ($LASTEXITCODE -ne 0 -or -not $gitRoot) { throw "Target is not a Git repository: $targetRepo" }
        if ([IO.Path]::GetFullPath($gitRoot) -ne $targetRepo) { throw "Supply Git repository root: $gitRoot" }
        Report 'GIT' $targetRepo 'repository root confirmed'
        $gitChanges = @(& git -C $targetRepo status --porcelain)
        if ($LASTEXITCODE -ne 0) { throw "Could not read Git status: $targetRepo" }
        Report 'GIT STATUS' $targetRepo ("{0} changed or untracked path(s) before operation" -f $gitChanges.Count)
    }
    if ($Target -in @('Global', 'Both')) {
        if (-not (Test-Path -LiteralPath $targetHome -PathType Container) -and $Mode -ne 'Apply') { throw "Codex home is missing: $targetHome" }
        Add-Plan (Join-Path $sourceGlobal 'AGENTS.md') (Join-Path $targetHome 'AGENTS.md') $targetHome
        Get-ChildItem -LiteralPath (Join-Path $sourceGlobal 'skills') -File -Recurse | ForEach-Object {
            $relative = $_.FullName.Substring($sourceGlobal.Length).TrimStart('\')
            Add-Plan $_.FullName (Join-Path $targetHome $relative) $targetHome
        }
    }
    if ($Target -in @('Repository', 'Both')) { Add-Plan (Join-Path $sourceRepository 'AGENTS.md') (Join-Path $targetRepo 'AGENTS.md') $targetRepo }
}

if ($Mode -eq 'Plan') {
    foreach ($item in $plans) { Report $item.status $item.destination $item.source }
    Write-Host 'PLAN complete. No files changed.'
    return
}
if ($Mode -eq 'Validate') {
    foreach ($item in $plans) { Report $item.status $item.destination 'SHA-256 comparison' }
    $errors = @($plans | Where-Object { $_.status -ne 'MATCH' })
    if ($errors.Count) { throw "VALIDATE failed: $($errors.Count) file(s) differ or are missing." }
    Write-Host "VALIDATE passed: $($plans.Count) file(s) match."
    return
}
if ($Mode -eq 'Rollback') {
    if (-not $BackupRoot) { throw '-BackupRoot is required for Rollback.' }
    $runRoot = [IO.Path]::GetFullPath($BackupRoot)
    $manifestPath = Join-Path $runRoot 'manifest.json'
    Assert-File $manifestPath
    $manifest = Get-Content -Raw -LiteralPath $manifestPath | ConvertFrom-Json
    foreach ($item in $manifest.files) {
        Assert-Within $item.targetRoot $item.destination
        Assert-File $item.destination
        if ((Get-Hash $item.destination) -ne $item.installedHash) { throw "Target changed after installation: $($item.destination)" }
        if ($item.backup) {
            $backup = Join-Path $runRoot $item.backup
            Assert-Within $runRoot $backup
            Assert-File $backup
            if ((Get-Hash $backup) -ne $item.previousHash) { throw "Backup changed: $backup" }
        }
    }
    foreach ($item in $manifest.files) {
        if ($item.backup) {
            Copy-Item -LiteralPath (Join-Path $runRoot $item.backup) -Destination $item.destination -Force
            Report 'RESTORE' $item.destination $item.backup
        } else {
            Remove-Item -LiteralPath $item.destination
            Report 'REMOVE' $item.destination 'created by this run'
        }
    }
    Write-Host 'ROLLBACK complete.'
    return
}

$changes = @($plans | Where-Object { $_.status -ne 'MATCH' })
foreach ($item in $plans) { Report $item.status $item.destination $item.source }
if ($changes.Count -eq 0) { Write-Host 'APPLY complete. All files already match.'; return }
foreach ($item in $changes) {
    if ($item.status -eq 'REPLACE' -and (Get-Item -LiteralPath $item.destination).IsReadOnly) { throw "Target is read-only: $($item.destination)" }
}
$runRoot = if ($BackupRoot) { [IO.Path]::GetFullPath($BackupRoot) } else { Join-Path (Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'CodexGovernance\backups') ([guid]::NewGuid().ToString('N')) }
if (Test-Path -LiteralPath $runRoot) { throw "Backup directory already exists: $runRoot" }
foreach ($root in @($targetHome, $targetRepo)) {
    if ($root -and $runRoot.StartsWith(($root.TrimEnd('\') + '\'), [StringComparison]::OrdinalIgnoreCase)) { throw "Backup directory is inside a target: $runRoot" }
}
New-Item -ItemType Directory -Path $runRoot -Force | Out-Null
$recorded = [Collections.Generic.List[object]]::new()
$index = 0
try {
    foreach ($item in $changes) {
        Assert-Within $item.targetRoot $item.destination
        $backupName = $null
        $oldHash = $null
        if ($item.status -eq 'REPLACE') {
            $backupName = ('file-{0:D4}.bak' -f $index)
            $backupPath = Join-Path $runRoot $backupName
            Copy-Item -LiteralPath $item.destination -Destination $backupPath
            $oldHash = Get-Hash $backupPath
            Report 'BACKUP' $item.destination $backupPath
        }
        $recorded.Add([pscustomobject]@{ destination = $item.destination; targetRoot = $item.targetRoot; backup = $backupName; previousHash = $oldHash; installedHash = (Get-Hash $item.source) })
        $parent = Split-Path -Parent $item.destination
        if (-not (Test-Path -LiteralPath $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
        Copy-Item -LiteralPath $item.source -Destination $item.destination -Force
        Report 'INSTALLED' $item.destination $item.status
        [pscustomobject]@{ version = 1; sourceRoot = $sourceRoot; files = @($recorded) } | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $runRoot 'manifest.json') -Encoding UTF8
        $index++
    }
    foreach ($item in $plans) { if ((Get-Hash $item.source) -ne (Get-Hash $item.destination)) { throw "Installed file differs from source: $($item.destination)" } }
} catch {
    Write-Warning "Apply stopped. Inspect the backup directory: $runRoot"
    throw
}
Write-Host "APPLY complete. Backup directory: $runRoot"
Write-Host "Rollback: .\scripts\Install-CodexGovernance.ps1 -Mode Rollback -BackupRoot '$runRoot'"
