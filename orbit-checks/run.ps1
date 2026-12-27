$ErrorActionPreference="Stop"
Set-Location -LiteralPath $PSScriptRoot
Add-Type -Path .\Cert.cs -CompilerOptions '/optimize'
Add-Type -Path .\Cusp.cs -CompilerOptions '/optimize'
[Cert]::Main((Resolve-Path .\data.bin).Path)
[Cusp]::Main((Resolve-Path .\cusp.txt).Path)
