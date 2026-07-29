[CmdletBinding()]
param(
    [switch]$ManifestOnly,
    [switch]$SkipHistorical
)

$ErrorActionPreference = 'Stop'
$packetRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

function Invoke-Checked {
    param(
        [Parameter(Mandatory = $true)][string]$Label,
        [Parameter(Mandatory = $true)][string]$Directory,
        [Parameter(Mandatory = $true)][string]$Program,
        [Parameter(Mandatory = $true)][string[]]$Arguments
    )
    Write-Output "== $Label =="
    Push-Location -LiteralPath (Join-Path $packetRoot $Directory)
    try {
        & $Program @Arguments
        if ($LASTEXITCODE -ne 0) {
            throw "$Label failed with exit code $LASTEXITCODE"
        }
    }
    finally {
        Pop-Location
    }
}

function Invoke-FrozenReplay {
    param(
        [Parameter(Mandatory = $true)][string]$Label,
        [Parameter(Mandatory = $true)][string]$Directory
    )
    $absolute = Join-Path $packetRoot $Directory
    if (Test-Path -LiteralPath (Join-Path $absolute 'replay.py')) {
        Invoke-Checked $Label $Directory 'python' @('.\replay.py')
        return
    }
    if (Test-Path -LiteralPath (Join-Path $absolute 'replay.ps1')) {
        Invoke-Checked $Label $Directory 'powershell.exe' @(
            '-NoProfile',
            '-ExecutionPolicy', 'Bypass',
            '-File', '.\replay.ps1'
        )
        return
    }
    throw "No artifact replay entry point in $Directory"
}

Write-Output '== packet manifest =='
$manifestPath = Join-Path $packetRoot 'MANIFEST.sha256'
if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf)) {
    throw 'MANIFEST.sha256 is missing'
}
$manifested = [System.Collections.Generic.HashSet[string]]::new(
    [System.StringComparer]::Ordinal
)
$checked = 0
foreach ($line in Get-Content -LiteralPath $manifestPath -Encoding utf8) {
    if ([string]::IsNullOrWhiteSpace($line)) {
        continue
    }
    if ($line -notmatch '^([0-9a-f]{64})  (.+)$') {
        throw "Malformed manifest line: $line"
    }
    $expected = $Matches[1]
    $relative = $Matches[2]
    if (-not $manifested.Add($relative)) {
        throw "Duplicate manifest path: $relative"
    }
    $path = Join-Path $packetRoot $relative
    $resolved = [System.IO.Path]::GetFullPath($path)
    $rootPrefix = (
        [System.IO.Path]::GetFullPath($packetRoot).TrimEnd('\') + '\'
    )
    if (-not $resolved.StartsWith(
        $rootPrefix,
        [System.StringComparison]::OrdinalIgnoreCase
    )) {
        throw "Manifest path escapes packet root: $relative"
    }
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Missing manifest member: $relative"
    }
    $actual = (
        Get-FileHash -Algorithm SHA256 -LiteralPath $path
    ).Hash.ToLowerInvariant()
    if ($actual -ne $expected) {
        throw "Manifest mismatch: $relative"
    }
    $checked += 1
}
$rootPrefix = (
    [System.IO.Path]::GetFullPath($packetRoot).TrimEnd('\') + '\'
)
$unexpected = @(
    Get-ChildItem -LiteralPath $packetRoot -Recurse -File | ForEach-Object {
        $full = [System.IO.Path]::GetFullPath($_.FullName)
        if (-not $full.StartsWith(
            $rootPrefix,
            [System.StringComparison]::OrdinalIgnoreCase
        )) {
            throw "Extracted file escapes packet root: $full"
        }
        $full.Substring($rootPrefix.Length).Replace('\', '/')
    } | Where-Object {
        $_ -ne 'MANIFEST.sha256' -and -not $manifested.Contains($_)
    }
)
if ($unexpected.Count -ne 0) {
    throw "Unmanifested packet member(s): $($unexpected -join ', ')"
}
Write-Output "PASS packet manifest entries=$checked"

Invoke-Checked `
    'candidate-to-final mathematical payload identity' `
    'artifacts\gate_run\candidate_replay_evidence' `
    'python' `
    @('.\check_payload_identity.py', '--root', $packetRoot)

if ($ManifestOnly) {
    Write-Output 'ARTIFACT_ONLY_REPLAY_PASS manifest-only'
    exit 0
}

Invoke-Checked 'strengthened profile replay' 'strengthening' 'python' @(
    '.\replay.py'
)
Invoke-FrozenReplay `
    'h3<=23 strengthened-profile consequence' `
    'artifacts\gate_run\f5_graph_profile_consequence'

if (-not $SkipHistorical) {
    Invoke-Checked `
        'original resolver packet replay' `
        'inputs\resolver_packet' `
        'powershell.exe' `
        @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', '.\replay.ps1')
}

Invoke-FrozenReplay `
    'dimension-seven target-22 partial certification' `
    'artifacts\gate_run\agent_n21_sat'
Invoke-Checked `
    'dimension-seven post-gate third-orbit audit' `
    'artifacts\gate_run\postgate_n21_labeled' `
    'python' `
    @('.\verify_postgate_n21.py')
Invoke-FrozenReplay `
    'f=2 graph AC audit' `
    'artifacts\gate_run\agent_f2_audit'
Invoke-FrozenReplay `
    'f=2 fifteen-formula labeled audit' `
    'artifacts\gate_run\agent_f2_labeled_audit'
Invoke-FrozenReplay `
    'f=2 BD final independent audit' `
    'artifacts\gate_run\agent_f2_bd_final_audit'

Invoke-Checked `
    'f=5 coarse trace packet' `
    'artifacts\gate_run\agent_f5_trace' `
    'powershell.exe' `
    @(
        '-NoProfile',
        '-ExecutionPolicy', 'Bypass',
        '-File', '.\REPLAY_F5_HARD_TAIL.ps1',
        '-Quick'
    )
Invoke-FrozenReplay `
    'f=5 final deep-tail audit' `
    'artifacts\gate_run\agent_f5_deep'
Invoke-FrozenReplay `
    'f=5 final fourth-row closure' `
    'artifacts\gate_run\postgate_f5_fourth'
Invoke-FrozenReplay `
    'f=5 independent SAT/PB bounded cross-check' `
    'artifacts\gate_run\agent_f5_sat_tail'
Invoke-FrozenReplay `
    'f=5 literal clique lower-bound audit' `
    'artifacts\gate_run\postgate_f5_omega23'
Invoke-FrozenReplay `
    'f=5 independent tabu/repair lower-bound attack' `
    'artifacts\gate_run\postgate_f5_omega23_agent'

Invoke-FrozenReplay `
    'f=2 spectral formula audit' `
    'artifacts\gate_run\agent_f2_spectral_audit'
Invoke-FrozenReplay `
    '27-row invariant audit' `
    'artifacts\gate_run\agent_invariant27_audit'
Invoke-FrozenReplay `
    'new-stack endpoint calibration' `
    'artifacts\gate_run\agent_endpoint_calibration'
Invoke-FrozenReplay `
    'lane-C graph redirection audit' `
    'artifacts\gate_run\agent_lane_c_graph'
Invoke-FrozenReplay `
    'retained lane-C exact spectral benchmark' `
    'artifacts\gate_run\postgate_lane_c_spectral'
Invoke-FrozenReplay `
    'dedicated stop audit' `
    'artifacts\gate_run\agent_stop_audit'

Write-Output 'ARTIFACT_ONLY_REPLAY_PASS full'
