# Microsoft Office Installer - Command Line Edition
# Downloads the official Office Deployment Tool (ODT) from Microsoft and installs
# the selected Office edition. It only installs Office; it does NOT activate it.
#
# Usage:  irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
#    or:  .\install-cli.ps1
#
# Unattended (no questions), for technicians:
#   & ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
#   -Version 2024|2021|2019|2016   -Language one of the codes below   -Apps names or All
#   -Force   closes open Office programs and removes an installed Office (otherwise it stops)
#   -Silent  hides the Office setup window
#   Sets $LASTEXITCODE to 0 on success and 1 on failure.
#
# Everything runs inside a script block so that nothing leaks into the caller's
# session and no 'exit' closes the user's PowerShell window when run via iex.

param([string]$Version, [string]$Language, [string[]]$Apps, [switch]$Force, [switch]$Silent)

& {
$ErrorActionPreference = 'Stop'
$unattended = [bool]($Version -or $Language -or $Apps -or $Force -or $Silent)
$ScriptUrl = 'https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1'

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
} catch {}

# ------------------------------------------------------------------- config --
# $env:TEMP can point to a profile folder that does not exist (for example, an
# elevated session that inherits a broken profile path such as C:\Users\ST01~1).
# Use the first temp folder that exists and is writable.
function Get-WorkRoot {
    $candidates = @($env:TEMP, $env:TMP, [System.IO.Path]::GetTempPath(), (Join-Path $env:SystemRoot 'Temp'), (Join-Path $env:ProgramData 'OfficeInstaller'))
    foreach ($c in $candidates) {
        if ([string]::IsNullOrWhiteSpace($c)) { continue }
        try {
            if (-not (Test-Path -LiteralPath $c)) { New-Item -ItemType Directory -Path $c -Force -ErrorAction Stop | Out-Null }
            $probe = Join-Path $c ([System.IO.Path]::GetRandomFileName())
            [System.IO.File]::WriteAllText($probe, 'x')
            Remove-Item -LiteralPath $probe -Force
            return $c
        } catch { }
    }
    throw 'No usable temporary folder was found (tried TEMP, TMP, Windows\Temp and ProgramData).'
}

$tempRoot   = Get-WorkRoot
$logFile    = Join-Path $tempRoot 'OfficeInstallerCLI_Install.log'
$odtTemp    = Join-Path $tempRoot 'OfficeInstaller_ODT'
$odtExe     = Join-Path $tempRoot 'OfficeInstaller_ODT.exe'
$odtPage    = 'https://www.microsoft.com/en-us/download/details.aspx?id=49117'
$odtFallback = 'https://download.microsoft.com/download/2/7/A/27AF1BE6-DD20-4CB4-B154-EBAB8A7D4A7E/officedeploymenttool_18227-20162.exe'

# C = channel, P/V/J = product IDs for Office / Visio / Project.
# Office 2016 has no volume Click-to-Run edition, so the retail C2R product is used.
# Office 2013 is not offered: it needs the retired 2013 ODT and is out of support.
$versions = @(
    @{ Label = 'Office LTSC Professional Plus 2024'; C = 'PerpetualVL2024'; P = 'ProPlus2024Volume'; V = 'VisioPro2024Volume'; J = 'ProjectPro2024Volume' }
    @{ Label = 'Office LTSC Professional Plus 2021'; C = 'PerpetualVL2021'; P = 'ProPlus2021Volume'; V = 'VisioPro2021Volume'; J = 'ProjectPro2021Volume' }
    @{ Label = 'Office Professional Plus 2019';      C = 'PerpetualVL2019'; P = 'ProPlus2019Volume'; V = 'VisioPro2019Volume'; J = 'ProjectPro2019Volume' }
    @{ Label = 'Office Professional Plus 2016';      C = 'Current';         P = 'ProPlusRetail';     V = 'VisioProRetail';     J = 'ProjectProRetail' }
)

