# check-lock.ps1 -- reads ACTIVE_WORK.md and says whether someone else holds the lock (COORDINATION.md).
# The PowerShell twin of check-lock.sh, for machines without bash. Both must pass tests/check-lock/cases.txt.
#
# Usage:   powershell -ExecutionPolicy Bypass -File cosmos-framework\tools\check-lock.ps1 [-Me "<your identity>"] [-Path <ACTIVE_WORK.md>]
# Exit 0:  nobody holds the lock, or (with -Me) the only holder is you: safe to write.
# Exit 1:  someone else holds it, or the file cannot be read: do not change locked files or commit.
#
# Only the "## Primary writer" block decides.
# -Me is compared with the Agent: line character for character. Without it, your own lock reads as held.
# Writers on separate files declare themselves under "Notes for other agents"; this script does not read them.

param(
    [string]$Me = '',
    [string]$Path = (Join-Path $PSScriptRoot '..\..\docs\project\work\ACTIVE_WORK.md')
)

# The lines under the first "## <heading>", up to the next "# " or "## " heading; $null if none.
function Get-Block([string[]]$Lines, [string]$Heading) {
    $start = -1
    for ($i = 0; $i -lt $Lines.Count; $i++) {
        if ($Lines[$i].Trim() -ceq "## $Heading") { $start = $i + 1; break }
    }
    if ($start -lt 0) { return $null }
    $block = @()
    for ($i = $start; $i -lt $Lines.Count; $i++) {
        if ($Lines[$i] -match '^#{1,2} ') { break }
        $block += $Lines[$i]
    }
    return ,$block
}

# The value of the first "Name: value" line in a block, trimmed; '' if none.
function Get-Field([string[]]$Block, [string]$Name) {
    foreach ($line in $Block) {
        if ($line -cmatch ('^\s*' + [regex]::Escape($Name) + '\s*:\s*(.*?)\s*$')) { return $Matches[1] }
    }
    return ''
}

if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
    Write-Output "Cannot read $Path, so the lock cannot be read. Treat it as held."
    exit 1
}
$lines = @(([IO.File]::ReadAllText($Path)) -split "\r?\n")

$primary = Get-Block $lines 'Primary writer'
if ($null -eq $primary) {
    $preamble = @()
    foreach ($line in $lines) { if ($line -match '^## ') { break }; $preamble += $line }
    if (($preamble -join "`n") -match 'No active writer') {
        Write-Output 'No active writer. Safe to proceed.'
        exit 0
    }
    Write-Output "No '## Primary writer' block in $Path, so the lock cannot be read. Treat it as held, and read the file."
    exit 1
}

$holders = @()
$agent = Get-Field $primary 'Agent'
$status = Get-Field $primary 'Status'
if (@('', 'none', '-') -ccontains $agent) {
    if ($agent -eq '' -and -not (($primary -join "`n") -match 'No active writer')) {
        Write-Output "The '## Primary writer' block names nobody and does not say 'No active writer'. Treat the lock as held, and read the file."
        exit 1
    }
} else {
    if ($status -eq '') { $status = 'unknown' }
    $holders += [pscustomobject]@{ Agent = $agent; Role = "Primary, status $status" }
}

$others = @($holders | Where-Object { -not ($Me -ne '' -and $_.Agent -ceq $Me) })
if ($others.Count -eq 0) {
    if ($holders.Count -eq 0) { Write-Output 'No active writer. Safe to proceed.' }
    else { Write-Output "The lock is yours ($Me). Safe to proceed with the files it lists." }
    Write-Output "Writers on separate files are listed under 'Notes for other agents'; this check does not read them."
    exit 0
}

foreach ($h in $others) { Write-Output "Active writer ($($h.Role)): $($h.Agent)" }
if ($Me -ne '') { Write-Output "That is not you ($Me)." }
Write-Output 'Do not change the locked files or commit.'
Write-Output ''
Write-Output '## Primary writer'
$primary | ForEach-Object { Write-Output $_ }
$files = Get-Block $lines 'Files locked'
if ($null -ne $files) {
    Write-Output '## Files locked'
    $files | ForEach-Object { Write-Output $_ }
}
exit 1
