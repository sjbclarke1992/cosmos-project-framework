# run-check-lock-tests.ps1 -- runs check-lock.ps1 against every case in check-lock\cases.txt, as written
# and with Windows line endings. Exit 0 = every case passed.
#
# Usage:   powershell -ExecutionPolicy Bypass -File cosmos-framework\tools\tests\run-check-lock-tests.ps1 [-Script <path>]
# -Script runs the cases against another copy, such as a deliberately broken one: a case that still
# passes against a broken copy is not testing anything (TESTING.md).

param([string]$Script = (Join-Path $PSScriptRoot '..\check-lock.ps1'))

$cases = Join-Path $PSScriptRoot 'check-lock'
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('check-lock-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmp | Out-Null
$shell = (Get-Process -Id $PID).Path
$pass = 0
$fail = 0
try {
    foreach ($line in (Get-Content -LiteralPath (Join-Path $cases 'cases.txt'))) {
        if ($line -eq '' -or $line.StartsWith('#')) { continue }
        $parts = $line.Split('|')
        $fixture = $parts[0]; $me = $parts[1]; $want = [int]$parts[2]
        foreach ($ending in @('lf', 'crlf')) {
            $target = Join-Path $cases $fixture
            if ($ending -eq 'crlf' -and (Test-Path -LiteralPath $target)) {
                $text = ([IO.File]::ReadAllText($target)) -replace "`r`n", "`n" -replace "`n", "`r`n"
                $copy = Join-Path $tmp $fixture
                [IO.File]::WriteAllText($copy, $text)
                $target = $copy
            }
            $arguments = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $Script, '-Path', $target)
            if ($me -ne '') { $arguments += @('-Me', $me) }
            & $shell @arguments | Out-Null
            $got = $LASTEXITCODE
            if ($got -eq $want) { $pass++ }
            else { $fail++; Write-Output "FAIL: $fixture ($ending) me='$me' wanted $want, got $got" }
        }
    }
} finally {
    Remove-Item -Recurse -Force -LiteralPath $tmp
}
Write-Output "$pass passed, $fail failed"
if ($fail -eq 0) { exit 0 } else { exit 1 }