$languages = @(
    @{ Code = 'en-US'; Name = 'English' }
    @{ Code = 'es-ES'; Name = 'Spanish' }
    @{ Code = 'fr-FR'; Name = 'French' }
    @{ Code = 'de-DE'; Name = 'German' }
    @{ Code = 'pt-BR'; Name = 'Brazilian Portuguese' }
    @{ Code = 'it-IT'; Name = 'Italian' }
    @{ Code = 'nl-NL'; Name = 'Dutch' }
    @{ Code = 'pl-PL'; Name = 'Polish' }
    @{ Code = 'ru-RU'; Name = 'Russian' }
    @{ Code = 'ja-JP'; Name = 'Japanese' }
)

# Tag = what the user picks; Exclude = the official ODT ExcludeApp ID.
$appCatalog = @(
    @{ Tag = 'Word';             Label = 'Word';               Exclude = 'Word';       Addon = $false }
    @{ Tag = 'Excel';            Label = 'Excel';              Exclude = 'Excel';      Addon = $false }
    @{ Tag = 'PowerPoint';       Label = 'PowerPoint';         Exclude = 'PowerPoint'; Addon = $false }
    @{ Tag = 'Outlook';          Label = 'Outlook';            Exclude = 'Outlook';    Addon = $false }
    @{ Tag = 'Access';           Label = 'Access';             Exclude = 'Access';     Addon = $false }
    @{ Tag = 'Publisher';        Label = 'Publisher';          Exclude = 'Publisher';  Addon = $false }
    @{ Tag = 'OneNote';          Label = 'OneNote';            Exclude = 'OneNote';    Addon = $false }
    @{ Tag = 'SkypeForBusiness'; Label = 'Skype for Business'; Exclude = 'Lync';       Addon = $false }
    @{ Tag = 'Project';          Label = 'Project';            Exclude = $null;        Addon = $true }
    @{ Tag = 'Visio';            Label = 'Visio';              Exclude = $null;        Addon = $true }
)
$alwaysExcluded = @('Groove', 'OneDrive', 'Teams')

# ------------------------------------------------------------------ helpers --
function Color {
    param([string]$T, [string]$C = 'White')
    Write-Host $T -ForegroundColor $C -NoNewline
}
function Rule { Color ('  ' + ([string][char]0x2500) * 74) 'DarkGray'; Write-Host '' }
function Ok   { param([string]$M) Color "  $([char]0x2714)  " 'Green';  Color $M 'White'; Write-Host '' }
function Fail { param([string]$M) Color "  $([char]0x2718)  " 'Red';   Color $M 'Red';   Write-Host '' }
function Info { param([string]$M) Color "  $([char]0x25B8)  " 'Cyan';  Color $M 'White'; Write-Host '' }
function Warn { param([string]$M) Color "  !  " 'Yellow';              Color $M 'Yellow'; Write-Host '' }
function Dim  { param([string]$M) Color "    $M" 'DarkGray'; Write-Host '' }

function Write-Log {
    param([string]$M)
    try { Add-Content -Path $logFile -Value "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] $M" } catch {}
}

function Remove-Temp {
    if (Test-Path $odtTemp) { Remove-Item $odtTemp -Recurse -Force -ErrorAction SilentlyContinue }
    if (Test-Path $odtExe)  { Remove-Item $odtExe -Force -ErrorAction SilentlyContinue }
}

function Wait-Exit {
    Write-Host ''
    Color '  Press Enter to close ' 'DarkGray'
    try { [void](Read-Host) } catch {}
}

# The Office mark drawn with block characters in red, the title beside it.
function Show-Banner {
    Clear-Host
    $up = [string][char]0x2580; $lo = [string][char]0x2584; $fu = [string][char]0x2588
    $mark = @(
        "  $($lo * 7)",
        " $($fu * 2)$($up * 3)$($fu * 3)",
        " $($fu * 2)   $($fu * 3)",
        " $($fu * 2)$($lo * 3)$($fu * 3)",
        "  $($up * 7)"
    )
    $text = @(
        @('', 'White'),
        @('Microsoft Office Installer', 'White'),
        @('Command line edition, version 2.4', 'Gray'),
        @('by Matthew Garay', 'DarkGray'),
        @('', 'White')
    )
    Write-Host ''
    for ($i = 0; $i -lt $mark.Count; $i++) {
        Color ('  ' + $mark[$i].PadRight(12)) 'Red'
        Color $text[$i][0] $text[$i][1]
        Write-Host ''
    }
    Write-Host ''
    Rule
}

