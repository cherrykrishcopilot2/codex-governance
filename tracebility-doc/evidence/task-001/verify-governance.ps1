param(
    [Parameter(Mandatory)][ValidateSet('Capture','Verify')][string]$Mode
)

$ErrorActionPreference = 'Stop'
$evidenceRoot = $PSScriptRoot
$pilotRoot = 'C:\Users\CharanSaiM\OneDrive - KnackForge Soft Solutions Pvt Ltd\Documents\KnackForge Docs\SOW2\Project-3- Elastic Runner\arc-runner-workspace\arc-honeywell-factory'
$codexRoot = 'C:\Users\CharanSaiM\.codex'
$managed = @(
    (Join-Path $codexRoot 'AGENTS.md'),
    (Join-Path $codexRoot 'skills\task-tracebility-doc\SKILL.md'),
    (Join-Path $codexRoot 'skills\asd-ste100-numbered-mermaid\SKILL.md'),
    (Join-Path $codexRoot 'skills\asd-ste100-numbered-mermaid\agents\openai.yaml'),
    (Join-Path $pilotRoot 'AGENTS.md'),
    (Join-Path $pilotRoot 'docs\charan-doc\tasks\tasks.md'),
    (Join-Path $pilotRoot 'docs\charan-doc\README.md'),
    (Join-Path $pilotRoot 'docs\charan-doc\implementation-plan.md')
)
$newState = Join-Path $pilotRoot 'docs\charan-doc\CURRENT-STATE.md'
$baselinePath = Join-Path $evidenceRoot 'baseline.json'

function Get-Sha([string]$Path) {
    (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant()
}

function Get-TextSha([string]$Text) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { [Convert]::ToHexString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($Text))).ToLowerInvariant() }
    finally { $sha.Dispose() }
}

function Get-Phase0([string]$Text) {
    $marker = '## Permanent model routing'
    $start = $Text.IndexOf($marker, [StringComparison]::Ordinal)
    if ($start -lt 0) { throw 'Phase 0 section is missing.' }
    $Text.Substring($start)
}

function Get-PilotFiles {
    # Hash files locally; do not load historical document bodies into the chat.
    # Ignore Git internals and the existing large temporary build tree.
    foreach ($entry in Get-ChildItem -LiteralPath $pilotRoot -Force) {
        if ($entry.Name -in @('.git','.out')) { continue }
        if ($entry.PSIsContainer) { Get-ChildItem -LiteralPath $entry.FullName -File -Recurse -Force }
        else { $entry }
    }
}

function Invoke-ReadOnlyGit([string[]]$GitArguments) {
    $result = @(git --no-optional-locks -c core.longpaths=true -C $pilotRoot @GitArguments)
    if ($LASTEXITCODE -ne 0) { throw ('Read-only Git check failed: ' + ($GitArguments -join ' ')) }
    $result
}

if ($Mode -eq 'Capture') {
    if (Test-Path -LiteralPath $baselinePath) { throw 'Baseline already exists; do not overwrite rollout evidence.' }
    if (Test-Path -LiteralPath $newState) { throw 'New state path is already occupied; reconcile before editing.' }
    $origin = @(Invoke-ReadOnlyGit -GitArguments @('config','--get','remote.origin.url'))
    $branch = @(Invoke-ReadOnlyGit -GitArguments @('branch','--show-current'))
    $head = @(Invoke-ReadOnlyGit -GitArguments @('rev-parse','HEAD'))
    if ($origin[0] -ne 'https://github.com/cherrykrishcopilot2/arc-runner-image-poc.git' -or $branch[0] -ne 'release/honeywell-factory') {
        throw 'Unexpected repository identity or branch.'
    }
    $beforeRoot = Join-Path $evidenceRoot 'before'
    [void](New-Item -Path $beforeRoot -ItemType Directory -ErrorAction Stop)
    $ordinal = 0
    $managedBefore = @(foreach ($path in $managed) {
        $ordinal++
        $backupName = '{0:D2}-{1}.before' -f $ordinal,[IO.Path]::GetFileName($path)
        $backup = Join-Path $beforeRoot $backupName
        Copy-Item -LiteralPath $path -Destination $backup -ErrorAction Stop
        $hash = Get-Sha $path
        if ((Get-Sha $backup) -ne $hash) { throw 'Rollback-copy verification failed.' }
        [ordered]@{path=$path;bytes=(Get-Item -LiteralPath $path).Length;sha256=$hash;backup=('before/'+$backupName)}
    })
    $protected = @(foreach ($file in Get-PilotFiles) {
        if ($file.FullName -in $managed) { continue }
        [ordered]@{path=$file.FullName;bytes=$file.Length;sha256=(Get-Sha $file.FullName)}
    })
    foreach ($path in @((Join-Path $codexRoot 'config.toml'),(Join-Path (Split-Path -Parent $pilotRoot) 'AGENTS.md'))) {
        $protected += [ordered]@{path=$path;bytes=(Get-Item -LiteralPath $path).Length;sha256=(Get-Sha $path)}
    }
    $baseline = [ordered]@{
        recordedUtc=[DateTime]::UtcNow.ToString('o');timezone='Asia/Calcutta';pilotRoot=$pilotRoot
        origin=$origin[0];branch=$branch[0];head=$head[0]
        workingTree=@(Invoke-ReadOnlyGit -GitArguments @('status','--porcelain=v1','--untracked-files=all'))
        staged=@(Invoke-ReadOnlyGit -GitArguments @('diff','--cached','--name-only'))
        managed=$managedBefore;newFiles=@($newState);protected=$protected
        phase0Sha256=(Get-TextSha (Get-Phase0 ([IO.File]::ReadAllText((Join-Path $codexRoot 'AGENTS.md')))))
        excludes=@('pilot .git internals','pilot .out temporary build tree; no operations target it')
    }
    $baseline | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $baselinePath -Encoding utf8NoBOM
    [pscustomobject]@{mode=$Mode;managedFiles=$managedBefore.Count;protectedFiles=$protected.Count;head=$head[0];baseline=$baselinePath} | ConvertTo-Json
    exit 0
}

