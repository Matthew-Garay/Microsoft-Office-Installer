# Checks how the command line edition validates -Version, -Language and -Apps in unattended mode.
# Plain asserts, no Pester needed. Run: powershell -NoProfile -File tests\cli-unattended.Tests.ps1
$ErrorActionPreference = 'Stop'
$script = Join-Path $PSScriptRoot '..\install-cli.ps1'
$text = Get-Content $script -Raw
$ast = [System.Management.Automation.Language.Parser]::ParseInput($text, [ref]$null, [ref]$null)

# Load the catalogs and the validation function exactly as the script defines them.
foreach ($name in 'versions', 'languages', 'appCatalog') {
    $m = [regex]::Match($text, "(?s)\`$$name = @\(.*?\n\)")
    if (-not $m.Success) { throw "Could not find `$$name in install-cli.ps1" }
    . ([scriptblock]::Create($m.Value))
}
$fn = $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] -and $n.Name -eq 'Resolve-UnattendedOptions' }, $true) | Select-Object -First 1
if (-not $fn) { throw 'Resolve-UnattendedOptions is not defined in install-cli.ps1' }
. ([scriptblock]::Create($fn.Extent.Text))

$failures = 0
function Assert-Equal($Name, $Expected, $Actual) {
    if ("$Expected" -ne "$Actual") { Write-Host "FAIL  $Name : expected [$Expected], got [$Actual]" -ForegroundColor Red; $script:failures++ }
    else { Write-Host "ok    $Name" }
}
function Assert-Throws($Name, [scriptblock]$Block, $Contains) {
    try { & $Block; Write-Host "FAIL  $Name : no error" -ForegroundColor Red; $script:failures++ }
    catch {
        if ($Contains -and "$_" -notlike "*$Contains*") { Write-Host "FAIL  $Name : error [$_] does not mention [$Contains]" -ForegroundColor Red; $script:failures++ }
        else { Write-Host "ok    $Name" }
    }
}

$r = Resolve-UnattendedOptions -Version '2024' -Language 'es-es' -Apps 'word'
Assert-Equal 'channel for 2024' 'PerpetualVL2024' $r.Ver.C
Assert-Equal 'language code is canonical' 'es-ES' $r.Lang
Assert-Equal 'app name is canonical' 'Word' ($r.Apps -join ',')

$r = Resolve-UnattendedOptions -Version '2019' -Language 'en-US' -Apps 'Word,Excel'
Assert-Equal 'one comma-separated string' 'Word,Excel' ($r.Apps -join ',')
$r = Resolve-UnattendedOptions -Version '2019' -Language 'en-US' -Apps @('Excel', 'Word')
Assert-Equal 'a list, in catalog order' 'Word,Excel' ($r.Apps -join ',')
$r = Resolve-UnattendedOptions -Version '2019' -Language 'en-US' -Apps 'Word, Word'
Assert-Equal 'duplicates removed' 'Word' ($r.Apps -join ',')

$r = Resolve-UnattendedOptions -Version '2024' -Language 'en-US' -Apps 'All'
Assert-Equal 'All with 2024 has 9 apps' 9 $r.Apps.Count
Assert-Equal 'All with 2024 leaves out Publisher' $false ($r.Apps -contains 'Publisher')
$r = Resolve-UnattendedOptions -Version '2016' -Language 'en-US' -Apps 'all'
Assert-Equal 'All with 2016 has 10 apps' 10 $r.Apps.Count
Assert-Equal '2016 channel' 'Current' $r.Ver.C

Assert-Throws 'unknown version' { Resolve-UnattendedOptions -Version '2013' -Language 'en-US' -Apps 'Word' } '2024'
Assert-Throws 'unknown language' { Resolve-UnattendedOptions -Version '2024' -Language 'xx-XX' -Apps 'Word' } 'es-ES'
Assert-Throws 'unknown app' { Resolve-UnattendedOptions -Version '2024' -Language 'en-US' -Apps 'Word,Paint' } 'Paint'
Assert-Throws 'Publisher with 2024' { Resolve-UnattendedOptions -Version '2024' -Language 'en-US' -Apps 'Publisher' } 'Publisher'
Assert-Throws 'no apps' { Resolve-UnattendedOptions -Version '2024' -Language 'en-US' -Apps @() } '-Apps'
Assert-Throws 'missing language and apps' { Resolve-UnattendedOptions -Version '2024' -Language '' -Apps $null } '-Language'
Assert-Throws 'missing version' { Resolve-UnattendedOptions -Version '' -Language 'en-US' -Apps 'Word' } '-Version'

if ($failures) { Write-Host "$failures check(s) failed" -ForegroundColor Red; exit 1 }
Write-Host 'All checks passed' -ForegroundColor Green