# Step track: done steps in green, the current one in cyan, the rest in grey.
$stepNames = @('Version', 'Language', 'Applications', 'Install')
function Show-Step {
    param([int]$N, [int]$Total, [string]$Title)
    Write-Host ''
    Color '  '
    for ($i = 1; $i -le $Total; $i++) {
        if ($i -lt $N)      { Color "$([char]0x2714)  $($stepNames[$i - 1])" 'Green' }
        elseif ($i -eq $N)  { Color "$([char]0x25CF) $($stepNames[$i - 1])" 'Cyan' }
        else                { Color "$([char]0x25CB) $($stepNames[$i - 1])" 'DarkGray' }
        if ($i -lt $Total) { Color "  $(([string][char]0x2500) * 3)  " 'DarkGray' }
    }
    Write-Host ''
    Write-Host ''
    Color "  $Title" 'White'
    Write-Host ''
    Write-Host ''
}

# Prints numbered options, in two columns when Columns is 2.
function Write-Options {
    param([string[]]$Options, [string[]]$Notes = @(), [int]$Columns = 1)
    $rows = [Math]::Ceiling($Options.Count / $Columns)
    for ($r = 0; $r -lt $rows; $r++) {
        for ($c = 0; $c -lt $Columns; $c++) {
            $i = $c * $rows + $r
            if ($i -ge $Options.Count) { continue }
            Color ('    {0,2}  ' -f ($i + 1)) 'Cyan'
            $cell = $Options[$i]
            if ($Columns -gt 1 -and $c -lt $Columns - 1) { $cell = $cell.PadRight(30) }
            Color $cell 'White'
            if ($Notes.Count -gt $i -and $Notes[$i]) { Color "  $($Notes[$i])" 'DarkGray' }
        }
        Write-Host ''
    }
    Write-Host ''
}

# A box around the summary lines (pairs of caption and value).
function Show-Box {
    param([object[]]$Lines)
    $w = 70
    $h = [string][char]0x2500; $v = [string][char]0x2502
    Color ("  $([char]0x250C)" + ($h * $w) + "$([char]0x2510)") 'DarkGray'; Write-Host ''
    foreach ($ln in $Lines) {
        $val = [string]$ln[1]
        if ($val.Length -gt $w - 14) { $val = $val.Substring(0, $w - 17) + '...' }
        Color "  $v " 'DarkGray'
        Color ([string]$ln[0]).PadRight(11) 'Gray'
        Color $val.PadRight($w - 12) 'White'
        Color "$v" 'DarkGray'; Write-Host ''
    }
    Color ("  $([char]0x2514)" + ($h * $w) + "$([char]0x2518)") 'DarkGray'; Write-Host ''
}

function Ask-Choice {
    param([string[]]$Options, [int]$Default = 1, [int]$Columns = 1)
    Write-Options -Options $Options -Columns $Columns
    Dim "Enter a number 1-$($Options.Count), or press Enter for $Default"
    while ($true) {
        Color '  > ' 'Cyan'
        $raw = Read-Host
        if ($null -eq $raw -or -not $raw.Trim()) { return $Default - 1 }
        $n = 0
        if ([int]::TryParse($raw.Trim(), [ref]$n) -and $n -ge 1 -and $n -le $Options.Count) { return $n - 1 }
        Fail "Not one of 1-$($Options.Count): $raw"
    }
}

