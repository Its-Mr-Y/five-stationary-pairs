$ErrorActionPreference='Stop'
Set-Location -LiteralPath $PSScriptRoot
$data = (Resolve-Path ../orbit-checks/data.bin).Path
$text = Get-Content -Raw -LiteralPath IntegerReplay.cs
# Substitute invalid plans in memory without editing any data or changing sign tests.
$text=$text.Replace('hints=File.ReadAllText(plan).Trim()','hints=plan; cursor=boxes=collar=cusp=passed=maxDepth=maxU=0; uLeaves=0; least=long.MaxValue')
Add-Type -TypeDefinition $text -CompilerOptions '/optimize','/checked+'
foreach($test in @('defer all to appendix','defer all to cusp','unsplit full box')){
    $bad=switch ($test){
        'defer all to appendix' {'Z'}
        'defer all to cusp' {'C'}
        'unsplit full box' {'a'}
    }
    $rejected=$false
    try { [IntegerReplay]::Check($bad+$bad,$data) }
    catch {
        if ($_.Exception.GetBaseException().Message -ne 'verification failed') { throw }
        $rejected=$true
        Write-Output "Rejected $test"
    }
    if(!$rejected){throw "Accepted invalid plan"}
}