$baseline = Get-Content -LiteralPath $baselinePath -Raw | ConvertFrom-Json
$failures = [Collections.Generic.List[string]]::new()
$checks = [Collections.Generic.List[object]]::new()
function Add-Check([string]$Name,[bool]$Passed,[string]$Detail) {
    $checks.Add([ordered]@{name=$Name;passed=$Passed;detail=$Detail})
    if (-not $Passed) { $failures.Add($Name + ': ' + $Detail) }
}

$protectedChanged = @(foreach ($file in $baseline.protected) {
    if (-not (Test-Path -LiteralPath $file.path -PathType Leaf)) { $file.path }
    elseif ((Get-Sha $file.path) -ne $file.sha256) { $file.path }
})
Add-Check 'Pre-existing protected files unchanged' ($protectedChanged.Count -eq 0) ($protectedChanged -join '; ')
$rollbackInvalid = @(foreach ($file in $baseline.managed) {
    if ((Get-Sha (Join-Path $evidenceRoot $file.backup)) -ne $file.sha256) { $file.path }
})
Add-Check 'Rollback copies retain exact pre-change bytes' ($rollbackInvalid.Count -eq 0) ($rollbackInvalid -join '; ')
$phase0Hash = Get-TextSha (Get-Phase0 ([IO.File]::ReadAllText((Join-Path $codexRoot 'AGENTS.md'))))
Add-Check 'Phase 0 bytes unchanged' ($phase0Hash -eq $baseline.phase0Sha256) $phase0Hash
$actualHead = @(Invoke-ReadOnlyGit -GitArguments @('rev-parse','HEAD'))
Add-Check 'Pilot HEAD unchanged' ($actualHead[0] -eq $baseline.head) $actualHead[0]
$stagedNow = @(Invoke-ReadOnlyGit -GitArguments @('diff','--cached','--name-only'))
Add-Check 'No staging changes' (($stagedNow -join "`n") -ceq ($baseline.staged -join "`n")) ($stagedNow -join '; ')
$sourceChanges = @(Invoke-ReadOnlyGit -GitArguments @('diff','--name-only','HEAD','--','.github','scripts','tests','docker','catalog','config'))
Add-Check 'No runtime source changes' ($sourceChanges.Count -eq 0) ($sourceChanges -join '; ')
$allowedPilot = @($managed | Where-Object { $_.StartsWith($pilotRoot+'\',[StringComparison]::OrdinalIgnoreCase) }) + @($newState)
$oldPilot = @($baseline.protected.path | Where-Object { $_.StartsWith($pilotRoot+'\',[StringComparison]::OrdinalIgnoreCase) }) + @($allowedPilot)
$unexpectedNew = @(Get-PilotFiles | Where-Object { $_.FullName -notin $oldPilot } | Select-Object -ExpandProperty FullName)
Add-Check 'No unexpected new pilot files' ($unexpectedNew.Count -eq 0) ($unexpectedNew -join '; ')

$pilotIndexPath = Join-Path $pilotRoot 'docs\charan-doc\tasks\tasks.md'
$baselineIndex = [IO.File]::ReadAllText((Join-Path $evidenceRoot $baseline.managed[5].backup))
$currentIndex = [IO.File]::ReadAllText($pilotIndexPath)
$beforeRows = @($baselineIndex -split '\r?\n' | Where-Object { $_ -match '^\| \d{3} \|' })
$afterRows = @($currentIndex -split '\r?\n' | Where-Object { $_ -match '^\| \d{3} \|' })
$rowMismatch = @()
for ($index=0; $index -lt $beforeRows.Count; $index++) {
    if ($index -ge $afterRows.Count) { $rowMismatch += 'Missing task row'; continue }
    $beforeCells = @($beforeRows[$index].Split('|') | Select-Object -Skip 1 -First 5 | ForEach-Object { $_.Trim() })
    $afterCells = @($afterRows[$index].Split('|') | Select-Object -Skip 1 -First 7 | ForEach-Object { $_.Trim() })
    if (($beforeCells[0..3] -join '|') -cne ($afterCells[0..3] -join '|') -or $beforeCells[4] -cne $afterCells[6]) { $rowMismatch += $beforeCells[0] }
}
Add-Check 'Existing index metadata and record links preserved' ($beforeRows.Count -eq $afterRows.Count -and $rowMismatch.Count -eq 0) ('Rows: '+$afterRows.Count+'; mismatches: '+($rowMismatch -join ', '))

$linkFailures = [Collections.Generic.List[string]]::new()
$outsideLinks = [Collections.Generic.List[string]]::new()
$linkCount = 0
foreach ($path in @($pilotIndexPath,(Join-Path $pilotRoot 'docs\charan-doc\README.md'),$newState)) {
    $text = [IO.File]::ReadAllText($path)
    foreach ($match in [regex]::Matches($text,'\]\(([^)]+)\)')) {
        $target = $match.Groups[1].Value.Trim('<','>').Split('#')[0]
        if (-not $target -or $target -match '^[a-zA-Z]+:') { continue }
        $resolved = [IO.Path]::GetFullPath((Join-Path (Split-Path -Parent $path) $target))
        if (-not $resolved.StartsWith($pilotRoot+'\',[StringComparison]::OrdinalIgnoreCase)) { $outsideLinks.Add($resolved); continue }
        $linkCount++
        if (-not (Test-Path -LiteralPath $resolved)) { $linkFailures.Add($resolved) }
    }
}
Add-Check 'Current entry-point links resolve inside approved repository' ($linkFailures.Count -eq 0 -and $outsideLinks.Count -eq 0) ('Checked '+$linkCount+'; missing: '+($linkFailures -join '; ')+'; outside: '+($outsideLinks -join '; '))
$beforePlan = [IO.File]::ReadAllText((Join-Path $evidenceRoot $baseline.managed[7].backup))
$afterPlan = [IO.File]::ReadAllText((Join-Path $pilotRoot 'docs\charan-doc\implementation-plan.md'))
# Only a notice after the title is permitted; the historical body must remain exact.
$beforePlanBody = $beforePlan.Substring($beforePlan.IndexOf("`n")+1)
$afterPlanBody = $afterPlan.Substring($afterPlan.IndexOf('Updated: 2026-10-12', [StringComparison]::Ordinal))
Add-Check 'Historical plan body preserved' ($beforePlanBody.TrimStart("`r","`n") -ceq $afterPlanBody) 'Compared original body after the title with the retained dated body.'

$managedAfter = @(foreach ($path in $managed + @($newState)) {
    [ordered]@{path=$path;bytes=(Get-Item -LiteralPath $path).Length;sha256=(Get-Sha $path)}
})
$report = [ordered]@{
    recordedUtc=[DateTime]::UtcNow.ToString('o');status=$(if ($failures.Count) {'FAIL'} else {'PASS'})
    checks=$checks;failures=$failures;protectedFiles=$baseline.protected.Count;managedAfter=$managedAfter
    workingTree=@(Invoke-ReadOnlyGit -GitArguments @('status','--porcelain=v1','--untracked-files=all'))
    limits=@('Static/local checks only; fresh-session behavior not independently exercised','No build, vulnerability scan, cloud operation, commit or push','No token savings measurement','Pilot .git and .out are outside byte-fingerprint coverage; no mutation targets them')
}
$runNumber = 1
do {
    $reportPath = Join-Path $evidenceRoot ('verification-{0:D3}.json' -f $runNumber)
    $runNumber++
} while (Test-Path -LiteralPath $reportPath)
$report | ConvertTo-Json -Depth 9 | Set-Content -LiteralPath $reportPath -Encoding utf8NoBOM
[pscustomobject]@{status=$report.status;checks=$checks.Count;protectedFiles=$baseline.protected.Count;failures=$failures;report=$reportPath} | ConvertTo-Json -Depth 4
if ($failures.Count) { exit 1 }
