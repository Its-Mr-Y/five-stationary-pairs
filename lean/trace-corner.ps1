param([string]$OutputPath = (Join-Path $PSScriptRoot 'corner.txt'))
$ErrorActionPreference = 'Stop'
$root = Join-Path $PSScriptRoot '../orbit-checks'
$code = Get-Content -LiteralPath (Join-Path $root 'Cusp.cs') -Raw
# The trace contains only trial slopes and split dimensions.
$code = $code.Replace('static bool verify(I[] x){', 'public static System.Text.StringBuilder tree = new System.Text.StringBuilder(); static bool verify(I[] x){')
$code = $code.Replace('if(test(c,r))return true;', 'if(test(c,r)){tree.Append((char)(97+k));return true;}')
$code = $code.Replace('var u=x[dim];double m=', 'tree.Append((char)(48+dim));var u=x[dim];double m=')
$code = $code.Replace('rec(x,0);', 'rec(x,0); tree.AppendLine();')
Add-Type -TypeDefinition $code -CompilerOptions '/optimize'
[Cusp]::Main((Join-Path $root 'cusp.txt'))
[IO.File]::WriteAllText($OutputPath, [Cusp]::tree.ToString().Replace([char]13, [char]10).Replace("`n`n","`n"))
