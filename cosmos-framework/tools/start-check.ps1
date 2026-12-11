# start-check.ps1 -- the start check (INIT step 10), for machines without bash. Reports; decides nothing.
# The same report as start-check.sh: the time now; the last cleanup (the newest commit whose subject
# starts "CLEANUP:"); each start file's lines and rough tokens now and at that cleanup; and framework
# files that differ from cosmos-framework/FINGERPRINTS.
#
# Usage:   powershell -ExecutionPolicy Bypass -File cosmos-framework\tools\start-check.ps1 [-Root <project root>]
# Tokens are estimated as characters / 4: a guide, not a measurement.

param([string]$Root)

if (-not $Root) { $Root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path }
$fw = Join-Path $Root 'cosmos-framework'

function Invoke-Git([string[]]$GitArgs) {
    # Windows PowerShell can turn a native command's error output into an error; read the exit code.
    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try { $out = & git --no-optional-locks -C $Root @GitArgs 2>$null } catch { $out = $null }
    finally { $ErrorActionPreference = $previous }
    if ($LASTEXITCODE -ne 0) { return $null }
    return $out
}

function Get-Sha256NoCr([string]$File) {
    $bytes = [IO.File]::ReadAllBytes($File)
    $kept = New-Object System.Collections.Generic.List[byte]
    foreach ($b in $bytes) { if ($b -ne 13) { $kept.Add($b) } }
    $sha = [Security.Cryptography.SHA256]::Create()
    $hash = $sha.ComputeHash($kept.ToArray())
    return (($hash | ForEach-Object { $_.ToString('x2') }) -join '')
}

$now = Get-Date
Write-Output ('Start check, ' + $now.ToString('yyyy-MM-dd HH:mm zzz') + ' (clock read by this script)')

$startFiles = @(
    'AGENTS.md', 'CLAUDE.md', 'GEMINI.md',
    'cosmos-framework/INIT.md', 'cosmos-framework/WORKING-RULES.md', 'cosmos-framework/COMMANDS.md',
    'cosmos-framework/COORDINATION.md',
    'docs/project/settings/PROJECT.md', 'docs/project/settings/PREFERENCES.md',
    'docs/project/work/CURRENT_CONTEXT.md', 'docs/project/work/THOUGHT_TREE.md',
    'docs/project/work/OPEN_POINTS.md', 'docs/project/work/ACTIVE_WORK.md'
)
foreach ($folder in @('docs/project/framework-patches', 'docs/project/work/briefs')) {
    $full = Join-Path $Root $folder
    if (Test-Path $full) {
        Get-ChildItem -Path $full -Filter '*.md' | ForEach-Object { $startFiles += ($folder + '/' + $_.Name) }
    }
}

# The last cleanup, by its commit.
$cleanup = $null
$log = Invoke-Git @('log', '--format=%h|%cI|%s')
if ($null -eq (Invoke-Git @('rev-parse', '--git-dir'))) {
    Write-Output 'Last cleanup: unknown -- this project is not a git repository.'
} else {
    foreach ($line in @($log)) {
        $parts = $line -split '\|', 3
        if ($parts.Count -eq 3 -and $parts[2].StartsWith('CLEANUP:')) {
            $cleanup = [pscustomobject]@{ Sha = $parts[0]; When = [datetimeoffset]::Parse($parts[1]) }
            break
        }
    }
    if ($cleanup) {
        $days = [math]::Floor(($now - $cleanup.When.LocalDateTime).TotalDays)
        Write-Output ('Last cleanup: ' + $cleanup.When.ToString('yyyy-MM-dd HH:mm zzz') + ' (' + $cleanup.Sha + '), ' + $days + ' days ago')
        if ($days -ge 3) {
            Write-Output '  3 days or more: say in your first reply whether a cleanup would help. Only CLEANUP runs one.'
        }
    } else {
        Write-Output 'Last cleanup: none found (no commit subject starts "CLEANUP:").'
    }
}

# Sizes now, and at the last cleanup.
Write-Output ''
Write-Output ('{0,-45} {1,10} {2,14} {3,16}' -f 'File', 'Lines now', 'Tokens now (~)', 'At cleanup (~)')
$totalNow = 0
$totalThen = 0
foreach ($path in $startFiles) {
    $full = Join-Path $Root $path
    if (-not (Test-Path $full)) { Write-Output ('{0,-45} {1,10}' -f $path, 'missing'); continue }
    $text = [IO.File]::ReadAllText($full)
    $lines = ([regex]::Matches($text, "`n")).Count
    $tokens = [int][math]::Floor($text.Length / 4)
    $totalNow += $tokens
    $was = '-'
    if ($cleanup) {
        $old = Invoke-Git @('show', ($cleanup.Sha + ':' + $path))
        if ($null -ne $old) {
            $oldTokens = [int][math]::Floor(((@($old) -join "`n").Length + 1) / 4)
            $totalThen += $oldTokens
            $was = [string]$oldTokens
        } else {
            $was = 'new since'
        }
    }
    Write-Output ('{0,-45} {1,10} {2,14} {3,16}' -f $path, $lines, $tokens, $was)
}
$thenTotal = '-'
if ($cleanup) { $thenTotal = [string]$totalThen }
Write-Output ('{0,-45} {1,10} {2,14} {3,16}' -f 'Total', '', $totalNow, $thenTotal)

# Framework files against the release's fingerprints.
Write-Output ''
$list = Join-Path $fw 'FINGERPRINTS'
if (-not (Test-Path $list)) {
    Write-Output 'Fingerprints: no FINGERPRINTS file in cosmos-framework/, so edits to the framework cannot be detected.'
} else {
    $changed = 0
    foreach ($entry in (Get-Content -LiteralPath $list)) {
        if ($entry -eq '' -or $entry.StartsWith('#')) { continue }
        $split = $entry.IndexOf('  ')
        if ($split -lt 0) { continue }
        $want = $entry.Substring(0, $split)
        $rel = $entry.Substring($split + 2)
        $file = Join-Path $fw $rel
        if (-not (Test-Path -LiteralPath $file)) {
            Write-Output ('  missing from the framework: ' + $rel); $changed++; continue
        }
        if ((Get-Sha256NoCr $file) -ne $want) {
            Write-Output ('  changed since the release: ' + $rel); $changed++
        }
    }
    if ($changed -eq 0) {
        Write-Output 'Fingerprints: every framework file matches the release.'
    } else {
        Write-Output ('Fingerprints: ' + $changed + ' framework file(s) differ. Say so in your first reply, and offer to turn')
        Write-Output '  each edit into a patch (guides/PATCHES.md) and restore the original.'
    }
}

Write-Output ''
Write-Output 'This check decides nothing. Mention anything it flags in your first reply.'
