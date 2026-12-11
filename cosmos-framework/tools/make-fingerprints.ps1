# make-fingerprints.ps1 -- writes cosmos-framework/FINGERPRINTS, for a release. The same output as
# make-fingerprints.sh: one line per framework file, its SHA-256 with carriage returns removed, two
# spaces, and its path inside cosmos-framework/. Run it only when preparing a release.
#
# Usage:   powershell -ExecutionPolicy Bypass -File cosmos-framework\tools\make-fingerprints.ps1

$fw = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path

function Get-Sha256NoCr([string]$File) {
    $bytes = [IO.File]::ReadAllBytes($File)
    $kept = New-Object System.Collections.Generic.List[byte]
    foreach ($b in $bytes) { if ($b -ne 13) { $kept.Add($b) } }
    $sha = [Security.Cryptography.SHA256]::Create()
    return (($sha.ComputeHash($kept.ToArray()) | ForEach-Object { $_.ToString('x2') }) -join '')
}

$rels = Get-ChildItem -Path $fw -Recurse -File |
    Where-Object { $_.Name -ne 'FINGERPRINTS' } |
    ForEach-Object { $_.FullName.Substring($fw.Length + 1).Replace('\', '/') }
# Sort by ordinal value, as the bash version does with LC_ALL=C.
$sorted = [string[]]$rels
[Array]::Sort($sorted, [StringComparer]::Ordinal)

$out = New-Object System.Collections.Generic.List[string]
$out.Add('# SHA-256 of each framework file, carriage returns removed. Written by tools/make-fingerprints.sh.')
foreach ($rel in $sorted) { $out.Add((Get-Sha256NoCr (Join-Path $fw $rel)) + '  ' + $rel) }
[IO.File]::WriteAllText((Join-Path $fw 'FINGERPRINTS'), (($out -join "`n") + "`n"))
Write-Output ('Wrote ' + (Join-Path $fw 'FINGERPRINTS'))
