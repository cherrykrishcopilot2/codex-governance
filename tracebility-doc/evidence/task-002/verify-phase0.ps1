param([Parameter(Mandatory)][ValidateSet('Capture','Verify')][string]$Mode)

$ErrorActionPreference = 'Stop'
$globalPath = 'C:\Users\CharanSaiM\.codex\AGENTS.md'
$configPath = 'C:\Users\CharanSaiM\.codex\config.toml'
$snapshotPath = Join-Path $PSScriptRoot 'global-agents.before'
$baselinePath = Join-Path $PSScriptRoot 'baseline.json'

function Get-Sha([string]$Path) { (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant() }
function Split-Global([string]$Text) {
    $match = [regex]::Match($Text,'(?m)^## [^\r\n]*Phase 0[^\r\n]*\r?$')
    if (-not $match.Success) { throw 'Phase 0 heading is missing.' }
    [pscustomobject]@{prefix=$Text.Substring(0,$match.Index);phase0=$Text.Substring($match.Index)}
}

if ($Mode -eq 'Capture') {
    if ((Test-Path -LiteralPath $baselinePath) -or (Test-Path -LiteralPath $snapshotPath)) { throw 'Do not overwrite the baseline.' }
    Copy-Item -LiteralPath $globalPath -Destination $snapshotPath
    if ((Get-Sha $globalPath) -ne (Get-Sha $snapshotPath)) { throw 'Rollback bytes differ.' }
    $baseline=[ordered]@{recordedUtc=[DateTime]::UtcNow.ToString('o');globalPath=$globalPath;globalSha256=(Get-Sha $globalPath);configPath=$configPath;configSha256=(Get-Sha $configPath);snapshot='global-agents.before';scope='Only the global Phase 0 section; no project repository access'}
    $baseline | ConvertTo-Json | Set-Content -LiteralPath $baselinePath -Encoding utf8NoBOM
    [pscustomobject]@{status='CAPTURED';globalBytes=(Get-Item -LiteralPath $globalPath).Length;baseline=$baselinePath} | ConvertTo-Json
    exit 0
}

$baseline=Get-Content -LiteralPath $baselinePath -Raw | ConvertFrom-Json
$before=Split-Global ([IO.File]::ReadAllText($snapshotPath))
$after=Split-Global ([IO.File]::ReadAllText($globalPath))
$phase=$after.phase0
$checks=@(
    [ordered]@{name='All sections before Phase 0 unchanged';passed=($before.prefix -ceq $after.prefix)},
    [ordered]@{name='Current config.toml unchanged';passed=((Get-Sha $configPath) -eq $baseline.configSha256)},
    [ordered]@{name='Exact rollback copy preserved';passed=((Get-Sha $snapshotPath) -eq $baseline.globalSha256)},
    [ordered]@{name='One Phase 0 section';passed=([regex]::Matches([IO.File]::ReadAllText($globalPath),'(?m)^## [^\r\n]*Phase 0').Count -eq 1)},
    [ordered]@{name='Old conditional routing and model table removed';passed=($phase -notmatch 'MODEL ROUTING|SWITCH RECOMMENDED|GPT-6 Luna|GPT-6\.1 Sol|GPT-6 Astra|If it is suitable, continue')},
    [ordered]@{name='Mandatory prompt-only stop and tool ban present';passed=($phase.Contains('Do not invoke tools') -and $phase.Contains('STOP and wait') -and $phase.Contains('even when the current model appears suitable'))},
    [ordered]@{name='RUN_TASK gate and ordinary follow-up handling present';passed=($phase.Contains('beginning with `RUN_TASK:`') -and $phase.Contains('Do not ask for model selection again during ordinary follow-up messages for that same task'))},
    [ordered]@{name='Model choice is not changed automatically';passed=($phase.Contains('Do not select a model automatically') -and $phase.Contains('Do not claim the model changed unless it can be verified'))},
    [ordered]@{name='Availability guidance avoids a permanent selection table';passed=($phase.Contains('Do not hardcode a permanent model-selection table') -and $phase.Contains('Never assume that the newest model is the most efficient'))},
    [ordered]@{name='No global override replaces this file';passed=(-not (Test-Path -LiteralPath 'C:\Users\CharanSaiM\.codex\AGENTS.override.md'))}
)
$expected=@'
MODEL RECOMMENDATION

Task: [Short description]
Complexity: [Low / Medium / High / Critical]
Recommended model: [Model]
Reasoning effort: [Level]
Reason: [One short sentence]

ACTION REQUIRED:
Select the recommended model and reasoning effort. Then resubmit the task with "RUN_TASK:" at the beginning.
'@
$checks += [ordered]@{name='Required recommendation response template preserved';passed=$phase.Replace("`r`n","`n").Contains($expected.Replace("`r`n","`n"))}
$failures=@($checks | Where-Object { -not $_.passed })
$report=[ordered]@{recordedUtc=[DateTime]::UtcNow.ToString('o');status=$(if ($failures.Count) {'FAIL'} else {'PASS'});checks=$checks;globalSha256=(Get-Sha $globalPath);configSha256=(Get-Sha $configPath);limits=@('Static file verification only; no separate fresh session or model selection performed','The current configuration-update request is explicitly exempt from the new preflight')}
$reportPath=Join-Path $PSScriptRoot 'verification.json'
if (Test-Path -LiteralPath $reportPath) { throw 'Retain prior verification; do not overwrite evidence.' }
$report | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $reportPath -Encoding utf8NoBOM
[pscustomobject]@{status=$report.status;checks=$checks.Count;failures=$failures;report=$reportPath} | ConvertTo-Json -Depth 4
if ($failures.Count) { exit 1 }
