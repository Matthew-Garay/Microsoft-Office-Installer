# Checks the Office Deployment Tool configuration that both editions write, for several choices.
# Plain asserts, no Pester needed. Run: powershell -NoProfile -File tests\config-xml.Tests.ps1
$ErrorActionPreference = 'Stop'
$root = Join-Path $PSScriptRoot '..'
$work = Join-Path ([System.IO.Path]::GetTempPath()) ('config-xml-tests-' + [guid]::NewGuid())
New-Item -ItemType Directory -Path $work | Out-Null

# Loads the named variables and functions from one script into the caller's scope.
function Get-ScriptParts([string]$File, [string[]]$Vars, [string[]]$Functions) {
    $text = Get-Content (Join-Path $root $File) -Raw
    $ast = [System.Management.Automation.Language.Parser]::ParseInput($text, [ref]$null, [ref]$null)
    $parts = foreach ($v in $Vars) {
        $m = [regex]::Match($text, "(?m)^\`$$v = @\((?s:.*?)\)\r?$")
        if (-not $m.Success) { throw "$File has no `$$v" }
        $m.Value
    }
    $parts += foreach ($f in $Functions) {
        $fn = $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] -and $n.Name -eq $f }, $true) | Select-Object -First 1
        if (-not $fn) { throw "$File has no function $f" }
        $fn.Extent.Text
    }
    $parts -join "`n"
}
$cliCode = Get-ScriptParts 'install-cli.ps1' 'versions', 'appCatalog', 'alwaysExcluded' 'New-ConfigurationXml'
$guiCode = Get-ScriptParts 'install-gui.ps1' 'versions', 'apps', 'alwaysExcluded' 'Get-ConfigurationXml'

# Each edition runs in its own scope, so their catalogs cannot mix.
function Get-CliXml([int]$Ver, [string]$Lang, [string[]]$Selected, [string]$Arch = '64', [switch]$Silent) {
    & {
        function Write-Log {}
        $odtTemp = $work
        . ([scriptblock]::Create($cliCode))
        $path = New-ConfigurationXml -Ver $versions[$Ver] -Lang $Lang -Selected $Selected -Arch $Arch -Silent:$Silent
        (Get-Content $path -Raw).Trim()
    }
}
function Get-GuiXml([int]$Ver, [string]$Lang, [string[]]$Selected, [string]$Arch = '64') {
    & {
        . ([scriptblock]::Create($guiCode))
        (Get-ConfigurationXml -Ver $versions[$Ver] -Lang $Lang -Selected $Selected -Arch $Arch).Trim()
    }
}

$failures = 0
function Assert-Equal($Name, $Expected, $Actual) {
    if ("$Expected" -ne "$Actual") { Write-Host "FAIL  $Name : expected [$Expected], got [$Actual]" -ForegroundColor Red; $script:failures++ }
    else { Write-Host "ok    $Name" }
}
function Get-Ids([xml]$X, [string]$XPath) { @($X.SelectNodes($XPath) | ForEach-Object { $_.ID }) -join ',' }

try {
    # 2024, Spanish, Word and Excel: one suite product with the rest excluded.
    [xml]$x = Get-CliXml 0 'es-ES' @('Word', 'Excel')
    Assert-Equal '2024 channel' 'PerpetualVL2024' $x.Configuration.Add.Channel
    Assert-Equal '64-bit' '64' $x.Configuration.Add.OfficeClientEdition
    Assert-Equal '2024 suite product only' 'ProPlus2024Volume' (Get-Ids $x '//Product')
    Assert-Equal 'language' 'es-ES' (Get-Ids $x '//Product/Language')
    Assert-Equal 'excluded apps' 'PowerPoint,Outlook,Access,Publisher,OneNote,Lync,Groove,OneDrive,Teams' (Get-Ids $x '//ExcludeApp')
    Assert-Equal 'setup window shown' 'Full' $x.Configuration.Display.Level
    Assert-Equal 'licence accepted' 'TRUE' $x.Configuration.Display.AcceptEULA

    # Project alone: no suite product, so Office is not installed with every app excluded.
    [xml]$x = Get-CliXml 1 'en-US' @('Project')
    Assert-Equal 'Project alone installs only Project' 'ProjectPro2021Volume' (Get-Ids $x '//Product')
    Assert-Equal 'Project alone excludes nothing' '' (Get-Ids $x '//ExcludeApp')

    # 2016 with Word and Visio, 32-bit: retail products on the Current channel.
    [xml]$x = Get-CliXml 3 'de-DE' @('Word', 'Visio') -Arch '32'
    Assert-Equal '2016 channel' 'Current' $x.Configuration.Add.Channel
    Assert-Equal '32-bit' '32' $x.Configuration.Add.OfficeClientEdition
    Assert-Equal '2016 suite and Visio' 'ProPlusRetail,VisioProRetail' (Get-Ids $x '//Product')
    Assert-Equal 'Visio has the language too' 'de-DE,de-DE' (Get-Ids $x '//Product/Language')

    # Everything on 2019: suite, Project and Visio; only the always-excluded apps left out.
    [xml]$x = Get-CliXml 2 'ja-JP' @('Word', 'Excel', 'PowerPoint', 'Outlook', 'Access', 'Publisher', 'OneNote', 'SkypeForBusiness', 'Project', 'Visio')
    Assert-Equal 'all apps on 2019' 'ProPlus2019Volume,ProjectPro2019Volume,VisioPro2019Volume' (Get-Ids $x '//Product')
    Assert-Equal 'all apps exclude only Groove, OneDrive, Teams' 'Groove,OneDrive,Teams' (Get-Ids $x '//ExcludeApp')

    [xml]$x = Get-CliXml 0 'en-US' @('Word') -Silent
    Assert-Equal '-Silent hides the setup window' 'None' $x.Configuration.Display.Level

    # Both editions must write the same file for the same choices.
    $cases = @(
        @{ V = 0; L = 'es-ES'; S = @('Word', 'Excel') }
        @{ V = 1; L = 'en-US'; S = @('Project') }
        @{ V = 2; L = 'ja-JP'; S = @('Outlook', 'SkypeForBusiness', 'Visio') }
        @{ V = 3; L = 'pt-BR'; S = @('Word', 'Excel', 'PowerPoint', 'Publisher', 'Project', 'Visio') }
    )
    foreach ($c in $cases) {
        $cli = Get-CliXml $c.V $c.L $c.S
        $gui = Get-GuiXml $c.V $c.L $c.S
        Assert-Equal "same file in both editions: version $($c.V), $($c.S -join '+')" $cli $gui
    }
} finally {
    Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue
}

if ($failures) { Write-Host "$failures check(s) failed" -ForegroundColor Red; exit 1 }
Write-Host 'All checks passed' -ForegroundColor Green
