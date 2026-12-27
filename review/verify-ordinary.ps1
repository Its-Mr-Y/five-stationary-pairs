$ErrorActionPreference='Stop'
Set-Location -LiteralPath $PSScriptRoot
Add-Type -Path ./IntegerReplay.cs -CompilerOptions '/optimize','/checked+'
[IntegerReplay]::Check((Resolve-Path plan.txt).Path, (Resolve-Path ../orbit-checks/data.bin).Path)