# NoPublisher: Office LTSC 2024 has no Publisher (Microsoft retired it), so it cannot be picked there.
function Ask-Apps {
    param([switch]$NoPublisher)
    $notes = @($appCatalog | ForEach-Object {
        if ($NoPublisher -and $_.Tag -eq 'Publisher') { 'not in Office LTSC 2024' } elseif ($_.Addon) { 'separate product' } else { '' }
    })
    Write-Options -Options @($appCatalog | ForEach-Object { $_.Label }) -Notes $notes -Columns 2
    Dim 'Numbers separated by commas, e.g. 1,2,3 = Word, Excel, PowerPoint.'
    Dim 'Press Enter for 1,2,3. Type "all" for everything.'
    while ($true) {
        Color '  > ' 'Cyan'
        $raw = Read-Host
        if ($null -eq $raw -or -not $raw.Trim()) { $raw = '1,2,3' }
        $raw = $raw.Trim()
        if ($raw -eq 'all') { return @($appCatalog | Where-Object { -not ($NoPublisher -and $_.Tag -eq 'Publisher') } | ForEach-Object { $_.Tag }) }
        $picked = @(); $bad = $false
        foreach ($part in ($raw -split '[,\s]+')) {
            if (-not $part) { continue }
            $n = 0
            if (-not [int]::TryParse($part, [ref]$n) -or $n -lt 1 -or $n -gt $appCatalog.Count) {
                Fail "Not a valid option: $part"; $bad = $true; continue
            }
            $tag = $appCatalog[$n - 1].Tag
            if ($NoPublisher -and $tag -eq 'Publisher') { Fail 'Publisher is not part of Office LTSC 2024. Pick other apps.'; $bad = $true; continue }
            if ($picked -notcontains $tag) { $picked += $tag }
        }
        if ($bad) { continue }
        if ($picked.Count -eq 0) { Fail 'Nothing selected.'; continue }
        return $picked
    }
}

# Unattended mode: checks -Version, -Language and -Apps and returns @{ Ver; Lang; Apps }, or throws a message for the technician.
function Resolve-UnattendedOptions {
    param([string]$Version, [string]$Language, [string[]]$Apps)
    $names = @($Apps | ForEach-Object { $_ -split '[,\s]+' } | Where-Object { $_ })
    $missing = @()
    if (-not $Version)  { $missing += '-Version' }
    if (-not $Language) { $missing += '-Language' }
    if ($names.Count -eq 0) { $missing += '-Apps' }
    if ($missing.Count -gt 0) { throw "Unattended mode needs $($missing -join ', '). Example: -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint" }

    $ver = $versions | Where-Object { $_.Label -match "\b$([regex]::Escape($Version.Trim()))$" } | Select-Object -First 1
    if (-not $ver) { throw "Unknown version '$Version'. Use 2024, 2021, 2019 or 2016." }
    $lang = $languages | Where-Object { $_.Code -eq $Language.Trim() } | Select-Object -First 1
    if (-not $lang) { throw "Unknown language '$Language'. Use one of: $(($languages | ForEach-Object { $_.Code }) -join ', ')." }

    $noPublisher = $ver.C -eq 'PerpetualVL2024'
    if ($names -contains 'all') {
        $tags = @($appCatalog | Where-Object { -not ($noPublisher -and $_.Tag -eq 'Publisher') } | ForEach-Object { $_.Tag })
    } else {
        $unknown = @($names | Where-Object { $n = $_; -not ($appCatalog | Where-Object { $_.Tag -eq $n }) })
        if ($unknown.Count -gt 0) { throw "Unknown app '$($unknown -join "', '")'. Use All or any of: $(($appCatalog | ForEach-Object { $_.Tag }) -join ', ')." }
        if ($noPublisher -and $names -contains 'Publisher') { throw 'Publisher is not part of Office LTSC 2024. Leave it out of -Apps.' }
        $tags = @($appCatalog | Where-Object { $names -contains $_.Tag } | ForEach-Object { $_.Tag })
    }
    return @{ Ver = $ver; Lang = $lang.Code; Apps = $tags }
}

function Get-ExistingOffice {
    $key = 'HKLM:\SOFTWARE\Microsoft\Office\ClickToRun\Configuration'
    if (-not (Test-Path $key)) { return $null }
    $p = Get-ItemProperty -Path $key -ErrorAction SilentlyContinue
    if (-not $p -or [string]::IsNullOrWhiteSpace([string]$p.ProductReleaseIds)) { return $null }
    return @{ Products = [string]$p.ProductReleaseIds; Platform = [string]$p.Platform }
}

function Get-OdtUrls {
    $urls = @()
    try {
        $page = Invoke-WebRequest -Uri $odtPage -UseBasicParsing -TimeoutSec 30
        $rx = 'https://download\.microsoft\.com/download/[^"''\s<>]+?officedeploymenttool[^"''\s<>]*?\.exe'
        foreach ($m in [regex]::Matches($page.Content, $rx)) { $urls += $m.Value }
    } catch {
        Write-Log "Could not read the ODT download page: $_"
    }
    $urls += $odtFallback
    return @($urls | Select-Object -Unique)
}

