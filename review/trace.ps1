param([string]$OutputPath = (Join-Path $PSScriptRoot 'plan.txt'))
$ErrorActionPreference='Stop'
Set-Location -LiteralPath $PSScriptRoot
# Extract untrusted suggestions for binary subdivisions and slopes. The new verifier
# has to reject incomplete coverage or any sign claim that it cannot certify.
$src = Get-Content -Raw -LiteralPath ../orbit-checks/Cert.cs
$src = $src.Replace('public class Cert{','public class Cert{public static System.Text.StringBuilder plan=new System.Text.StringBuilder();')
$src = $src.Replace('if(lo[0]>=.999991)return;', 'if(lo[0]>=.999991){plan.Append("Z");return;}')
$src = $src.Replace('hi[2]<=.4375)return;', 'hi[2]<=.4375){plan.Append("C");return;}')
$src = $src.Replace('hits[j]++;return;', 'hits[j]++;plan.Append((char)(97+j));return;')
$src = $src.Replace('for(int j=0;j<K;j++)split', 'plan.Append((char)(48+a));for(int j=0;j<K;j++)split')
Add-Type -TypeDefinition $src -CompilerOptions '/optimize'
[Cert]::Main((Resolve-Path ../orbit-checks/data.bin).Path)
[IO.File]::WriteAllText($OutputPath, [Cert]::plan.ToString())
