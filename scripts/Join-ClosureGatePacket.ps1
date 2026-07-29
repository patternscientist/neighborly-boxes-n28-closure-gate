param(
    [string]$PartsDirectory = '.',
    [string]$OutputPath = '.\neighborly_boxes_closure_gate_packet.zip'
)

$ErrorActionPreference = 'Stop'
$ExpectedSha256 = '88f5295a1a1936ab4ef9a2b9e73c19ed385a8b1ada75f3530b51352b5862ad48'
$Pattern = 'neighborly_boxes_closure_gate_packet.zip.part*'

$Parts = @(Get-ChildItem -LiteralPath $PartsDirectory -File |
    Where-Object Name -like $Pattern |
    Sort-Object Name)

if ($Parts.Count -eq 0) {
    throw "No parts matching $Pattern found in $PartsDirectory"
}

if (Test-Path -LiteralPath $OutputPath) {
    throw "Refusing to overwrite: $OutputPath"
}

$Output = [System.IO.File]::Create($OutputPath)

try {
    foreach ($Part in $Parts) {
        Write-Host "Joining $($Part.Name)"
        $Input = [System.IO.File]::OpenRead($Part.FullName)

        try {
            $Input.CopyTo($Output)
        }
        finally {
            $Input.Dispose()
        }
    }
}
finally {
    $Output.Dispose()
}

$Actual = (Get-FileHash -LiteralPath $OutputPath -Algorithm SHA256).Hash.ToLower()

if ($Actual -ne $ExpectedSha256) {
    throw "Reconstructed SHA-256 mismatch: $Actual"
}

Write-Host "PASS: $OutputPath"
Write-Host "SHA-256: $Actual"
