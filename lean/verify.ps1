# From a checkout with Lean, Lake and Git on PATH, run
# pwsh -NoProfile -File ./lean/verify.ps1 -FetchCache
param([switch]$FetchCache, [switch]$CacheOnly)
if ($CacheOnly -and -not $FetchCache) { throw "-CacheOnly requires -FetchCache" }
$ErrorActionPreference = 'Stop'

function Invoke-FivePairsLake {
    param([string[]]$LakeArguments)
    & lake @LakeArguments
    if ($LASTEXITCODE -ne 0) { throw "Lake failed with exit code $LASTEXITCODE" }
}

Push-Location -LiteralPath $PSScriptRoot
try {
    if ($FetchCache) {
        $imports = Get-ChildItem -LiteralPath $PSScriptRoot -Filter '*.lean' -File |
            Select-String -Pattern '^(?:public )?import (Mathlib\.[A-Za-z0-9_.]+)' |
            ForEach-Object { $_.Matches[0].Groups[1].Value } | Sort-Object -Unique
        if (-not $imports) { throw "No Mathlib modules found" }
        Invoke-FivePairsLake -LakeArguments (@('exe','cache','get') + $imports)
    }
    if ($CacheOnly) { return }
    Invoke-FivePairsLake -LakeArguments @('build')
    Invoke-FivePairsLake -LakeArguments @('env','lean','OrbitChecks.lean')
    Invoke-FivePairsLake -LakeArguments @('env','lean','Audit.lean')
} finally {
    Pop-Location
}
