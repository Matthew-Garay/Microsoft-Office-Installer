# Microsoft Office Installer - Graphical Edition
# Downloads the official Office Deployment Tool (ODT) from Microsoft and installs
# the selected Office edition. It only installs Office; it does NOT activate it.
#
# Usage:  irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
#    or:  .\install-gui.ps1
#
# Everything runs inside a script block so that nothing leaks into the caller's
# session and no 'exit' closes the user's PowerShell window when run via iex.

& {
$ErrorActionPreference = 'Stop'
$ScriptUrl = 'https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1'

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
} catch {}

# ------------------------------------------------------ elevation + STA ------
# WinForms needs an STA thread; Windows PowerShell 5.1 (powershell.exe) is STA.
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
$isSta   = [Threading.Thread]::CurrentThread.GetApartmentState() -eq 'STA'
if (-not $isAdmin -or -not $isSta) {
    Write-Host ''
    Write-Host '  Opening the installer in an Administrator window...' -ForegroundColor Yellow
    if ($PSCommandPath) {
        $argList = "-NoProfile -STA -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    } else {
        $argList = "-NoProfile -STA -ExecutionPolicy Bypass -Command `"[Net.ServicePointManager]::SecurityProtocol = 'Tls12'; irm '$ScriptUrl' | iex`""
    }
    try {
        Start-Process -FilePath 'powershell.exe' -Verb RunAs -ArgumentList $argList | Out-Null
    } catch {
        Write-Host '  Elevation was cancelled. Nothing was changed.' -ForegroundColor Red
    }
    Write-Host ''
    return
}

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

# Add-Type fails if the type already exists (script run twice in one window).
if (-not ('OfficeDpiHelper' -as [type])) {
    Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public class OfficeDpiHelper {
    [DllImport("user32.dll")]
    public static extern bool SetProcessDPIAware();
    [DllImport("shcore.dll")]
    public static extern int SetProcessDpiAwareness(int a);
}
"@
}
try { [void][OfficeDpiHelper]::SetProcessDpiAwareness(1) } catch { try { [void][OfficeDpiHelper]::SetProcessDPIAware() } catch {} }

if (-not ('OfficeDwmHelper' -as [type])) {
    Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public class OfficeDwmHelper {
    [DllImport("dwmapi.dll")]
    public static extern int DwmSetWindowAttribute(IntPtr hwnd, int attr, ref int value, int size);
}
"@
}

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

$tempRoot    = Get-WorkRoot
$logFile     = Join-Path $tempRoot 'OfficeInstallerGUI_Install.log'
$odtTemp     = Join-Path $tempRoot 'OfficeInstaller_ODT'
$odtExe      = Join-Path $tempRoot 'OfficeInstaller_ODT.exe'
$odtPage     = 'https://www.microsoft.com/en-us/download/details.aspx?id=49117'
$odtFallback = 'https://download.microsoft.com/download/2/7/A/27AF1BE6-DD20-4CB4-B154-EBAB8A7D4A7E/officedeploymenttool_18227-20162.exe'

# Shared mutable state (event handlers write here instead of to loose variables).
$state = @{ OdtReady = $false; Lang = 'en-US'; Updating = $false; Busy = $false; Theme = 'Light'; Reopen = $false; Ver = 0 }

# C = channel, P/V/J = product IDs for Office / Visio / Project.
# Office 2016 has no volume Click-to-Run edition, so the retail C2R product is used.
# Office 2013 is not offered: it needs the retired 2013 ODT and is out of support.
$versions = @(
    @{ Label = 'Office LTSC Professional Plus 2024'; C = 'PerpetualVL2024'; P = 'ProPlus2024Volume'; V = 'VisioPro2024Volume'; J = 'ProjectPro2024Volume' }
    @{ Label = 'Office LTSC Professional Plus 2021'; C = 'PerpetualVL2021'; P = 'ProPlus2021Volume'; V = 'VisioPro2021Volume'; J = 'ProjectPro2021Volume' }
    @{ Label = 'Office Professional Plus 2019';      C = 'PerpetualVL2019'; P = 'ProPlus2019Volume'; V = 'VisioPro2019Volume'; J = 'ProjectPro2019Volume' }
    @{ Label = 'Office Professional Plus 2016';      C = 'Current';         P = 'ProPlusRetail';     V = 'VisioProRetail';     J = 'ProjectProRetail' }
)

$langs = @(
    @{ Code = 'en-US'; Name = 'English';    Flag = 'US' }
    @{ Code = 'es-ES'; Name = 'Spanish';    Flag = 'ES' }
    @{ Code = 'fr-FR'; Name = 'French';     Flag = 'FR' }
    @{ Code = 'de-DE'; Name = 'German';     Flag = 'DE' }
    @{ Code = 'pt-BR'; Name = 'Portuguese'; Flag = 'BR' }
    @{ Code = 'it-IT'; Name = 'Italian';    Flag = 'IT' }
    @{ Code = 'nl-NL'; Name = 'Dutch';      Flag = 'NL' }
    @{ Code = 'pl-PL'; Name = 'Polish';     Flag = 'PL' }
    @{ Code = 'ru-RU'; Name = 'Russian';    Flag = 'RU' }
    @{ Code = 'ja-JP'; Name = 'Japanese';   Flag = 'JP' }
)

# I = tag, D = display name, X = official ODT ExcludeApp ID, C = checked by default.
$apps = @(
    @{ I = 'Word';             D = 'Word';           X = 'Word';       C = $true;  Addon = $false }
    @{ I = 'Excel';            D = 'Excel';          X = 'Excel';      C = $true;  Addon = $false }
    @{ I = 'PowerPoint';       D = 'PowerPoint';     X = 'PowerPoint'; C = $true;  Addon = $false }
    @{ I = 'Outlook';          D = 'Outlook';        X = 'Outlook';    C = $false; Addon = $false }
    @{ I = 'Access';           D = 'Access';         X = 'Access';     C = $false; Addon = $false }
    @{ I = 'Publisher';        D = 'Publisher';      X = 'Publisher';  C = $false; Addon = $false }
    @{ I = 'OneNote';          D = 'OneNote';        X = 'OneNote';    C = $false; Addon = $false }
    @{ I = 'SkypeForBusiness'; D = 'Skype for Bus.'; X = 'Lync';       C = $false; Addon = $false }
    @{ I = 'Project';          D = 'Project';        X = $null;        C = $false; Addon = $true }
    @{ I = 'Visio';            D = 'Visio';          X = $null;        C = $false; Addon = $true }
)
$alwaysExcluded = @('Groove', 'OneDrive', 'Teams')

$rgb = { param([int]$r, [int]$g, [int]$b) [System.Drawing.Color]::FromArgb($r, $g, $b) }

# Same palette as index.html: PowerShell navy header, cool paper, Office orange accent.
$themes = @{
    Light = @{
        Bg = & $rgb 238 241 245; Panel = & $rgb 255 255 255; Head = & $rgb 1 36 86; HeadDim = & $rgb 160 178 208; Badge = & $rgb 22 58 112
        Text = & $rgb 27 35 51; Dim = & $rgb 86 97 118; Accent = & $rgb 216 59 1; AccentH = & $rgb 165 45 0
        Ok = & $rgb 16 124 16; Bad = & $rgb 196 43 28; Warn = & $rgb 157 93 0
        Track = & $rgb 214 221 231; Border = & $rgb 207 214 224; CardBd = & $rgb 207 214 224; CardOn = & $rgb 253 238 231; CardOnBd = & $rgb 216 59 1
    }
    Dark = @{
        Bg = & $rgb 24 28 36; Panel = & $rgb 34 39 50; Head = & $rgb 9 22 48; HeadDim = & $rgb 150 166 196; Badge = & $rgb 28 52 92
        Text = & $rgb 232 236 242; Dim = & $rgb 156 166 184; Accent = & $rgb 216 59 1; AccentH = & $rgb 240 90 40
        Ok = & $rgb 108 203 95; Bad = & $rgb 255 120 106; Warn = & $rgb 236 186 72
        Track = & $rgb 52 59 74; Border = & $rgb 66 75 92; CardBd = & $rgb 66 75 92; CardOn = & $rgb 64 38 28; CardOnBd = & $rgb 240 90 40
    }
}
$th = @{}
function Set-Theme {
    param([string]$Name)
    $state.Theme = $Name
    foreach ($k in $themes[$Name].Keys) { $th[$k] = $themes[$Name][$k] }
}
# Follow the Windows app theme (Settings > Personalization > Colors) on start.
$useLight = Get-ItemPropertyValue -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize' -Name AppsUseLightTheme -ErrorAction SilentlyContinue
Set-Theme $(if ($useLight -eq 0) { 'Dark' } else { 'Light' })

# Dark title bar on Windows 10 20H1+ / 11 (attribute 20); older builds just ignore it.
function Set-TitleBarTheme {
    param($Form)
    $v = [int]($state.Theme -eq 'Dark')
    try { [void][OfficeDwmHelper]::DwmSetWindowAttribute($Form.Handle, 20, [ref]$v, 4) } catch {}
}

# D = front tile, L = back sheet (same colors as assets/icons/*.svg).
$appColors = @{
    Word             = @{ D = & $rgb 24 90 189;  L = & $rgb 65 165 238 }
    Excel            = @{ D = & $rgb 16 124 65;  L = & $rgb 51 196 129 }
    PowerPoint       = @{ D = & $rgb 196 62 28;  L = & $rgb 255 143 107 }
    Outlook          = @{ D = & $rgb 10 100 173; L = & $rgb 40 168 234 }
    Access           = @{ D = & $rgb 164 38 44;  L = & $rgb 232 97 107 }
    Publisher        = @{ D = & $rgb 7 117 104;  L = & $rgb 55 198 208 }
    OneNote          = @{ D = & $rgb 119 25 170; L = & $rgb 202 100 234 }
    SkypeForBusiness = @{ D = & $rgb 0 103 184;  L = & $rgb 0 175 240 }
    Project          = @{ D = & $rgb 49 117 47;  L = & $rgb 77 176 74 }
    Visio            = @{ D = & $rgb 57 85 163;  L = & $rgb 95 140 235 }
}

# ------------------------------------------------------------------ helpers --
function Write-Log {
    param([string]$M, [string]$C = 'Gray')
    try { Add-Content -Path $logFile -Value "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] $M" } catch {}
    Write-Host $M -ForegroundColor $C
}

function Remove-Temp {
    if (Test-Path $odtTemp) { Remove-Item $odtTemp -Recurse -Force -ErrorAction SilentlyContinue }
    if (Test-Path $odtExe)  { Remove-Item $odtExe -Force -ErrorAction SilentlyContinue }
}

# Keeps the window responsive while waiting for background work.
function Wait-UI {
    param([scriptblock]$Until)
    while (-not (& $Until)) {
        [System.Windows.Forms.Application]::DoEvents()
        Start-Sleep -Milliseconds 100
    }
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
        Write-Log "Could not read the ODT download page: $_" 'DarkYellow'
    }
    $urls += $odtFallback
    return @($urls | Select-Object -Unique)
}

function New-RoundedPath {
    param([float]$W, [float]$H, [float]$R, [float]$X = 0, [float]$Y = 0)
    $d = $R * 2
    $path = New-Object System.Drawing.Drawing2D.GraphicsPath
    $path.AddArc($X, $Y, $d, $d, 180, 90)
    $path.AddArc($X + $W - $d, $Y, $d, $d, 270, 90)
    $path.AddArc($X + $W - $d, $Y + $H - $d, $d, $d, 0, 90)
    $path.AddArc($X, $Y + $H - $d, $d, $d, 90, 90)
    $path.CloseFigure()
    return $path
}

# Two-layer app logo: a light "sheet" with an app-specific glyph, and a dark letter tile in front.
# Drawn on a 48-unit grid and scaled, so it matches assets/icons/*.svg at any size.
function New-AppLogo {
    param([string]$Tag, [int]$Size = 34)
    $bmp = New-Object System.Drawing.Bitmap($Size, $Size)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    try {
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
        $g.ScaleTransform([float]($Size / 48), [float]($Size / 48))
        $c = $appColors[$Tag]; if (-not $c) { $c = @{ D = $th.Accent; L = $th.Accent } }

        $fillRound = {
            param([float]$x, [float]$y, [float]$w, [float]$h, [float]$r, $color)
            $p = New-RoundedPath $w $h $r $x $y
            $b = New-Object System.Drawing.SolidBrush($color)
            $g.FillPath($b, $p); $b.Dispose(); $p.Dispose()
        }
        & $fillRound 14 5 30 38 4 $c.L

        $wt = [System.Drawing.Color]::FromArgb(215, 255, 255, 255)
        $wb = New-Object System.Drawing.SolidBrush($wt)
        switch ($Tag) {
            'Word'       { for ($i = 0; $i -lt 6; $i++) { & $fillRound 29 (11 + 5 * $i) (9 + 2 * ($i % 2)) 2.4 1.2 $wt } }
            'Excel'      { foreach ($gx in 29, 35.5) { for ($i = 0; $i -lt 5; $i++) { & $fillRound $gx (10 + 6 * $i) 5 4 0.8 $wt } } }
            'PowerPoint' { $g.FillPie($wb, 29, 11, 12, 12, 0, 270); & $fillRound 29 28 12 2.4 1.2 $wt; & $fillRound 29 33 9 2.4 1.2 $wt }
            'Outlook'    {
                & $fillRound 28.5 16 13 15 1.5 $wt
                $pen = New-Object System.Drawing.Pen($c.D, 1.6); $g.DrawLines($pen, [System.Drawing.PointF[]]@((New-Object System.Drawing.PointF(28.5, 17)), (New-Object System.Drawing.PointF(35, 23)), (New-Object System.Drawing.PointF(41.5, 17)))); $pen.Dispose()
            }
            'Access'     { $g.FillEllipse($wb, 29, 10.4, 12, 5.2); foreach ($ay in 16.5, 23.5, 30.5) { & $fillRound 29 $ay 12 5 1 $wt } }
            'Publisher'  { & $fillRound 29 10 12 9 1 $wt; & $fillRound 29 22 5.5 14 1 $wt; & $fillRound 36 22 5 6 1 $wt; & $fillRound 36 30 5 6 1 $wt }
            'OneNote'    {
                & $fillRound 38 9 4 7 1 $wt
                & $fillRound 38 18 4 7 1 ([System.Drawing.Color]::FromArgb(140, 255, 255, 255))
                & $fillRound 38 27 4 7 1 ([System.Drawing.Color]::FromArgb(90, 255, 255, 255))
                & $fillRound 29 13 7 2.2 1.1 $wt; & $fillRound 29 18 7 2.2 1.1 $wt
            }
            'SkypeForBusiness' {
                & $fillRound 29 11 13 14 3 $wt
                $g.FillPolygon($wb, [System.Drawing.PointF[]]@((New-Object System.Drawing.PointF(31, 24)), (New-Object System.Drawing.PointF(35, 24)), (New-Object System.Drawing.PointF(31, 29))))
                $db = New-Object System.Drawing.SolidBrush($c.D)
                foreach ($dx in 32.5, 35.5, 38.5) { $g.FillEllipse($db, $dx - 1.2, 16.8, 2.4, 2.4) }
                $db.Dispose()
            }
            'Project'    { & $fillRound 29 11 7 4 1 $wt; & $fillRound 32 18 8 4 1 $wt; & $fillRound 30 25 6 4 1 $wt; & $fillRound 34 32 7.5 4 1 $wt }
            'Visio'      {
                & $fillRound 29 10 7 7 1 $wt; $g.FillEllipse($wb, 35, 22, 7, 7)
                $g.FillPolygon($wb, [System.Drawing.PointF[]]@((New-Object System.Drawing.PointF(30, 36)), (New-Object System.Drawing.PointF(33.5, 30)), (New-Object System.Drawing.PointF(37, 36))))
                $pen = New-Object System.Drawing.Pen($wt, 1.2); $g.DrawLines($pen, [System.Drawing.PointF[]]@((New-Object System.Drawing.PointF(32.5, 17)), (New-Object System.Drawing.PointF(32.5, 24.5)), (New-Object System.Drawing.PointF(35, 24.5)))); $pen.Dispose()
            }
        }
        $wb.Dispose()

        & $fillRound 4 13 23 22 3 $c.D
        $letter = $Tag.Substring(0, 1)
        if ($Tag -eq 'OneNote') { $letter = 'N' }
        if ($Tag -eq 'Excel') { $letter = 'X' }
        $font = New-Object System.Drawing.Font('Segoe UI', [float]15, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
        $sf = New-Object System.Drawing.StringFormat
        $sf.Alignment = 'Center'; $sf.LineAlignment = 'Center'
        $tb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
        $g.DrawString($letter, $font, $tb, (New-Object System.Drawing.RectangleF(4, 13.5, 23, 22)), $sf)
        $tb.Dispose(); $font.Dispose(); $sf.Dispose()
    } finally { $g.Dispose() }
    return $bmp
}

# Project mark (same as assets/icons/installer.svg): orange tile, arrow landing in a tray.
function New-InstallerMark {
    param([int]$Size = 50)
    $bmp = New-Object System.Drawing.Bitmap($Size, $Size)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    try {
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $g.ScaleTransform([float]($Size / 48), [float]($Size / 48))
        $p = New-RoundedPath 44 44 10 2 2
        $b = New-Object System.Drawing.SolidBrush($th.Accent); $g.FillPath($b, $p); $b.Dispose(); $p.Dispose()
        $pen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 4)
        $pen.StartCap = 'Round'; $pen.EndCap = 'Round'; $pen.LineJoin = 'Round'
        $pt = { param([float]$x, [float]$y) New-Object System.Drawing.PointF($x, $y) }
        $g.DrawLine($pen, (& $pt 24 10), (& $pt 24 27))
        $g.DrawLines($pen, [System.Drawing.PointF[]]@((& $pt 16.5 19.5), (& $pt 24 27), (& $pt 31.5 19.5)))
        $g.DrawLines($pen, [System.Drawing.PointF[]]@((& $pt 12 29), (& $pt 12 34), (& $pt 15 37), (& $pt 33 37), (& $pt 36 34), (& $pt 36 29)))
        $pen.Dispose()
    } finally { $g.Dispose() }
    return $bmp
}

function New-FlagImage {
    param([string]$Code, [int]$W = 32, [int]$H = 22)
    $bmp = New-Object System.Drawing.Bitmap($W, $H)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    try {
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $path = New-RoundedPath $W $H 4
        $g.SetClip($path)
        $fill = {
            param([float]$x, [float]$y, [float]$w, [float]$h, [int]$r, [int]$gg, [int]$b)
            $br = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($r, $gg, $b))
            $g.FillRectangle($br, $x, $y, $w, $h); $br.Dispose()
        }
        switch ($Code) {
            'US' {
                & $fill 0 0 $W $H 178 34 52
                for ($i = 0; $i -lt 7; $i++) { & $fill 0 ($i * $H / 13 * 2) $W ($H / 13) 255 255 255 }
                & $fill 0 0 ($W * 0.42) ($H * 7 / 13) 60 59 110
            }
            'ES' {
                & $fill 0 0 $W $H 170 21 27
                & $fill 0 ($H * 0.25) $W ($H * 0.5) 252 209 22
            }
            'FR' { & $fill 0 0 ($W / 3) $H 0 85 164; & $fill ($W / 3) 0 ($W / 3) $H 255 255 255; & $fill (2 * $W / 3) 0 ($W / 3 + 1) $H 239 65 53 }
            'DE' { & $fill 0 0 $W ($H / 3) 0 0 0; & $fill 0 ($H / 3) $W ($H / 3) 221 0 0; & $fill 0 (2 * $H / 3) $W ($H / 3 + 1) 255 206 0 }
            'BR' {
                & $fill 0 0 $W $H 0 156 59
                $pts = [System.Drawing.PointF[]]@(
                    (New-Object System.Drawing.PointF(($W / 2), 2)),
                    (New-Object System.Drawing.PointF(($W - 2), ($H / 2))),
                    (New-Object System.Drawing.PointF(($W / 2), ($H - 2))),
                    (New-Object System.Drawing.PointF(2, ($H / 2)))
                )
                $yb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 223, 0))
                $g.FillPolygon($yb, $pts); $yb.Dispose()
                $bb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(0, 39, 118))
                $g.FillEllipse($bb, [float]($W * 0.32), [float]($H * 0.22), [float]($W * 0.36), [float]($H * 0.56)); $bb.Dispose()
            }
            'IT' { & $fill 0 0 ($W / 3) $H 0 146 70; & $fill ($W / 3) 0 ($W / 3) $H 255 255 255; & $fill (2 * $W / 3) 0 ($W / 3 + 1) $H 206 43 55 }
            'NL' { & $fill 0 0 $W ($H / 3) 174 28 40; & $fill 0 ($H / 3) $W ($H / 3) 255 255 255; & $fill 0 (2 * $H / 3) $W ($H / 3 + 1) 33 70 135 }
            'PL' { & $fill 0 0 $W ($H / 2) 255 255 255; & $fill 0 ($H / 2) $W ($H / 2) 220 20 60 }
            'RU' { & $fill 0 0 $W ($H / 3) 255 255 255; & $fill 0 ($H / 3) $W ($H / 3) 0 57 166; & $fill 0 (2 * $H / 3) $W ($H / 3 + 1) 213 43 30 }
            'JP' {
                & $fill 0 0 $W $H 255 255 255
                $rb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(188, 0, 45))
                $g.FillEllipse($rb, [float]($W * 0.32), [float]($H * 0.2), [float]($W * 0.36), [float]($H * 0.6)); $rb.Dispose()
            }
            default { & $fill 0 0 $W $H 120 130 140 }
        }
        $g.ResetClip()
        $pen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(140, 150, 160))
        $g.DrawPath($pen, $path); $pen.Dispose(); $path.Dispose()
    } finally { $g.Dispose() }
    return $bmp
}

function New-Label {
    param($Parent, [int]$X, [int]$Y, [int]$W, [int]$H, [string]$Text, [float]$Size = 9, [string]$Style = 'Regular', $Color = $th.Text)
    $l = New-Object System.Windows.Forms.Label
    $l.Text = $Text
    $l.Location = New-Object System.Drawing.Point($X, $Y)
    $l.Size = New-Object System.Drawing.Size($W, $H)
    $l.Font = New-Object System.Drawing.Font('Segoe UI', $Size, [System.Drawing.FontStyle]$Style)
    $l.ForeColor = $Color
    $l.BackColor = [System.Drawing.Color]::Transparent
    $Parent.Controls.Add($l)
    return $l
}

# ------------------------------------------------------- preparation dialog --
function Show-PrepDialog {
    $f = New-Object System.Windows.Forms.Form
    $f.AutoScaleMode = 'Dpi'
    $f.Text = 'Microsoft Office Installer - Preparation'
    $f.ClientSize = New-Object System.Drawing.Size(460, 150)
    $f.FormBorderStyle = 'FixedDialog'
    $f.ControlBox = $false
    $f.StartPosition = 'CenterScreen'
    $f.BackColor = $th.Bg
    $f.TopMost = $true
    $f.Font = New-Object System.Drawing.Font('Segoe UI', 9)

    [void](New-Label $f 24 24 410 24 "$([char]0x25B8) Preparing Office Deployment Tool..." 10 'Bold')
    $status = New-Label $f 24 54 410 20 'Starting...' 9 'Regular' $th.Dim
    $pb = New-Object System.Windows.Forms.ProgressBar
    $pb.Location = New-Object System.Drawing.Point(24, 88)
    $pb.Size = New-Object System.Drawing.Size(410, 22)
    $pb.Style = 'Marquee'
    $f.Controls.Add($pb)

    Set-TitleBarTheme $f
    $f.Show()
    $setStatus = { param($t) $status.Text = $t; [System.Windows.Forms.Application]::DoEvents() }

    try {
        & $setStatus 'Cleaning up previous files...'
        Remove-Temp
        New-Item -ItemType Directory -Path $odtTemp -Force | Out-Null

        & $setStatus 'Looking up the latest Office Deployment Tool...'
        $urls = Get-OdtUrls
        $ok = $false
        foreach ($u in $urls) {
            & $setStatus 'Downloading from download.microsoft.com...'
            Write-Log "Downloading ODT from $u"
            $wc = New-Object System.Net.WebClient
            $task = $wc.DownloadFileTaskAsync($u, $odtExe)
            Wait-UI { $task.IsCompleted }
            $wc.Dispose()
            if (-not $task.IsFaulted -and -not $task.IsCanceled) { $ok = $true; break }
            Write-Log "Source failed: $u ($($task.Exception.InnerException.Message))" 'DarkYellow'
        }
        if (-not $ok) { throw 'Could not download the Office Deployment Tool. Check your internet connection.' }

        & $setStatus 'Verifying digital signature...'
        $sig = Get-AuthenticodeSignature -FilePath $odtExe
        if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'O=Microsoft Corporation') {
            throw "The downloaded file is not signed by Microsoft (signature: $($sig.Status))."
        }

        & $setStatus 'Extracting Office Deployment Tool...'
        $p = Start-Process -FilePath $odtExe -ArgumentList "/quiet /extract:`"$odtTemp`"" -PassThru
        $null = $p.Handle   # caches the handle so ExitCode is available later
        Wait-UI { $p.HasExited }
        if ($p.ExitCode -ne 0) { throw "Extraction failed (exit code $($p.ExitCode))." }
        if (-not (Test-Path (Join-Path $odtTemp 'setup.exe'))) { throw 'setup.exe not found after extraction.' }

        $state.OdtReady = $true
        Write-Log 'ODT ready' 'Green'
    } catch {
        Write-Log "Prep error: $_" 'Red'
        $f.TopMost = $false
        [void][System.Windows.Forms.MessageBox]::Show("Failed to prepare the Office Deployment Tool.`n`n$($_.Exception.Message)", 'Microsoft Office Installer - Error', 'OK', 'Error')
    } finally {
        $f.Close(); $f.Dispose()
    }
}

