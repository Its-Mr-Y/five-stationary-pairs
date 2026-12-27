$ErrorActionPreference = "Stop"
$root = Join-Path $PSScriptRoot "../orbit-checks"
$code = Get-Content -LiteralPath (Join-Path $root "Cusp.cs") -Raw
$old = "if(test(c,r))return true;"
$new = "if(test(c,r)){FixedReplay.Save(sg,k,x.Select(u=>u.l).ToArray(),x.Select(u=>u.h).ToArray()); return true;}"
if (!$code.Contains($old)) {throw "Source pattern missing"}
$code = $code.Replace($old, $new)
$code += [Environment]::NewLine
$code += Get-Content -LiteralPath (Join-Path $PSScriptRoot "FixedReplay.cs") -Raw
Add-Type -TypeDefinition $code -CompilerOptions '/optimize','/checked+'
$file = Join-Path $root "cusp.txt"
[Cusp]::Main($file)
[FixedReplay]::Check($file)