function Initialize-Odt {
    Remove-Temp
    New-Item -ItemType Directory -Path $odtTemp -Force | Out-Null

    Info 'Looking up the latest Office Deployment Tool...'
    $downloaded = $false
    foreach ($u in (Get-OdtUrls)) {
        try {
            Info 'Downloading from download.microsoft.com...'
            Write-Log "Downloading ODT from $u"
            (New-Object System.Net.WebClient).DownloadFile($u, $odtExe)
            $downloaded = $true
            break
        } catch {
            Write-Log "Source failed: $u ($_)"
            Warn 'Source unavailable, trying the next one.'
        }
    }
    if (-not $downloaded) { throw 'Could not download the Office Deployment Tool.' }

    $sig = Get-AuthenticodeSignature -FilePath $odtExe
    if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'O=Microsoft Corporation') {
        throw "The downloaded file is not signed by Microsoft (signature: $($sig.Status))."
    }
    Ok 'Download verified (signed by Microsoft)'

    Info 'Extracting...'
    $p = Start-Process -FilePath $odtExe -ArgumentList "/quiet /extract:`"$odtTemp`"" -Wait -PassThru
    if ($p.ExitCode -ne 0) { throw "Extraction failed (exit code $($p.ExitCode))." }
    if (-not (Test-Path (Join-Path $odtTemp 'setup.exe'))) { throw 'setup.exe not found after extraction.' }
    Write-Log "ODT ready at $odtTemp"
}

function New-ConfigurationXml {
    param($Ver, [string]$Lang, [string[]]$Selected, [string]$Arch, [switch]$Silent)
    $x = New-Object System.Text.StringBuilder
    [void]$x.AppendLine('<Configuration>')
    [void]$x.AppendLine("  <Add OfficeClientEdition=`"$Arch`" Channel=`"$($Ver.C)`">")
    $baseSelected = @($appCatalog | Where-Object { -not $_.Addon -and $Selected -contains $_.Tag })
    if ($baseSelected.Count -gt 0) {
        [void]$x.AppendLine("    <Product ID=`"$($Ver.P)`">")
        [void]$x.AppendLine("      <Language ID=`"$Lang`" />")
        foreach ($a in $appCatalog) {
            if (-not $a.Addon -and $Selected -notcontains $a.Tag) { [void]$x.AppendLine("      <ExcludeApp ID=`"$($a.Exclude)`" />") }
        }
        foreach ($ex in $alwaysExcluded) { [void]$x.AppendLine("      <ExcludeApp ID=`"$ex`" />") }
        [void]$x.AppendLine('    </Product>')
    }
    if ($Selected -contains 'Project') { [void]$x.AppendLine("    <Product ID=`"$($Ver.J)`"><Language ID=`"$Lang`" /></Product>") }
    if ($Selected -contains 'Visio')   { [void]$x.AppendLine("    <Product ID=`"$($Ver.V)`"><Language ID=`"$Lang`" /></Product>") }
    [void]$x.AppendLine('  </Add>')
    [void]$x.AppendLine("  <Display Level=`"$(if ($Silent) { 'None' } else { 'Full' })`" AcceptEULA=`"TRUE`" />")
    [void]$x.AppendLine('</Configuration>')
    $path = Join-Path $odtTemp 'configuration.xml'
    Set-Content -Path $path -Value $x.ToString() -Encoding UTF8
    Write-Log "Configuration written to $path"
    return $path
}

# ------------------------------------------------------------- preflight --
# Checks this PC before anything is downloaded or changed. Get-Preflight only
# reports. Closing Office, removing an older Office and changing the
# Click-to-Run service happen after the user agrees.
$officeProcessNames = @('WINWORD', 'EXCEL', 'POWERPNT', 'OUTLOOK', 'MSACCESS', 'MSPUB', 'ONENOTE', 'ONENOTEM', 'lync', 'VISIO', 'WINPROJ', 'OfficeC2RClient', 'integratedoffice')
$minFreeGB = 4

function Get-MsiOffice {
    # Office installed with the old Windows Installer (MSI) engine. Click-to-Run
    # cannot install over it, and it must be removed from Settings > Apps.
    # Each key is read on its own: Get-ItemProperty on Uninstall\* throws a terminating
    # InvalidCastException when any program left a malformed value there.
    $found = @()
    foreach ($root in 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall') {
        foreach ($k in @(Get-ChildItem -Path $root -ErrorAction SilentlyContinue)) {
            try { $name = [string]$k.GetValue('DisplayName'); $un = [string]$k.GetValue('UninstallString') } catch { continue }
            if ($name -match '^Microsoft Office (Professional|Standard|Home|Enterprise|Proofing)' -and $un -match 'MsiExec') {
                $found += $name
            }
        }
    }
    return @($found | Select-Object -Unique)
}

# 'required' when Windows itself asks for a restart (servicing or Windows Update).
# 'files' when programs only queued file moves for the next restart: Office's own
# background updates do this often, so it is a notice, not a reason to stop.
function Test-RebootPending {
    if (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending') { return 'required' }
    if (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired') { return 'required' }
    $session = Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager' -Name PendingFileRenameOperations -ErrorAction SilentlyContinue
    if ($session -and @($session.PendingFileRenameOperations | Where-Object { $_ }).Count -gt 0) { return 'files' }
    return $null
}

# Returns objects with Level (block | warn), Text and Fix (close | remove | service, or none).
function Get-Preflight {
    $items = New-Object System.Collections.ArrayList
    $add = { param($Level, $Text, $Fix) [void]$items.Add([pscustomobject]@{ Level = $Level; Text = $Text; Fix = $Fix }) }

    if ([Environment]::OSVersion.Version.Major -lt 10) {
        & $add 'block' 'Windows 10 or 11 is required.' $null
    }

    $drive = Split-Path -Qualifier $env:SystemRoot
    $freeGB = [math]::Round((New-Object System.IO.DriveInfo -ArgumentList ($drive + '\')).AvailableFreeSpace / 1GB, 1)
    if ($freeGB -lt $minFreeGB) {
        & $add 'block' "Only $freeGB GB free on $drive. At least $minFreeGB GB are needed. Free some space and run the installer again." $null
    }

    $reboot = Test-RebootPending
    if ($reboot -eq 'required') {
        & $add 'block' 'Windows is waiting for a restart. Restart the PC and run the installer again.' $null
    } elseif ($reboot -eq 'files') {
        & $add 'warn' 'Some files are waiting for the next restart (often from an Office update). The installation can continue; restart afterwards.' $null
    }

    $msi = @(Get-MsiOffice)
    if ($msi.Count -gt 0) {
        & $add 'block' ("An older Office was installed with the MSI installer: {0}. Uninstall it from Settings > Apps, then run the installer again." -f ($msi -join ', ')) $null
    }

    $existing = Get-ExistingOffice
    if ($existing) {
        & $add 'warn' "Office is already installed ($($existing.Products)). It will be removed first so the new version installs cleanly." 'remove'
    }

    $running = @(Get-Process -Name $officeProcessNames -ErrorAction SilentlyContinue)
    if ($running.Count -gt 0) {
        $names = ($running | Select-Object -ExpandProperty ProcessName -Unique) -join ', '
        & $add 'warn' "Office programs are open ($names). They will be closed. Save your work first." 'close'
    }

    $svc = Get-Service -Name 'ClickToRunSvc' -ErrorAction SilentlyContinue
    if ($svc -and $svc.StartType -eq 'Disabled') {
        & $add 'warn' 'The Click-to-Run service is disabled. It will be set to manual start.' 'service'
    }

    return @($items)
}

function Stop-OfficeProcesses {
    Get-Process -Name $officeProcessNames -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
    Write-Log 'Office programs closed'
    Start-Sleep -Milliseconds 800
}

# Writes the ODT configuration that removes every Click-to-Run Office product.
function New-RemoveXml {
    $path = Join-Path $odtTemp 'remove.xml'
    $xml = "<Configuration>`r`n  <Remove All=`"TRUE`" />`r`n  <Display Level=`"None`" AcceptEULA=`"TRUE`" />`r`n</Configuration>"
    Set-Content -Path $path -Value $xml -Encoding UTF8
    return $path
}

# ------------------------------------------------------- unattended options --
# Checked before elevation, so only validated values are passed to the elevated window.
if ($unattended) {
    try { $opt = Resolve-UnattendedOptions -Version $Version -Language $Language -Apps $Apps }
    catch { Write-Host ''; Fail "$($_.Exception.Message)"; Write-Host ''; $global:LASTEXITCODE = 1; return }
}

# ---------------------------------------------------------------- elevation --
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host ""
    Write-Host "  Administrator rights are required. Opening an elevated window..." -ForegroundColor Yellow
    if ($unattended) {
        # -NoExit keeps the elevated window open, so the technician sees the result.
        $fwd = " -Version $($opt.Ver.Label.Split(' ')[-1]) -Language $($opt.Lang) -Apps $($opt.Apps -join ',')"
        if ($Force) { $fwd += ' -Force' }
        if ($Silent) { $fwd += ' -Silent' }
        if ($PSCommandPath) {
            $argList = "-NoExit -NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"$fwd"
        } else {
            $argList = "-NoExit -NoProfile -ExecutionPolicy Bypass -Command `"[Net.ServicePointManager]::SecurityProtocol = 'Tls12'; & ([scriptblock]::Create((irm '$ScriptUrl')))$fwd`""
        }
    } elseif ($PSCommandPath) {
        $argList = "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    } else {
        $argList = "-NoProfile -ExecutionPolicy Bypass -Command `"[Net.ServicePointManager]::SecurityProtocol = 'Tls12'; irm '$ScriptUrl' | iex`""
    }
    try {
        Start-Process -FilePath 'powershell.exe' -Verb RunAs -ArgumentList $argList | Out-Null
    } catch {
        Write-Host "  Elevation was cancelled. Nothing was changed." -ForegroundColor Red
        if ($unattended) { $global:LASTEXITCODE = 1 }
    }
    Write-Host ""
    return
}

# --------------------------------------------------------------------- main --
try {
    Write-Log '=== Microsoft Office Installer (CLI) started ==='
    Write-Log "PowerShell: $($PSVersionTable.PSVersion)"

    $existing = Get-ExistingOffice
    $arch = if ([Environment]::Is64BitOperatingSystem) { '64' } else { '32' }
    if ($existing -and $existing.Platform -eq 'x86') { $arch = '32' }

    Show-Banner

    Info 'Checking this PC...'
    $pre = @(Get-Preflight)
    foreach ($i in $pre) {
        if ($i.Level -eq 'block') { Fail $i.Text } else { Warn $i.Text }
    }
    if (@($pre | Where-Object { $_.Level -eq 'block' }).Count -gt 0) {
        Info 'Fix the problem above and run the installer again. Nothing was changed.'
        Write-Log 'Stopped by a blocking check'
        if ($unattended) { $global:LASTEXITCODE = 1 } else { Wait-Exit }
        return
    }
    $fixKeys = @($pre | Where-Object { $_.Fix } | ForEach-Object { $_.Fix })
    if ($unattended -and -not $Force -and @($fixKeys | Where-Object { $_ -in 'remove', 'close' }).Count -gt 0) {
        Fail 'Nothing was changed. Add -Force to close the Office programs and remove the installed Office.'
        Write-Log 'Stopped: Office installed or open, and -Force was not given'
        $global:LASTEXITCODE = 1
        return
    }
    if ($fixKeys.Count -gt 0 -and -not $unattended) {
        Write-Host ''
        Color '  Continue with these changes? (y/n): ' 'White'
        $go = Read-Host
        if ($go.Trim().ToLower() -notin @('y', 'yes', 's', 'si', 'sí')) {
            Info 'Cancelled. Nothing was changed.'
            Wait-Exit
            return
        }
    }
    $doClose = $fixKeys -contains 'close'
    $doRemove = $fixKeys -contains 'remove'
    $doService = $fixKeys -contains 'service'
    if ($existing) { Dim "Using $arch-bit to match the installed Office."; Write-Host '' }

    if ($unattended) {
        $ver = $opt.Ver; $lang = $opt.Lang; $selected = $opt.Apps
        Info 'Unattended mode: no questions.'
        Write-Log "Unattended: $($ver.Label), $lang, $($selected -join ','), Force=$Force, Silent=$Silent"
    } else {
        Show-Step 1 4 'Which version of Office?'
        $ver = $versions[(Ask-Choice -Options @($versions | ForEach-Object { $_.Label }))]
        Ok $ver.Label

        Show-Step 2 4 'Which language?'
        $langIndex = Ask-Choice -Options @($languages | ForEach-Object { "$($_.Name) ($($_.Code))" }) -Columns 2
        $lang = $languages[$langIndex].Code
        Ok $lang

        Show-Step 3 4 'Which applications?'
        $selected = Ask-Apps -NoPublisher:($ver.C -eq 'PerpetualVL2024')
        foreach ($t in $selected) { Dim "+ $(($appCatalog | Where-Object { $_.Tag -eq $t }).Label)" }
    }

    Write-Host ''
    Show-Box @(
        @('Edition', $ver.Label),
        @('Language', $lang),
        @('Apps', (($selected | ForEach-Object { $t = $_; ($appCatalog | Where-Object { $_.Tag -eq $t }).Label }) -join ', ')),
        @('System', "$arch-bit Windows")
    )
    Dim 'Office is installed only. Activate it with your own license key.'
    Write-Host ''
    if (-not $unattended) { Color '  Press Enter to start, or type n to cancel: ' 'White'; $ans = Read-Host }
    if (-not $unattended -and $ans -and $ans.Trim().ToLower() -in @('n', 'no')) {
        Info 'Cancelled. Nothing was changed.'
        Write-Log 'Cancelled by the user'
        Wait-Exit
        return
    }

    Show-Step 4 4 'Downloading and installing'
    Initialize-Odt
    Ok 'Office Deployment Tool ready'

    # Fixes run only now, after the final confirmation, so cancelling earlier changes nothing.
    if ($doService) {
        try { Set-Service -Name ClickToRunSvc -StartupType Manual; Ok 'Click-to-Run service set to manual start' } catch { Warn "Could not change the Click-to-Run service: $_"; Write-Log "Could not change the Click-to-Run service: $_" }
    }
    if ($doClose) { Info 'Closing Office programs...'; Stop-OfficeProcesses; Ok 'Office programs closed' }
    if ($doRemove) {
        Info 'Removing the existing Office (this can take several minutes)...'
        $rxml = New-RemoveXml
        $rp = Start-Process -FilePath (Join-Path $odtTemp 'setup.exe') -ArgumentList "/configure `"$rxml`"" -Wait -PassThru
        if ($rp.ExitCode -ne 0) { throw "Could not remove the existing Office (exit code $($rp.ExitCode))." }
        Ok 'Existing Office removed'
    }

    $configPath = New-ConfigurationXml -Ver $ver -Lang $lang -Selected $selected -Arch $arch -Silent:$Silent
    if ($Silent) { Info 'Installing Office in the background, with no setup window...' } else { Info 'Installing Office. The Office setup window will show the progress...' }
    Dim 'This can take 10-30 minutes depending on your connection.'
    Write-Log "Running setup.exe /configure $configPath"

    $proc = Start-Process -FilePath (Join-Path $odtTemp 'setup.exe') -ArgumentList "/configure `"$configPath`"" -Wait -PassThru
    if ($proc.ExitCode -ne 0) {
        Fail "Installation failed (exit code $($proc.ExitCode))."
        Dim "Office setup logs: $tempRoot (files named <PC name>-<date>.log)"
        Write-Log "setup.exe failed with exit code $($proc.ExitCode)"
        $global:LASTEXITCODE = 1
    } else {
        Ok 'Office installed successfully.'
        Write-Log 'Office installed successfully'
        $global:LASTEXITCODE = 0
    }
} catch {
    Write-Host ''
    Fail "$($_.Exception.Message)"
    Write-Log "Error: $_"
    Dim "Log file: $logFile"
    $global:LASTEXITCODE = 1
} finally {
    Remove-Temp
    Write-Log '=== Microsoft Office Installer (CLI) finished ==='
}
if (-not $unattended) { Wait-Exit }
}