# ---------------------------------------------------------------- main form --
function Show-MainForm {
    $M = 24; $FW = 920; $GW = $FW - 2 * $M; $fnt = 'Segoe UI'

    $existing = Get-ExistingOffice
    $arch = if ([Environment]::Is64BitOperatingSystem) { '64' } else { '32' }
    if ($existing -and $existing.Platform -eq 'x86') { $arch = '32' }

    $f = New-Object System.Windows.Forms.Form
    $f.AutoScaleMode = 'Dpi'
    $f.Text = 'Microsoft Office Installer'
    $f.ClientSize = New-Object System.Drawing.Size($FW, 700)
    if ($state.Loc) { $f.StartPosition = 'Manual'; $f.Location = $state.Loc } else { $f.StartPosition = 'CenterScreen' }
    $f.FormBorderStyle = 'FixedSingle'
    $f.MaximizeBox = $false
    $f.BackColor = $th.Bg
    $f.Font = New-Object System.Drawing.Font($fnt, 9)

    # Header
    $hd = New-Object System.Windows.Forms.Panel
    $hd.Location = New-Object System.Drawing.Point(0, 0)
    $hd.Size = New-Object System.Drawing.Size($FW, 92)
    $hd.BackColor = $th.Head
    $f.Controls.Add($hd)

    $logo = New-Object System.Windows.Forms.PictureBox
    $logo.Image = New-InstallerMark 52
    $logo.Location = New-Object System.Drawing.Point($M, 20)
    $logo.Size = New-Object System.Drawing.Size(52, 52)
    $hd.Controls.Add($logo)

    [void](New-Label $hd ($M + 66) 16 560 34 'Microsoft Office Installer' 17 'Bold' ([System.Drawing.Color]::White))
    [void](New-Label $hd ($M + 68) 52 640 20 'Office LTSC and Professional Plus, straight from Microsoft. Installs only; no activation.' 9 'Regular' $th.HeadDim)
    $badge = New-Label $hd ($FW - $M - 124) 16 124 26 "Windows $arch-bit" 8.5 'Bold' ([System.Drawing.Color]::White)
    $badge.TextAlign = 'MiddleCenter'; $badge.BackColor = $th.Badge

    # Theme switch: rebuilds the window in the other palette, keeping every choice.
    $bt = New-Object System.Windows.Forms.Button
    $bt.Text = if ($state.Theme -eq 'Dark') { "$([char]0x2600)  Light theme" } else { "$([char]0x263E)  Dark theme" }
    $bt.Location = New-Object System.Drawing.Point(($FW - $M - 124), 50)
    $bt.Size = New-Object System.Drawing.Size(124, 26)
    $bt.Font = New-Object System.Drawing.Font($fnt, 8.5)
    $bt.FlatStyle = 'Flat'
    $bt.FlatAppearance.BorderColor = $th.HeadDim
    $bt.FlatAppearance.MouseOverBackColor = $th.Badge
    $bt.BackColor = $th.Head
    $bt.ForeColor = [System.Drawing.Color]::White
    $bt.Cursor = 'Hand'
    $hd.Controls.Add($bt)

    # Strip of app colors under the header: one segment per app, in list order.
    $bar = New-Object System.Windows.Forms.Panel
    $bar.Location = New-Object System.Drawing.Point(0, 92)
    $bar.Size = New-Object System.Drawing.Size($FW, 4)
    $f.Controls.Add($bar)
    $segW = [Math]::Ceiling($FW / $apps.Count)
    for ($i = 0; $i -lt $apps.Count; $i++) {
        $seg = New-Object System.Windows.Forms.Panel
        $seg.Location = New-Object System.Drawing.Point(($i * $segW), 0)
        $seg.Size = New-Object System.Drawing.Size($segW, 4)
        $seg.BackColor = $appColors[$apps[$i].I].D
        $bar.Controls.Add($seg)
    }

    # Numbered step header: the three choices really are a sequence.
    function New-StepTitle {
        param([int]$Y, [string]$Num, [string]$Text)
        $n = New-Label $f $M $Y 22 22 $Num 9 'Bold' ([System.Drawing.Color]::White)
        $n.BackColor = $th.Accent; $n.TextAlign = 'MiddleCenter'
        [void](New-Label $f ($M + 30) ($Y + 1) 600 22 $Text 10.5 'Bold' $th.Text)
    }

    $y = 112
    if ($existing) {
        $warn = New-Label $f $M $y $GW 18 $(if ($state.RemoveExisting) { "!  Office is installed ($($existing.Products)). It will be removed when you click Install Office." } else { "!  Office is already installed ($($existing.Products))." }) 9 'Bold' $th.Warn
        $y += 24
    }

    # 1. Version
    New-StepTitle $y '1' 'Choose the version'
    $y += 28
    # One button per version (a themed DropDownList keeps the system border and arrow in dark mode).
    $vp = New-Object System.Windows.Forms.Panel
    $vp.Location = New-Object System.Drawing.Point($M, $y)
    $vp.Size = New-Object System.Drawing.Size($GW, 60)
    $vp.BackColor = $th.Panel
    $f.Controls.Add($vp)
    $vCols = $versions.Count; $vGap = 10; $vPad = 12
    $vBw = [Math]::Floor(($GW - 2 * $vPad - ($vCols - 1) * $vGap) / $vCols)
    $verButtons = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $vCols; $i++) {
        $b = New-Object System.Windows.Forms.Button
        $b.Tag = $i
        $b.Text = "$($versions[$i].Label -replace 'Professional Plus ', '')`nProfessional Plus"
        $b.Location = New-Object System.Drawing.Point(($vPad + $i * ($vBw + $vGap)), 8)
        $b.Size = New-Object System.Drawing.Size($vBw, 44)
        $b.FlatStyle = 'Flat'
        $b.FlatAppearance.BorderSize = 1
        $b.Cursor = 'Hand'
        $b.Add_Click({ $state.Ver = [int]$this.Tag; Paint-VerButtons; Update-Summary })
        $vp.Controls.Add($b)
        [void]$verButtons.Add($b)
    }
    $vFont   = New-Object System.Drawing.Font($fnt, 9)
    $vFontOn = New-Object System.Drawing.Font($fnt, 9, [System.Drawing.FontStyle]::Bold)
    function Paint-VerButtons {
        foreach ($b in $verButtons) {
            $on = ([int]$b.Tag -eq $state.Ver)
            $b.BackColor = if ($on) { $th.CardOn } else { $th.Panel }
            $b.ForeColor = if ($on) { $th.Text } else { $th.Dim }
            $b.FlatAppearance.BorderColor = if ($on) { $th.CardOnBd } else { $th.CardBd }
            $b.Font = if ($on) { $vFontOn } else { $vFont }
        }
    }
    Paint-VerButtons
    $y += 60 + 20

    # 2. Language
    New-StepTitle $y '2' 'Choose the language'
    $y += 28
    $langPanel = New-Object System.Windows.Forms.Panel
    $langPanel.Location = New-Object System.Drawing.Point($M, $y)
    $langPanel.Size = New-Object System.Drawing.Size($GW, 80)
    $langPanel.BackColor = $th.Panel
    $f.Controls.Add($langPanel)

    $lCols = 5; $lGap = 10; $lPad = 12; $lBh = 30
    $lBw = [Math]::Floor(($GW - 2 * $lPad - ($lCols - 1) * $lGap) / $lCols)
    $langButtons = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $langs.Count; $i++) {
        $lg = $langs[$i]; $col = $i % $lCols; $row = [Math]::Floor($i / $lCols)
        $b = New-Object System.Windows.Forms.Button
        $b.Tag = $lg.Code
        $b.Text = "  $($lg.Name)"
        $b.TextAlign = 'MiddleLeft'
        $b.Image = New-FlagImage $lg.Flag
        $b.ImageAlign = 'MiddleLeft'
        $b.TextImageRelation = 'ImageBeforeText'
        $b.Location = New-Object System.Drawing.Point(($lPad + $col * ($lBw + $lGap)), (8 + $row * ($lBh + 6)))
        $b.Size = New-Object System.Drawing.Size($lBw, $lBh)
        $b.FlatStyle = 'Flat'
        $b.FlatAppearance.BorderSize = 1
        $b.Cursor = 'Hand'
        $b.Add_Click({ $state.Lang = [string]$this.Tag; Paint-LangButtons; Update-Summary })
        $langPanel.Controls.Add($b)
        [void]$langButtons.Add($b)
    }
    $fontNormal = New-Object System.Drawing.Font($fnt, 8.5)
    $fontBold   = New-Object System.Drawing.Font($fnt, 8.5, [System.Drawing.FontStyle]::Bold)
    function Paint-LangButtons {
        foreach ($b in $langButtons) {
            $on = ([string]$b.Tag -eq $state.Lang)
            $b.BackColor = if ($on) { $th.CardOn } else { $th.Panel }
            $b.ForeColor = if ($on) { $th.Text } else { $th.Dim }
            $b.FlatAppearance.BorderColor = if ($on) { $th.CardOnBd } else { $th.CardBd }
            $b.Font = if ($on) { $fontBold } else { $fontNormal }
        }
    }
    Paint-LangButtons
    $y += 80 + 20

    # 3. Applications
    New-StepTitle $y '3' 'Choose the applications'
    $y += 28
    $ap = New-Object System.Windows.Forms.Panel
    $ap.Location = New-Object System.Drawing.Point($M, $y)
    $ap.Size = New-Object System.Drawing.Size($GW, 174)
    $ap.BackColor = $th.Panel
    $f.Controls.Add($ap)

    $csa = New-Object System.Windows.Forms.CheckBox
    $csa.Text = 'Select all applications'
    $csa.Location = New-Object System.Drawing.Point(12, 8)
    $csa.Size = New-Object System.Drawing.Size(200, 20)
    $csa.Font = $fontBold
    $csa.BackColor = [System.Drawing.Color]::Transparent
    $csa.ForeColor = $th.Text
    $ap.Controls.Add($csa)

    $pd = 12; $gap = 10; $cols = 5; $cardH = 62
    $spc = [Math]::Floor(($GW - 2 * $pd - ($cols - 1) * $gap) / $cols) + $gap
    $bw = $spc - $gap
    $checks = New-Object System.Collections.ArrayList
    $cards = @{}

    for ($i = 0; $i -lt $apps.Count; $i++) {
        $a = $apps[$i]; $col = $i % $cols; $row = [Math]::Floor($i / $cols)
        $card = New-Object System.Windows.Forms.Panel
        $card.Tag = $a.I
        $card.Location = New-Object System.Drawing.Point(($pd + $col * $spc), (34 + $row * ($cardH + 8)))
        $card.Size = New-Object System.Drawing.Size($bw, $cardH)
        $card.Cursor = 'Hand'
        # Border in the app's own color when selected, grey otherwise.
        $card.Add_Paint({
            param($s, $e)
            $on = $cards[[string]$s.Tag].Check.Checked
            $col = if ($on) { $appColors[[string]$s.Tag].D } else { $th.CardBd }
            $pen = New-Object System.Drawing.Pen($col, $(if ($on) { 2 } else { 1 }))
            $e.Graphics.DrawRectangle($pen, 0, 0, $s.ClientSize.Width - 1, $s.ClientSize.Height - 1)
            $pen.Dispose()
        })
        $ap.Controls.Add($card)

        $strip = New-Object System.Windows.Forms.Panel
        $strip.Location = New-Object System.Drawing.Point(0, 0)
        $strip.Size = New-Object System.Drawing.Size(5, $cardH)
        $strip.BackColor = $appColors[$a.I].D
        $card.Controls.Add($strip)

        $pic = New-Object System.Windows.Forms.PictureBox
        $pic.Image = New-AppLogo $a.I 38
        $pic.Location = New-Object System.Drawing.Point(11, 12)
        $pic.Size = New-Object System.Drawing.Size(38, 38)
        $pic.Tag = $a.I
        $card.Controls.Add($pic)

        $lbl = New-Label $card 53 9 ($bw - 55) 20 $a.D 8.5 'Bold'
        $lbl.Tag = $a.I

        $c = New-Object System.Windows.Forms.CheckBox
        $c.Tag = $a.I
        $c.Location = New-Object System.Drawing.Point(54, 32)
        $c.Size = New-Object System.Drawing.Size(20, 20)
        $c.Checked = if ($state.ContainsKey('Picked')) { $state.Picked -contains $a.I } else { $a.C }
        $c.BackColor = [System.Drawing.Color]::Transparent
        $card.Controls.Add($c)
        [void]$checks.Add($c)
        $cards[$a.I] = @{ Check = $c; Card = $card; Strip = $strip }

        $toggle = { $chk = $cards[[string]$this.Tag].Check; $chk.Checked = -not $chk.Checked }
        $strip.Tag = $a.I; $strip.Cursor = 'Hand'
        $card.Add_Click($toggle); $pic.Add_Click($toggle); $lbl.Add_Click($toggle); $strip.Add_Click($toggle)
        $c.Add_CheckedChanged({
            if (-not $state.Updating) {
                $all = $true; foreach ($x in $checks) { if (-not $x.Checked) { $all = $false; break } }
                $state.Updating = $true; $csa.Checked = $all; $state.Updating = $false
            }
            Paint-Cards; Update-Summary
        })
    }
    function Paint-Cards {
        foreach ($k in $cards.Keys) {
            $on = $cards[$k].Check.Checked
            $cards[$k].Card.BackColor = if ($on) { $th.Panel } else { $th.Bg }
            $cards[$k].Strip.Visible = $on
            $cards[$k].Card.Invalidate()
        }
    }
    $csa.Add_CheckedChanged({
        if ($state.Updating) { return }
        $state.Updating = $true
        foreach ($x in $checks) { $x.Checked = $csa.Checked }
        $state.Updating = $false
        Paint-Cards; Update-Summary
    })
    $state.Updating = $true
    $csa.Checked = @($checks | Where-Object { -not $_.Checked }).Count -eq 0
    $state.Updating = $false
    Paint-Cards
    $y += 174 + 18

    # Summary
    $sum = New-Object System.Windows.Forms.Panel
    $sum.Location = New-Object System.Drawing.Point($M, $y)
    $sum.Size = New-Object System.Drawing.Size($GW, 76)
    $sum.BackColor = $th.Panel
    $sum.Add_Paint({
        param($s, $e)
        $pen = New-Object System.Drawing.Pen($th.Border)
        $e.Graphics.DrawRectangle($pen, 0, 0, $s.ClientSize.Width - 1, $s.ClientSize.Height - 1)
        $pen.Dispose()
    })
    $f.Controls.Add($sum)
    function Add-SummaryField {
        param([int]$X, [int]$Y, [string]$Caption)
        [void](New-Label $sum $X $Y 410 14 $Caption 7.5 'Bold' $th.Dim)
        $v = New-Label $sum $X ($Y + 14) 410 18 '' 9
        $v.AutoEllipsis = $true
        return $v
    }
    $sumEd   = Add-SummaryField 14 8 'EDITION'
    $sumLang = Add-SummaryField 14 40 'LANGUAGE'
    $sumArch = Add-SummaryField 440 8 'ARCHITECTURE'
    $sumApps = Add-SummaryField 440 40 'APPLICATIONS'
    $y += 86

    # Status + progress
    $sb = New-Label $f $M $y $GW 18 'Ready to install' 9 'Regular' $th.Dim
    $y += 22
    $track = New-Object System.Windows.Forms.Panel
    $track.Location = New-Object System.Drawing.Point($M, $y)
    $track.Size = New-Object System.Drawing.Size($GW, 6)
    $track.BackColor = $th.Track
    $f.Controls.Add($track)
    $fill = New-Object System.Windows.Forms.Panel
    $fill.Location = New-Object System.Drawing.Point(0, 0)
    $fill.Size = New-Object System.Drawing.Size(0, 6)
    $fill.BackColor = $th.Accent
    $track.Controls.Add($fill)

    function Set-Progress {
        param([int]$Pct, [string]$Text, [string]$State = 'run')
        $Pct = [Math]::Max(0, [Math]::Min(100, $Pct))
        $fill.Width = [int][Math]::Floor($GW * $Pct / 100)
        $sb.Text = $Text
        switch ($State) {
            'ok'    { $fill.BackColor = $th.Ok;     $sb.ForeColor = $th.Ok }
            'bad'   { $fill.BackColor = $th.Bad;    $sb.ForeColor = $th.Bad }
            'warn'  { $fill.BackColor = $th.Warn;   $sb.ForeColor = $th.Warn }
            'idle'  { $fill.BackColor = $th.Accent; $sb.ForeColor = $th.Dim }
            default { $fill.BackColor = $th.Accent; $sb.ForeColor = $th.Text }
        }
        [System.Windows.Forms.Application]::DoEvents()
    }

    function Get-SelectedTags { @($checks | Where-Object { $_.Checked } | ForEach-Object { [string]$_.Tag }) }

    function Update-Summary {
        $sumEd.Text = $versions[$state.Ver].Label
        $sumLang.Text = "$(($langs | Where-Object { $_.Code -eq $state.Lang }).Name) ($($state.Lang))"
        $sumArch.Text = "$arch-bit"
        $picked = Get-SelectedTags
        if ($picked.Count -eq 0) {
            $sumApps.Text = 'Nothing selected'
            $sumApps.ForeColor = $th.Warn
        } else {
            $sumApps.Text = (@($picked | ForEach-Object { $t = $_; ($apps | Where-Object { $_.I -eq $t }).D }) -join ', ')
            $sumApps.ForeColor = $th.Text
        }
    }
    Update-Summary
    $y += 24

    # Buttons
    $biW = 200; $bcW = 140; $btnGap = 14
    $btnStart = [Math]::Floor(($FW - $biW - $bcW - $btnGap) / 2)
    $bi = New-Object System.Windows.Forms.Button
    $bi.Text = "$([char]0x25B6)  Install Office"
    $bi.Location = New-Object System.Drawing.Point($btnStart, $y)
    $bi.Size = New-Object System.Drawing.Size($biW, 40)
    $bi.Font = New-Object System.Drawing.Font($fnt, 9.5, [System.Drawing.FontStyle]::Bold)
    $bi.FlatStyle = 'Flat'
    $bi.FlatAppearance.BorderSize = 0
    $bi.FlatAppearance.MouseOverBackColor = $th.AccentH
    $bi.BackColor = $th.Accent
    $bi.ForeColor = [System.Drawing.Color]::White
    $bi.Cursor = 'Hand'
    $f.Controls.Add($bi)

    $bc = New-Object System.Windows.Forms.Button
    $bc.Text = "$([char]0x2715)  Close"
    $bc.Location = New-Object System.Drawing.Point(($btnStart + $biW + $btnGap), $y)
    $bc.Size = New-Object System.Drawing.Size($bcW, 40)
    $bc.Font = New-Object System.Drawing.Font($fnt, 9.5)
    $bc.FlatStyle = 'Flat'
    $bc.FlatAppearance.BorderColor = $th.Border
    $bc.FlatAppearance.MouseOverBackColor = $th.Track
    $bc.BackColor = $th.Panel
    $bc.ForeColor = $th.Dim
    $bc.Cursor = 'Hand'
    $f.Controls.Add($bc)

    $by = New-Label $f $M ($y + 50) $GW 18 "Microsoft Office Installer  $([char]0x00B7)  by Matthew Garay" 8.5 'Regular' $th.Dim
    $by.TextAlign = 'MiddleCenter'
    $f.ClientSize = New-Object System.Drawing.Size($FW, ($y + 80))

    $bc.Add_Click({ $f.Close() })
    $bt.Add_Click({
        $state.Picked = Get-SelectedTags
        $state.Loc = $f.Location
        Set-Theme $(if ($state.Theme -eq 'Dark') { 'Light' } else { 'Dark' })
        $state.Reopen = $true
        $f.Close()
    })
    $f.Add_FormClosing({
        param($s, $e)
        if ($state.Busy) {
            $e.Cancel = $true
            [void][System.Windows.Forms.MessageBox]::Show('Office is being installed. Please wait until it finishes.', 'Microsoft Office Installer', 'OK', 'Information')
        }
    })

    $bi.Add_Click({
        $ver = $versions[$state.Ver]
        $lang = $state.Lang
        $sel = Get-SelectedTags

        if ($sel.Count -eq 0) {
            Set-Progress 0 'Nothing selected. Pick at least one application.' 'warn'
            [void][System.Windows.Forms.MessageBox]::Show('Select at least one application before installing.', 'Microsoft Office Installer', 'OK', 'Warning')
            return
        }

        $note = ''
        if ($ver.C -eq 'PerpetualVL2024' -and $sel -contains 'Publisher') { $note = "`n`nNote: Publisher is not part of Office LTSC 2024 and will be skipped." }
        $ask = "About to install:`n`n  Edition  : $($ver.Label)`n  Language : $lang`n  System   : $arch-bit`n  Apps     : $($sel -join ', ')$note`n`nOffice will be installed without activation. Continue?"
        if ([System.Windows.Forms.MessageBox]::Show($ask, 'Microsoft Office Installer - Confirm', 'YesNo', 'Question') -ne 'Yes') {
            Set-Progress 0 'Cancelled. Nothing was changed.' 'idle'
            return
        }

        $state.Busy = $true
        $bi.Enabled = $false; $bc.Enabled = $false; $bt.Enabled = $false; $vp.Enabled = $false; $langPanel.Enabled = $false; $ap.Enabled = $false
        try {
            if ($state.FixService) {
                try { Set-Service -Name ClickToRunSvc -StartupType Manual; Write-Log 'Click-to-Run service set to manual start' } catch { Write-Log "Could not change the Click-to-Run service: $_" 'DarkYellow' }
                $state.FixService = $false
            }
            if ($state.CloseOffice) {
                Set-Progress 10 'Closing Office programs...'
                Stop-OfficeProcesses
                $state.CloseOffice = $false
            }
            if ($state.RemoveExisting) {
                Set-Progress 12 'Removing the existing Office (this can take several minutes)...'
                $rxml = New-RemoveXml
                $rp = Start-Process -FilePath (Join-Path $odtTemp 'setup.exe') -ArgumentList "/configure `"$rxml`"" -PassThru
                $null = $rp.Handle
                Wait-UI { $rp.HasExited }
                if ($rp.ExitCode -ne 0) { throw "Could not remove the existing Office (exit code $($rp.ExitCode))." }
                $state.RemoveExisting = $false
                Write-Log 'Existing Office removed'
            }
            Set-Progress 15 'Generating configuration...'
            $x = New-Object System.Text.StringBuilder
            [void]$x.AppendLine('<Configuration>')
            [void]$x.AppendLine("  <Add OfficeClientEdition=`"$arch`" Channel=`"$($ver.C)`">")
            $baseSel = @($apps | Where-Object { -not $_.Addon -and $sel -contains $_.I })
            if ($baseSel.Count -gt 0) {
                [void]$x.AppendLine("    <Product ID=`"$($ver.P)`">")
                [void]$x.AppendLine("      <Language ID=`"$lang`" />")
                foreach ($a in $apps) { if (-not $a.Addon -and $sel -notcontains $a.I) { [void]$x.AppendLine("      <ExcludeApp ID=`"$($a.X)`" />") } }
                foreach ($ex in $alwaysExcluded) { [void]$x.AppendLine("      <ExcludeApp ID=`"$ex`" />") }
                [void]$x.AppendLine('    </Product>')
            }
            if ($sel -contains 'Project') { [void]$x.AppendLine("    <Product ID=`"$($ver.J)`"><Language ID=`"$lang`" /></Product>") }
            if ($sel -contains 'Visio')   { [void]$x.AppendLine("    <Product ID=`"$($ver.V)`"><Language ID=`"$lang`" /></Product>") }
            [void]$x.AppendLine('  </Add>')
            [void]$x.AppendLine('  <Display Level="Full" AcceptEULA="TRUE" />')
            [void]$x.AppendLine('</Configuration>')
            $cp = Join-Path $odtTemp 'configuration.xml'
            Set-Content -Path $cp -Value $x.ToString() -Encoding UTF8
            Write-Log "Configuration written to $cp"

            Set-Progress 40 'Downloading and installing Office (this can take 10-30 minutes)...'
            Write-Log "Running setup.exe /configure $cp"
            $proc = Start-Process -FilePath (Join-Path $odtTemp 'setup.exe') -ArgumentList "/configure `"$cp`"" -PassThru
            $null = $proc.Handle
            Wait-UI { $proc.HasExited }

            if ($proc.ExitCode -eq 0) {
                Set-Progress 100 'Done. Office installed successfully.' 'ok'
                Write-Log 'Office installed successfully' 'Green'
                [void][System.Windows.Forms.MessageBox]::Show('Office installed successfully.', 'Microsoft Office Installer - Success', 'OK', 'Information')
            } else {
                Set-Progress 100 "Installation failed (code $($proc.ExitCode))." 'bad'
                Write-Log "setup.exe failed with exit code $($proc.ExitCode)" 'Red'
                [void][System.Windows.Forms.MessageBox]::Show("Installation failed (code $($proc.ExitCode)).`n`nOffice setup logs are in:`n$tempRoot",'Microsoft Office Installer - Error', 'OK', 'Error')
            }
        } catch {
            Set-Progress 0 "Error: $($_.Exception.Message)" 'bad'
            Write-Log "Error: $_" 'Red'
            [void][System.Windows.Forms.MessageBox]::Show("$($_.Exception.Message)", 'Microsoft Office Installer - Error', 'OK', 'Error')
        } finally {
            $state.Busy = $false
            $bi.Enabled = $true; $bc.Enabled = $true; $bt.Enabled = $true; $vp.Enabled = $true; $langPanel.Enabled = $true; $ap.Enabled = $true
        }
    })

    Set-TitleBarTheme $f
    [void]$f.ShowDialog()
    $f.Dispose()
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


# Shows the preflight result. Returns $false when the installation must not continue.
function Show-Preflight {
    $items = @(Get-Preflight)
    foreach ($i in $items) { Write-Log ("Preflight [{0}] {1}" -f $i.Level, $i.Text) }

    $blocks = @($items | Where-Object { $_.Level -eq 'block' })
    if ($blocks.Count -gt 0) {
        $msg = "This PC cannot install Office yet. Nothing was changed.`n`n" + (($blocks | ForEach-Object { "  - $($_.Text)" }) -join "`n")
        [void][System.Windows.Forms.MessageBox]::Show($msg, 'Microsoft Office Installer - Check', 'OK', 'Warning')
        return $false
    }

    $fixes = @($items | Where-Object { $_.Fix })
    $notes = @($items | Where-Object { $_.Level -eq 'warn' -and -not $_.Fix })
    $noteText = if ($notes.Count -gt 0) { "`n`nNote:`n" + (($notes | ForEach-Object { "  - $($_.Text)" }) -join "`n") } else { '' }
    if ($fixes.Count -eq 0) {
        if ($notes.Count -gt 0) { [void][System.Windows.Forms.MessageBox]::Show($noteText.Trim(), 'Microsoft Office Installer - Check', 'OK', 'Information') }
        return $true
    }

    $msg = "Before installing, the installer will:`n`n" + (($fixes | ForEach-Object { "  - $($_.Text)" }) -join "`n") + $noteText + "`n`nContinue?"
    if ([System.Windows.Forms.MessageBox]::Show($msg, 'Microsoft Office Installer - Check', 'YesNo', 'Question') -ne 'Yes') {
        return $false
    }

    $keys = @($fixes | ForEach-Object { $_.Fix })
    $state.CloseOffice    = $keys -contains 'close'
    $state.RemoveExisting = $keys -contains 'remove'
    # Applied when the user clicks Install Office, so cancelling later changes nothing.
    $state.FixService     = $keys -contains 'service'
    return $true
}

# --------------------------------------------------------------------- main --
try {
    Write-Log '=== Microsoft Office Installer (GUI) started ===' 'Cyan'
    if (-not (Show-Preflight)) { Write-Log 'Stopped before any change'; return }
    Show-PrepDialog
    if ($state.OdtReady) {
        do { $state.Reopen = $false; Show-MainForm } while ($state.Reopen)
    }
} catch {
    Write-Log "Error: $_" 'Red'
    [void][System.Windows.Forms.MessageBox]::Show("$($_.Exception.Message)", 'Microsoft Office Installer - Error', 'OK', 'Error')
} finally {
    Remove-Temp
    Write-Log '=== Microsoft Office Installer (GUI) finished ===' 'Cyan'
}
}
