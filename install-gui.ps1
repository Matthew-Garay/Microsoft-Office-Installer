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

# Own taskbar button with the Office icon, instead of grouping under PowerShell. Must run before the first window.
if (-not ('OfficeAppIdHelper' -as [type])) {
    Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public class OfficeAppIdHelper {
    [DllImport("shell32.dll", CharSet = CharSet.Unicode)]
    public static extern int SetCurrentProcessExplicitAppUserModelID(string id);
}
"@
}
try { [void][OfficeAppIdHelper]::SetCurrentProcessExplicitAppUserModelID('MatthewGaray.MicrosoftOfficeInstaller') } catch {}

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
    @{ I = 'Word';             D = 'Word';           S = 'Documents';     X = 'Word';       C = $true;  Addon = $false }
    @{ I = 'Excel';            D = 'Excel';          S = 'Spreadsheets'; X = 'Excel';      C = $true;  Addon = $false }
    @{ I = 'PowerPoint';       D = 'PowerPoint';     S = 'Presentations'; X = 'PowerPoint'; C = $true;  Addon = $false }
    @{ I = 'Outlook';          D = 'Outlook';        S = 'Email'; X = 'Outlook';    C = $false; Addon = $false }
    @{ I = 'Access';           D = 'Access';         S = 'Databases'; X = 'Access';     C = $false; Addon = $false }
    @{ I = 'Publisher';        D = 'Publisher';      S = 'Layouts'; X = 'Publisher';  C = $false; Addon = $false }
    @{ I = 'OneNote';          D = 'OneNote';        S = 'Notes'; X = 'OneNote';    C = $false; Addon = $false }
    @{ I = 'SkypeForBusiness'; D = 'Skype for Business'; N = 'Skype'; S = 'for Business'; X = 'Lync';       C = $false; Addon = $false }
    @{ I = 'Project';          D = 'Project';        S = 'Planning'; X = $null;        C = $false; Addon = $true }
    @{ I = 'Visio';            D = 'Visio';          S = 'Diagrams'; X = $null;        C = $false; Addon = $true }
)
$alwaysExcluded = @('Groove', 'OneDrive', 'Teams')

$rgb = { param([int]$r, [int]$g, [int]$b) [System.Drawing.Color]::FromArgb($r, $g, $b) }

# Same palette as index.html: PowerShell navy header, cool paper, Office orange accent.
$themes = @{
    Light = @{
        Bg = & $rgb 238 241 245; Panel = & $rgb 255 255 255; Head = & $rgb 1 36 86; Head2 = & $rgb 18 62 128; HeadDim = & $rgb 160 178 208; Badge = & $rgb 22 58 112
        Text = & $rgb 27 35 51; Dim = & $rgb 86 97 118; Accent = & $rgb 216 59 1; AccentH = & $rgb 165 45 0
        Ok = & $rgb 16 124 16; Bad = & $rgb 196 43 28; Warn = & $rgb 157 93 0
        Track = & $rgb 214 221 231; Hover = & $rgb 243 246 250; Link = & $rgb 9 105 218; WarnBg = & $rgb 255 245 224; SideLine = & $rgb 52 86 140; SideWarn = & $rgb 255 205 110; TintAmt = 0.07; Border = & $rgb 207 214 224; CardBd = & $rgb 207 214 224; CardOn = & $rgb 253 238 231; CardOnBd = & $rgb 216 59 1
    }
    Dark = @{
        Bg = & $rgb 24 28 36; Panel = & $rgb 34 39 50; Head = & $rgb 9 22 48; Head2 = & $rgb 22 44 86; HeadDim = & $rgb 150 166 196; Badge = & $rgb 28 52 92
        Text = & $rgb 232 236 242; Dim = & $rgb 156 166 184; Accent = & $rgb 216 59 1; AccentH = & $rgb 240 90 40
        Ok = & $rgb 108 203 95; Bad = & $rgb 255 120 106; Warn = & $rgb 236 186 72
        Track = & $rgb 52 59 74; Hover = & $rgb 44 50 64; Link = & $rgb 110 170 255; WarnBg = & $rgb 58 48 26; SideLine = & $rgb 48 70 112; SideWarn = & $rgb 255 205 110; TintAmt = 0.16; Border = & $rgb 66 75 92; CardBd = & $rgb 66 75 92; CardOn = & $rgb 64 38 28; CardOnBd = & $rgb 240 90 40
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

# Accent colour per app (from its logo), used for the selected card's border and badge.
$appColors = @{
    Word = @{ D = & $rgb 24 90 189 };   Excel = @{ D = & $rgb 16 124 65 };    PowerPoint = @{ D = & $rgb 196 62 28 }
    Outlook = @{ D = & $rgb 10 100 173 }; Access = @{ D = & $rgb 164 38 44 }; Publisher = @{ D = & $rgb 7 117 104 }
    OneNote = @{ D = & $rgb 119 25 170 }; SkypeForBusiness = @{ D = & $rgb 0 120 212 }
    Project = @{ D = & $rgb 49 117 47 }; Visio = @{ D = & $rgb 57 85 163 }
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

# Mixes colour B into A by T (0-1); used to tint a chosen app tile with the app's colour.
function Get-Blend {
    param($A, $B, [double]$T)
    [System.Drawing.Color]::FromArgb([int]($A.R + ($B.R - $A.R) * $T), [int]($A.G + ($B.G - $A.G) * $T), [int]($A.B + ($B.B - $A.B) * $T))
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

# Office and app logos (96 px PNG from Icons8, https://icons8.com), embedded so the
# window needs no extra download. Same files as assets/logos/ in the repository.
$logoData = @{
    Office = 'iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAACXBIWXMAAAsTAAALEwEAmpwYAAAFK0lEQVR4nO2dW2gcZRTHT0qtEiM2CU2zc85kxRahQa2lfdDaEsSIWkwyU6n4JIgSEQRFBF+sgiAU3+qDtweFokXy0lqz37ebKoFYmtQbpRctrXd3JvbmhVhpIHXkSxOzrU12s5lvvpnZ84Pzfub/+3Zuu/sdAIZhGIZhGIZhmIQgiDoE0Q6JeFQi/ikQz0rbGhle3TR04q4l3UEHLDbdYyrJEd0iEAckUTBbFdowOHhnw7jnwke+A70/dYNluu/EU1i+vEUQvSmJJuYKv7Q+X7s08F0IPAcu+C584TuwzXNgQwBQZ/p4EkNfe/sSifi0QPyj0uBL68jGaycllJbnwCnPgR2jLmz5bQtcb/oYY0kAUCct6yGB+H01wf93Ospi8Ev3ov9JKJEx4Tuwz3Phed+BtaaPOxbkbHudQBxaSPCldWh9w6wCriDkO9+Ft4o90HX8Prgaaom8ZdkS8T1B9E9Y4asaWtVSsYDLZIz5LuzyXHi86EAzpJXBZcsaBOLLkuhcmMFP10DWqkrAJeXAuO/C26MutEBaeAlgUZ7oUYHo6Qh+uvI2LVzAjIii/yCsg6QjEG+XRMM6gy+t0ARcrDNFB26CJJInWimJ+qIKXuoRoGp/op4ndmWzSyXRNol4PurwpR4Bgb8ZNkHcGQRYLBB7BdFJE8FLnQJc2AlxRlpWp0Q8ZDJ4qVGA58IPEEeEba+QiAXTocupEogHNH0CzkPcyNv2PYJoLAahH5FEL6iLvupLk4AA4oQ62GpfmskwQif6WRBtF7a94fLeUi9g8uUZ0VeRB484qkKXlnXHXLeFqRcgie6NMPTf1bdhwrK61F1WJf2lXwDiB5pPL38JxJ3StrvVdwTz7a8WBBzVEPyEINqbQ3xkd3PzdQvpL/UC1AoNbbUjHhZEj/W3tTWG1V/qBYQU/gVp289Wel6fDyygspX/jK7+WED5O5vPdPbHAsrf5Tyssz8WUE6Aba/Q2R8LKFODGi68pbCAMgWaYQEsQC8swDAswDAswDAswDAswDAswDAswDAswDAswDAswDAswDAswDAswDAswDAswDAswDAswDAswDAswDAswDAswDALCV8gntXdHwuYSwDRft39sYA5Kk/0lO7+WMDsq/+Y2q5Gd3+pF1DVJkuIxQLRzVH0l34BiL/OI/hx9S/H/my2Nar+akHAOxWcbs4IolcGbDvyfTz9tAtQoQpEf5bgv5GIT+zJZOpN9eenXYBCIJJAfF/9kXpq/7ecQNwUh42N/FoQEGd8FmAWnwXMoO5+JOLraneThb5DqrRYwBSyrS0jEb+NKnjJAi5FEL0RdfiSBcygnn5TI8CBvyFphLmphzQtwIUTkDQk0b60CPBceBeSRo7ISY2AHtgISUQQPTefUSQyhgI8B3KQZIRlrRFEX0YRvhrqE3L4P6ZiMFCfmg9DtFX3ftKfrGwNM/zDJx3QurFI5PS3tq6SiJ/qEjB8a1MY4Z/2XdjqPQDG3uhqH+YgbPtJNZQtbAFfd9RXF7oDx30HXvMduD/ohaugFhAXX2l/GFb4H9+YCTynrtLQz/kO7J2cqNQN7VDLCMvqCuOpudzqn5ya5MD24mborLmpSeVQ21aqrzqrnao0clvjlQIfmx5xWOwBu2wTDKhPw93zfYM6srpp8tRTOsZQrfKaOZeHzZ5Mpl4gvqp+UTFX8AM3WMHB9Q1qlfepVX7KhYzp3tN3kSZ6Uf2cURKdVqGrHwMUstbQgTWNu491XsPDOhmGYRiGYRiGgTjzL1GxHm5hFSnGAAAAAElFTkSuQmCC'
    Word = 'iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAACXBIWXMAAAsTAAALEwEAmpwYAAAE3ElEQVR4nO2bX2xTVRzHj5rojD6ZqE/grhp94e7BmGjEB/VlG7HrWCSKcYsBH3wQmWBcNPFPHCEqdK6dY27IMEK2VkB0A80kEsgw6ShzQG8IDDEz4e+Cm8qEdX96zK96z3ra23Vbteew+/0k32Q953d/d/1+T8+9t0kZAwAAAAAAAAAAAADgf8RssMpMvxVZ5LfGzIDF55eiMTNgHS7yRz1MR+gfU2+SlRctqj++lOmGGbCOqDbGzJf8VoTpxr8fUe4ORWNMN9SbYuVVTDdUG2IiAPWmmAjAPWK6odoQEwGoN8VEAO4R0w3VhpgIQL0pJgJwj5huqDbERADqTTGvuwCKN1SyEl+UFW+cYCU+rlI3lPp4wbIWvqBmn0sCKPVVqTadZdD1EELuAdDK18Bs5qCCimZuvh+N66zcA9Bg22HTbEdmraW1/otPANdZpgYmI4BafYUAahEAAsgJDUxmCEBfmW4OoPnbYzwZz7u7HeseXrWdp/Jywz7H2rL3vpbq6BwIIIOqNnwnmVXbFnase635QFoA23444Vi7rj0s1dE5EEAG3fviZ5JZXb0DjnW7DvWnBTBw6Q/H2u97B6Q6OgcCmEbnLl8RZg2PjPIbS+vSai4MjXAnFlS2pD3ZDl25JuapN64BWQwIHTwlmfrgS63S/AMrW6X5a7Fx8ffzH+6VaunYZKg3AshiwKtN+yXTKlP27JUfd4m5i0N/8c7wGfG6sfPotNcU6o0Ashjw0CvbJNMavumT5lu7LDFH14K3Pj8kXh/7ZVCq/aSjT+pFvRFAFgNuWlLH/7waE6b1nLwgzZ8+NyzmXt98kD9Z86V4PRmP8zuWNYraSP9FMUc9qTcCyGIAie5+bGLjE/wWT31i/O7lTdKKXrymnd9WHuDjE5NibMnbXyVq6ZjRsYmsd1QIwEHvfPGjZPQjq9sS48+s6xRjY+OT/NYyf2K878ygGF8f7EmMPVrdJvWgnghghgE8VbNDMm/Vpn8unvW7ex23pk17jorxbuus48Wces7k3EWrw5M6Ky8B0LZCKzz1Kbf39CUxRmHY9XSnZDM6NsELyvx8+/4T0qeFes4ogOoerZWXAEi0wm1OnR3ity+V9/pn1+8Rtfev2CKt9sfXBqWLdeqFHAHMQL5dR4SB8Tjnyz/YK5m8sKpFeuId/P2qmPtoRyRxjA31QgCzDKCitkMyPHzyvPj7/G8jafUdSQ9kwyOj0rHUCwHMMoC7nmuSVnEyO7v70+rf3NrtWEs9qBcCmGUAJNr7nVi7+UBa7RNvTD2QJUM9ZnNO1QZrFcCWrqijqY+taU+rTX0gs6EeCGCOAayom/rizekBLFU//Tx1m2pDPRDAHANI/erZvhhnqm/snHogs6EeCGCOAahQkQYmI4BqfYUAqhEAAsgJDUxmCEBfFc37AHT+gUaJGwLQ+SdK3k9dEcALqo1mGXSnZ+vl+yp2/qqzcg/ADqF443FdtqObSwNkPjfKQ9qL6YZqQwwEoN4UAwG4R0w3VBtiIAD1phgIwD1iuqHaEAMBqDfFQADuEdMN1YYYCEC9KQYCcI+YbhR6gzHVphh5Er1XphuF5aGIewIIHWa6YZS3P63aGCNPuscbLGc6YniDHlodhd7Q2Pxb9cEYvTdaaKp9BgAAAAAAAAAAAABMK/4GZVtWeofJQlAAAAAASUVORK5CYII='
    Excel = 'iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAACXBIWXMAAAsTAAALEwEAmpwYAAAEJUlEQVR4nO2dXUhTYRzGz7Wtglk7SlEEoW5edBE1s49D0ZxFVrqi6JNAV3jnjILMWRhRiagVXmQRRF/0TfQpFGxawUyptKKyyIq+E/rUTbc3zirbm66W5+j/1J4fPDe+f2+e3znvOXthTBAAAAAAAAAAAAAAAOhDDGXzZxvK59UZym0+Q8U81h8xuov6JUkupzfJXeRJrCnMELSIWJGV0V+lGwgEcDJqCjMFrWGosF2PFgFGl7NO0BpDK2zeaBGQ5HJ6Ba1BUb6B6g5wFzFBa0AAMRBADAQQAwHEQAAxEEAMBBADAcRAADEQQAwE9IKY/PFLdXnmRp3D3KlzpDDS5KewQWsnMf3mmdEhICYvZRl56Y6e8zcS/lkB3658+rJ1PWV1KtMVWQKRJP5oDkmUC9DCtuMIvx3pNlgiSvyxHJKoIEADRTt+EwiAgHgIsEAABORAgA4CICCeUoCxeA777G1joRyuvxB2fsiaKexJ60tufvPF3RCg5A7YUr2HK9Qf8LOUkiU9zjrPVHKzD988DUqBAAUChq6VWEvrC67YkzcvdZsbXmBhrZ/fc3O2Kge2IKUC5Czft54rNhAIMKlsBTez03WYmznaUI1ngFoC5Lib67mCz9+u7Vozbcpk7R2+rrUPbZ9YwsYMCFBTwLhti1iHv5OTMG17dnDtSEM19/fVJ0p7Vz4E/D5VV45zRV++52GppUuDD+YfNDy9ywbLp5oQoL6AEYXWbg/aR2+fcW9I0i/PBghQUYAcx/ESFo5dtceUlQ8Bf468vTQ+f9Ct/Fcf3rFhBdMhoK8FyJ8LQredUAHDCyyKBYhpJn8k0VdmkoRcQPnl/WG3oL3XTikXYDVFFH1lFklIBUwsXca9ijY9b2aex43cB7S0nasgoC8EyHu//IoZiq0qP1h4KPdftbDYNZMhQG0B605v54q++uhG19qFO7XcWvH5XRCgpgBT8Vz2qf0LV/L0HfaudXPJYu7DWHuHj43duhAC1BIgn/uEcrbJ3W3mQN05bqamuYENzJ8AAUoFZB/YwBXb6fcHz4V6ukvaQw7kZFYeKoYAJQLko4fXH1u5Uvd7zoSd3+E6xM3KxxajnDMgoLcCft1WvJ0+lrwpK+z8yMJ09r7tI/c/B6+fg4DeCqCICAEQoIcAEwRAQBYEiBAAAXr1BWj4CxoOcxQI0PBXlAbljv//BQzIMy+hLloXJrELxryNsxpbIsno3KkkUSzgpwTzLW1sR+bglR+7YAyLSzdFnES7RBJBa/xNaXEqBgK+AwHEQAAxEEAMBBADAcRAADEQQAwEEAMBxEAAMRBAjGg1eqNFQIJd0t4POIhWY120CEi0Sx5Ba4hpybOiRUCCXZoraBExPTlDtBo9celG3/8mIMEu+eQrPylbmkXdMwAAAAAAAAAAAAAQNMVXGgzT6VwfvCAAAAAASUVORK5CYII='
    PowerPoint = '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'
    Outlook = 'iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAACXBIWXMAAAsTAAALEwEAmpwYAAAGt0lEQVR4nO2ba0xTZxjHj3HOOZqBtoC0WkDdQLAk+7RvLsvmoPOSSLaJlzGzbOBmjMu8myl8mHhBUHFOqmgRgkRkIlqvTFQuIgqVq0Mm4yYFUQoIyqXUZzloE89Koe1pz3sKzy/5fyF9Ifn/zvv2vO/hUBSCIAiCIAiCIAiCIAiCcAaMEwQqwp3kikpBUPyAQK4AB02vkzy+wEl+eB7lSDjJFet4UJ7tEqTQC4IUH1OOAYxzkse3ES/N9hKuUo7ApPmHJcTLso+AZsoRcJ53xJt4WXYIPaspR8AlOMFzSnByPtsIv0zJcw7LzGcbl7DzeR6ROfmss/1mFuUISFdkek/79iywjSRMpXHbXwls437gfk1AsR5Yp2hASzkCUhRAFikKIIsUBZBFigLIIkUBZJGiALJIUQBZpCiALFIUYCaB0d9QQTHlVODeASooBkhnwoKDMGVJ8hgRII8JJV04ZSIGCaNbAH3l86BsysRMGP0CeLLsUCYy+gXwoGQKBfA3rksz1K6hqhyPqAo16+y5f90nT69mnVx9zpgRMHFhBkwKPq/x2lgBrLO5skaiAmAbsQrGzgyYiAJQgITPAiYu3A+fbTkN4XFZEJF8CzYdy4HQ6EsgW3UCBdhTgHi5Ao5eKoPO531gioeadljzRza8NX8fCrClgGW7L0DXi34wl/LaJ+C9MgEF2ELAqoNZoH/5EixF09YNPt8fRwFsBHy09iT06/SMYmkXJ/6qHPwekCxXDJZMfweU1LQaSaB/9s6iAyjAGgHj5DFQUfeUUWifbgAWRZ4d8vMTFuwD5dUKIwlbE/NQgDUCFkRkGJX5c/z1YceM/yIWbldpGGNatM8tmgUo4HVSb1Qxiqx73DlY8Ejj5q4/ZSRuYUQGCrBEAL38NGu7GSXuPFVo9tJV29LJGBt7pggFWCJA+PUhVldxSvbfjLFXiuscW8CZvh5XvwgBZwJ8f1AaCfhwdbLZJe5Ou8MYq3742KEFSNJegHjm9rqp70fM5UQAfazwfyw5avgt9TZjLH03NQoEgMfMiEecCPBYFm8k4JNNaWaXqLhYyhh7vbTBEgHad4PPPfDaUKFlG8/NlWX0+s3IOX0HXaglESdqBwV4LT0JnAigz3Ke9+oYJa47esPsEouqWxhj6f2BuWOdPz0G7wUlNYnCC4BthOEFNc7rHgDbuKwpB8/FiSAr7ONGAJ0sdT2jxLzKJrPGea9MMDq6WBlz2WEFuGysBq+kVpCp9RBQAtwJoE81rVmGjlwqM9o900uaIwrwiNOAX27/YPGGcCZAsDgOtF09jDLp+3v6/MfUmCVRKqOr35Llhy8CXKPqwefKC0bxnAugs/rQNaNZ8OhpF3y14/zg2Y/hc24hh2FX2h3QDTAP7tq7e8Ez9KjDCJiyrQZmnO6AgHvGxRMRQO9q/8yrhqHo6O6F0n9boapRa1Q8DT0TaFGW/D1SAuh1fvrxJyC7+2qdHy6cCqDz9oL9RjvbkejTDUDITpXF5XMuYP2rdd7/lm7E4okJMMwE+mqmD+RG4lpJPavnw1wJcI9uBN/sXrOLJyrgzdnw+dZ0iMtUg6qwBor/eTx4e5qeWw1blLngF5Zo9e/mSoAoshZmZT6zuHheCOAiznYSMHnLQ/BKaQNZ8Uury0cB4ZYLcNlQDZL4FvC/PcCq+DEjwOU7lc0EiKOqNLNv9Nmk+DEjQKhsgMl7ynpFvxRbXbzH5hLwyWy3afFjSoDQkOgHIFpTaHbxbmvvwsykZpDdY7fO21cAn1/QkMcyBdBJqAfhjvsg+tG0CNefCsErvh7m3LXNOm/vGcDbV5TGhxwzFmCIohZE20uZ5a8qgGl7qsE/1/L7eZICVpAumjIRQWSeaQGG/F4DovXFIN5WDr6Xrb+fJyfAICFwbxkvliN57OCVL4jMHbn8NyI58wT8C3UOKsCGWFKa0MYRJTaCp6od5tDvcaEAcnFNegQzrj4D2TDHyChAaf+4pzbDBzeHfpCCApTcRZzeCrMLmI8SUYCS4yQ2wPTMNpvvDSi+Qbxo5fARJTWC9+UOCFDbZndM8Q3SBQvNjFtKE8zK7kYBQsLxONUCvvnW75wpvkG6UKGVmZbxFPzuWL6Ro/gG6SKFbDdyFztgzuv/ekMBSjJxS26CWde6QIYCGohmKr2Ry+lxNAH1OtLFCW0c+qDPb4iDPlkJ6Ci+IVTWl5EuTGjPg76iN74f7kEpxTeEyoblpMsS2vug70qnYSMXQvERcXrrr+6pmn5R4uicCe4nNT3SCx27SPeMIAiCIAiCIAiCIAiCULziPwjOs4cwfFv5AAAAAElFTkSuQmCC'
    Access = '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'
    Publisher = 'iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAACXBIWXMAAAsTAAALEwEAmpwYAAADEklEQVR4nO3dzUtUURjH8acW+S+0jMDbLoh2LaL2vVBLK+dOc8dctKioVCwa5ghm5Ri4MGjVC1mRiUQIpbtmrJykNANn2rZw01A44IxXnrgjShe0Rr3ec86c3xeejRyY4flc7oyLmSFCCCGEEEIIIYQQQmgLst7lj9enZ7L16VzZyuRYp/Ges/fc94zlj5GOeU9c9hKtoDDGZk6SblnpmU81A5DJjZNu1adzpZoBSOdKpFuyl2YFPKRbshdmAUD+0iwA1M6QbtUcgO2sNS5FnCmKxk6TShkEwCujEoKRAJHYJKmSkQC245IqGQrApEqyF2YBQP7SLADUzlCoAJGzZyrvbb0XlWofeKsm2sR1F9t458NBQwAanUbpS7dXH5kI4QEsXfms4tRdajUAQIXbjr3GRJuMAGCVxwIAAAgAOQAAwAGABQAAkGyAoYnPXE2zv37zy+wEH+66AwAZAH/XOzLK26NxAMgC8EoOvQLAVgBcePKUd19pW5l9N5KVvxWKRd+50sIC77rcAoCgARru3V/13P6E4LLr+s62PH8BgLAAvBmenPKdfZx5D4AwAXpHRn1nn30YB0CYAG++TvvOdr0eBkBYAAc6OtldXPSdPXTz9roBqK9fzugC0D4wWHnBXZ6Dnbf42sAgz83P+85l8t9520b+FwDAvwGqqVAsstXavv7lA2DzAPnZWd57PbGx5QPg/wDerebnXNE3PwoFfjv9jZsfPOIdTvPGlw+Azb0LoiAGAAAgAPQDAAAOAAgAACAA9JsNEPr0AQAANgAYAABgAPQBAAC2UR/QiDOJHjkTGoDCH1Gic+cNAPC+cEL2ou01piVhAMAygvfFEyrcjqLxpSv/qsTlhw4QRDKXJQAAAOnJXpgAgPylCQCYBuCSMpkJ8IWUyUiAWAMpkzkAbuXKjzinSKlkL0wEPNole2ECAPKXJgBQO6NdoqckfWkisNHvBxxIpLIKLI4DmWSPfj9hQh2po9IXJwKaju4TpGUegnf1JFNl/a76VJlE6iMl7x6RvUaEEEIIIYQQQgghRFr2B9p7d2+bla9AAAAAAElFTkSuQmCC'
    OneNote = 'iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAACXBIWXMAAAsTAAALEwEAmpwYAAADLElEQVR4nO3dz0vTcRzH8e8/ofYDomApde2U14gu/qhcnXQQ+c3IXNSp8NCIPFanIIhQ59DQkqBl37JOGYGTys1PdLCZuYGIBqGQP7a941M4FVIhv5/v+517PeF1aKaH92OOCMYsCyGEEEIIIYQQQgghg41coioVpJgK0qIKEkmc40//22rSC44/NfjiZKrSkliiiSq5j6tMAqxa36n0CUtaI0EaKhSA5/5UzJKWaqKFQgFwatILlrS4D6u8BPCnyZIW92EVAPiPqwAgfw4ACAAm4j6sAgD/cRUA5M8BAAHARNyHVQDgP64CgPw5kgDsovY6u7gjYZeEM3ZJB3GuYUeErpU+pUdVycIAqC8KB7iPbq8zkwhiAP488/mPbf9l+jfBFEB7eTLnxrYOIOBlx97g5cgUQLh8zJW5AMB/aHuDAQAABIAgAABQDgACAACIFWBCfafVTY7+oAt7Ojf9vlxu5Xv0zwCASwC66O04ADgBsks5unEkCgAuAF3y/TQ17IoAgAtA19UcA4CXAPqonwcm83+en1uiq4d6AeAlQPPhJ7T4M5N/LPE6DQAvAfRjvS0f1rwU3T//BgBeAjTsjtB4fCb/+OzMPF052AMArwD0Wo71UTazcuW3D0cB4CWAXv+9T2teiu6cfiUaIFT6MevGxAA07u2iqa+z+a9Pf5uli/u6BAMMuzIxAHq3avrXHNu5qwDgJYDeu55k/u9kMzm6efQZALwEuHyg+/e/hJYbj88AwEsAvQeNA7ReEwAwD6A3/DIFAE4A/f9C83NLAOAC0Ou+PgQAToBzOyP0JTYFALcAOKYAAIAQAAgAABgGgAIAAELuAxTmGzRCYgAkv0WpLLr9Ac4Wd9RyH9peZ73VY8YAzvg6x93YlgGWEepLwnExb1Mti9LjarNvUw3sb3NllrRMHk0BYPO4D6sAwH9cBQD5CwCAAGAi7sMqAPAfVwFA/gIAIACYiPuwCgD8x1UAkL/AtgX4Tz7AIeAGgK9V5Ac4xAoFoM7XNmhJKxGkikIBqC1tPW6J/SSlJhqU/DFWW3jWL+pnfp2vvYL7zgghhBBCCCGEEELIEtUvbiP0KhCnTo0AAAAASUVORK5CYII='
    SkypeForBusiness = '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'
    Project = 'iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAACXBIWXMAAAsTAAALEwEAmpwYAAADPElEQVR4nO2d30uTURyHzz/kG3uhPOmMbNJ70w/sh1CYFeFJJ/UX7A2iq6hNCuy3KZVQzeuovQaWSOYWQl5EFFQI3QgGjtJN7cQ0pRcaTvdu33OOnwc+N3Iu5vPM7cIzxhgAAAAAAAAAAAAAAGVw1oseFF40I1LRvPCiUqmllh9Tpj3VcYCZSOEXI5fslRqj8xAzDZHqfEcu1itt7V5nmpmG8KI5arGi9OWYaSggVW5kzDSohQoEoJcqEECfMdOgFioQgF6qQAB9xkyDWqhAAHqpAgH0GTMNaqECAeilCtMC7EiET9TGw5O18fpFnghL6u3uaZJHk8e3RgAer2+jFs6LLIgITHUKz3xq0bzYX8KNpq0QQI2XHV5kxgegFswRgF4yRwB1JxAAASoKtWC+ziL9TqWXj/Q7mcZ+h+YeEbVgTh9gbU33nerfI9qokNefR2QpzPyckcOfXsmu5HltAuzpc9LGBPiX5MSgrOvepUGAvTkjAxToHetTPkBh2gXoHr4uD/e2rK3t0enln2Xns75z+cW8bL53BAGCDnDh2cX/njs1cEYuLC34zvaM3ESAagUo7M2XMd/Z5x9eIEA1AyQnBn1nhz6+RIBqBnj7ddx39mF6AAGqFaD9cYdc+r3kOxt9eg4Bgg5wa/TO8hvu6jqedMnbo3flr/yc79zk90m5M9GAAEEHKIXsfFa29B3bsHwECCDA1I8p2frg5KbkI0AJAQovNbNzs75NZ6fl+Le0vDx0VTZca9y0fAQo4004qEUQAAEqCgI4CMARAAEiCBBGAARw1A9Q7UUQAAEqCrVgvs4s11ZqNW4ob7l2piYWCuYeEbVgrlkA32Kh8u8RUQvmOgdw7fLvEVEL5joHiNk5sz+gEVc8gGtLoz+itONK3ZYI0EotmheZfWm7+QFWI9Qm6t8r8XIUX3nm6yA/sAAUWArIQwBX/zFdsRSQhwCu/mO6YikgDwFc/cd0xVJAHgK4+o/piqWAPARw9R/TFUsBeQjg6j+mK1bMzlHLU+IfMlRYrp0hF1j+9P2KFMsN7VdAYFnb5trNTGeslQjpv1c9pA4rPNaamD1uxex91P4AAAAAAAAAAAAAAFOKP0ELw00tszemAAAAAElFTkSuQmCC'
    Visio = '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'
}
$logoCache = @{}

# Returns the logo for a tag (Office, Word, ...) scaled to Size px with high-quality resampling.
function New-AppLogo {
    param([string]$Tag, [int]$Size = 34, [int]$Alpha = 255)
    $key = "$Tag|$Size|$Alpha"
    if ($logoCache.ContainsKey($key)) { return $logoCache[$key] }
    $ms = New-Object System.IO.MemoryStream(, [Convert]::FromBase64String($logoData[$Tag]))
    $src = [System.Drawing.Image]::FromStream($ms)
    $bmp = New-Object System.Drawing.Bitmap($Size, $Size)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    try {
        $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
        $ia = New-Object System.Drawing.Imaging.ImageAttributes
        if ($Alpha -lt 255) {
            $cm = New-Object System.Drawing.Imaging.ColorMatrix
            $cm.Matrix33 = [float]($Alpha / 255)
            $ia.SetColorMatrix($cm)
        }
        $g.DrawImage($src, (New-Object System.Drawing.Rectangle(0, 0, $Size, $Size)), 0, 0, $src.Width, $src.Height, [System.Drawing.GraphicsUnit]::Pixel, $ia)
        $ia.Dispose()
    } finally { $g.Dispose(); $src.Dispose(); $ms.Dispose() }
    $logoCache[$key] = $bmp
    return $bmp
}

# Window and taskbar icon: an .ico built in memory from the Office logo, one PNG frame per size so Windows never upscales.
function Get-AppIcon {
    if ($script:appIcon) { return $script:appIcon }
    $sizes = 16, 20, 24, 32, 40, 48, 64
    $frames = foreach ($s in $sizes) {
        $pm = New-Object System.IO.MemoryStream
        (New-AppLogo 'Office' $s).Save($pm, [System.Drawing.Imaging.ImageFormat]::Png)
        , $pm.ToArray()
        $pm.Dispose()
    }
    $ms = New-Object System.IO.MemoryStream
    $w = New-Object System.IO.BinaryWriter($ms)
    $w.Write([uint16]0); $w.Write([uint16]1); $w.Write([uint16]$sizes.Count)
    $offset = 6 + 16 * $sizes.Count
    for ($i = 0; $i -lt $sizes.Count; $i++) {
        $w.Write([byte]$sizes[$i]); $w.Write([byte]$sizes[$i]); $w.Write([byte]0); $w.Write([byte]0)
        $w.Write([uint16]1); $w.Write([uint16]32); $w.Write([uint32]$frames[$i].Length); $w.Write([uint32]$offset)
        $offset += $frames[$i].Length
    }
    foreach ($fr in $frames) { $w.Write($fr) }
    $w.Flush(); $ms.Position = 0
    $script:appIcon = New-Object System.Drawing.Icon($ms)
    return $script:appIcon
}

# The Office Deployment Tool configuration for the chosen version, language and apps (checked by tests/config-xml.Tests.ps1).
function Get-ConfigurationXml {
    param($Ver, [string]$Lang, [string[]]$Selected, [string]$Arch)
    $x = New-Object System.Text.StringBuilder
    [void]$x.AppendLine('<Configuration>')
    [void]$x.AppendLine("  <Add OfficeClientEdition=`"$Arch`" Channel=`"$($Ver.C)`">")
    $baseSel = @($apps | Where-Object { -not $_.Addon -and $Selected -contains $_.I })
    if ($baseSel.Count -gt 0) {
        [void]$x.AppendLine("    <Product ID=`"$($Ver.P)`">")
        [void]$x.AppendLine("      <Language ID=`"$Lang`" />")
        foreach ($a in $apps) { if (-not $a.Addon -and $Selected -notcontains $a.I) { [void]$x.AppendLine("      <ExcludeApp ID=`"$($a.X)`" />") } }
        foreach ($ex in $alwaysExcluded) { [void]$x.AppendLine("      <ExcludeApp ID=`"$ex`" />") }
        [void]$x.AppendLine('    </Product>')
    }
    if ($Selected -contains 'Project') { [void]$x.AppendLine("    <Product ID=`"$($Ver.J)`"><Language ID=`"$Lang`" /></Product>") }
    if ($Selected -contains 'Visio')   { [void]$x.AppendLine("    <Product ID=`"$($Ver.V)`"><Language ID=`"$Lang`" /></Product>") }
    [void]$x.AppendLine('  </Add>')
    [void]$x.AppendLine('  <Display Level="Full" AcceptEULA="TRUE" />')
    [void]$x.AppendLine('</Configuration>')
    return $x.ToString()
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
        # Border inset by half a pixel so all four edges stay inside the bitmap.
        $edge = New-RoundedPath ($W - 1) ($H - 1) 4 0.5 0.5
        $pen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(140, 150, 160))
        $g.DrawPath($pen, $edge); $pen.Dispose(); $edge.Dispose(); $path.Dispose()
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
    $f.Icon = Get-AppIcon
    $f.ClientSize = New-Object System.Drawing.Size(460, 150)
    $f.FormBorderStyle = 'FixedDialog'
    $f.ControlBox = $false
    $f.StartPosition = 'CenterScreen'
    $f.BackColor = $th.Bg
    $f.TopMost = $true
    $f.Font = New-Object System.Drawing.Font('Segoe UI', 9)

    $pl = New-Object System.Windows.Forms.PictureBox
    $pl.Image = New-AppLogo 'Office' 44
    $pl.Location = New-Object System.Drawing.Point(24, 22)
    $pl.Size = New-Object System.Drawing.Size(44, 44)
    $f.Controls.Add($pl)
    [void](New-Label $f 80 22 360 24 'Preparing Office Deployment Tool...' 10 'Bold')
    $status = New-Label $f 80 48 360 20 'Starting...' 9 'Regular' $th.Dim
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
    # Wizard layout: navy sidebar with the steps (each shows the current choice), choices on the right.
    $SW = 256; $FW = 1000; $M = 28; $CX = $SW + $M; $GW = $FW - $CX - $M; $fnt = 'Segoe UI'
    $white = [System.Drawing.Color]::White

    $existing = Get-ExistingOffice
    $arch = if ([Environment]::Is64BitOperatingSystem) { '64' } else { '32' }
    if ($existing -and $existing.Platform -eq 'x86') { $arch = '32' }

    $f = New-Object System.Windows.Forms.Form
    $f.AutoScaleMode = 'Dpi'
    $f.Text = 'Microsoft Office Installer'
    $f.Icon = Get-AppIcon
    $f.ClientSize = New-Object System.Drawing.Size($FW, 640)
    if ($state.Loc) { $f.StartPosition = 'Manual'; $f.Location = $state.Loc } else { $f.StartPosition = 'CenterScreen' }
    $f.FormBorderStyle = 'FixedSingle'
    $f.MaximizeBox = $false
    $f.BackColor = $th.Panel
    $f.Font = New-Object System.Drawing.Font($fnt, 9)

    # ---- sidebar
    $sd = New-Object System.Windows.Forms.Panel
    $sd.Location = New-Object System.Drawing.Point(0, 0)
    $sd.Size = New-Object System.Drawing.Size($SW, 640)
    $f.Controls.Add($sd)
    $stepY = @(222, 288, 354, 420)
    $stepNames = @('Version', 'Language', 'Applications', 'Install')
    $stepFont = New-Object System.Drawing.Font($fnt, 8.5, [System.Drawing.FontStyle]::Bold)
    $sd.Add_Paint({
        param($s, $e)
        $g = $e.Graphics
        $r = $s.ClientRectangle
        if ($r.Height -lt 1) { return }
        $gb = New-Object System.Drawing.Drawing2D.LinearGradientBrush($r, $th.Head, $th.Head2, [System.Drawing.Drawing2D.LinearGradientMode]::Vertical)
        $g.FillRectangle($gb, $r); $gb.Dispose()
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $lp = New-Object System.Drawing.Pen($th.SideLine, 2)
        $g.DrawLine($lp, 36, ($stepY[0] + 24), 36, $stepY[3]); $lp.Dispose()
        for ($i = 0; $i -lt 4; $i++) {
            $done = ($i -lt 3) -or $state.Busy
            $rc = New-Object System.Drawing.Rectangle(24, $stepY[$i], 24, 24)
            if ($done) { $br = New-Object System.Drawing.SolidBrush($th.Accent); $g.FillEllipse($br, $rc); $br.Dispose() }
            else { $bb = New-Object System.Drawing.SolidBrush($th.Head2); $g.FillEllipse($bb, $rc); $bb.Dispose()
                   $op = New-Object System.Drawing.Pen($th.HeadDim, 1.5); $g.DrawEllipse($op, $rc); $op.Dispose() }
            [System.Windows.Forms.TextRenderer]::DrawText($g, [string]($i + 1), $stepFont, $rc, $white, [System.Windows.Forms.TextFormatFlags]'HorizontalCenter, VerticalCenter')
        }
    })

    $logo = New-Object System.Windows.Forms.PictureBox
    $logo.Image = New-AppLogo 'Office' 48
    $logo.BackColor = [System.Drawing.Color]::Transparent
    $logo.Location = New-Object System.Drawing.Point(22, 28)
    $logo.Size = New-Object System.Drawing.Size(48, 48)
    $sd.Controls.Add($logo)
    [void](New-Label $sd 24 88 216 64 'Microsoft Office Installer' 15 'Bold' $white)
    [void](New-Label $sd 24 154 216 40 'Office straight from Microsoft. Installs only, no activation.' 8.5 'Regular' $th.HeadDim)

    $stepVal = @()
    for ($i = 0; $i -lt 4; $i++) {
        [void](New-Label $sd 60 ($stepY[$i] + 2) 180 20 $stepNames[$i] 9.5 'Bold' $white)
        $v = New-Label $sd 60 ($stepY[$i] + 22) 180 36 '' 8.5 'Regular' $th.HeadDim
        $stepVal += $v
    }

    # Theme switch: rebuilds the window in the other palette, keeping every choice.
    $bt = New-Object System.Windows.Forms.Button
    $bt.Text = if ($state.Theme -eq 'Dark') { "$([char]0x2600)  Light theme" } else { "$([char]0x263E)  Dark theme" }
    $bt.Size = New-Object System.Drawing.Size(132, 30)
    $bt.Font = New-Object System.Drawing.Font($fnt, 8.5)
    $bt.FlatStyle = 'Flat'
    $bt.FlatAppearance.BorderColor = $th.SideLine
    $bt.FlatAppearance.MouseOverBackColor = $th.Head2
    $bt.BackColor = [System.Drawing.Color]::Transparent
    $bt.ForeColor = $white
    $bt.Cursor = 'Hand'
    $sd.Controls.Add($bt)
    $sdFoot = New-Label $sd 24 0 216 36 "Version 2.4 by Matthew Garay`ngithub.com/Matthew-Garay" 8 'Regular' $th.HeadDim

    # ---- choices
    function New-Section {
        param([int]$Y, [string]$Text)
        [void](New-Label $f $CX $Y 400 26 $Text 11.5 'Bold' $th.Text)
    }

    $y = 26
    if ($existing) {
        $wb = New-Object System.Windows.Forms.Panel
        $wb.Location = New-Object System.Drawing.Point($CX, $y)
        $wb.Size = New-Object System.Drawing.Size($GW, 40)
        $wb.BackColor = $th.WarnBg
        $wb.Add_Paint({ param($s, $e) $br = New-Object System.Drawing.SolidBrush($th.Warn); $e.Graphics.FillRectangle($br, 0, 0, 4, $s.Height); $br.Dispose() })
        $f.Controls.Add($wb)
        $products = ($existing.Products -split '\s*,\s*') -join ', '
        $wt = New-Label $wb 16 0 ($GW - 24) 40 $(if ($state.RemoveExisting) { "Office is installed ($products). It will be removed when you click Install Office." } else { "Office is already installed ($products)." }) 9 'Regular' $th.Text
        $wt.TextAlign = 'MiddleLeft'; $wt.AutoEllipsis = $true
        $y += 40 + 20
    }

    # 1. Version: the year large, the edition below.
    New-Section $y 'Version'
    $y += 32
    $vp = New-Object System.Windows.Forms.Panel
    $vp.Location = New-Object System.Drawing.Point($CX, $y)
    $vp.Size = New-Object System.Drawing.Size($GW, 64)
    $f.Controls.Add($vp)
    $vGap = 10
    $vBw = [Math]::Floor(($GW - ($versions.Count - 1) * $vGap) / $versions.Count)
    $yearFont = New-Object System.Drawing.Font('Segoe UI Semibold', 16)
    $edFont   = New-Object System.Drawing.Font($fnt, 8)
    $verButtons = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $versions.Count; $i++) {
        $b = New-Object System.Windows.Forms.Panel
        $b.Tag = $i
        $b.Location = New-Object System.Drawing.Point(($i * ($vBw + $vGap)), 0)
        $b.Size = New-Object System.Drawing.Size($vBw, 64)
        $b.Cursor = 'Hand'
        $b.Add_Click({ $state.Ver = [int]$this.Tag; Paint-VerButtons; Sync-Availability; Update-Summary })
        $b.Add_Paint({
            param($s, $e)
            $g = $e.Graphics
            $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
            $v = $versions[[int]$s.Tag]
            $on = ([int]$s.Tag -eq $state.Ver)
            $w = $s.ClientSize.Width; $h = $s.ClientSize.Height
            $pen = New-Object System.Drawing.Pen($(if ($on) { $th.CardOnBd } else { $th.CardBd }), $(if ($on) { 2 } else { 1 }))
            $g.DrawRectangle($pen, $(if ($on) { 1 } else { 0 }), $(if ($on) { 1 } else { 0 }), $w - $(if ($on) { 2 } else { 1 }), $h - $(if ($on) { 2 } else { 1 })); $pen.Dispose()
            $year = ($v.Label -split ' ')[-1]
            $ed = ($v.Label -replace ' \d{4}$', '') -replace '^Office ', ''
            [System.Windows.Forms.TextRenderer]::DrawText($g, $year, $yearFont, (New-Object System.Drawing.Point(12, 6)), $(if ($on) { $th.Accent } else { $th.Text }))
            [System.Windows.Forms.TextRenderer]::DrawText($g, $ed, $edFont, (New-Object System.Drawing.Point(14, 38)), $th.Dim)
            if ($on) {
                $br = New-Object System.Drawing.SolidBrush($th.Accent); $g.FillEllipse($br, $w - 26, 10, 16, 16); $br.Dispose()
                $cp = New-Object System.Drawing.Pen($white, 2)
                $g.DrawLines($cp, [System.Drawing.Point[]]@((New-Object System.Drawing.Point(($w - 22), 18)), (New-Object System.Drawing.Point(($w - 19), 21)), (New-Object System.Drawing.Point(($w - 14), 15)))); $cp.Dispose()
            }
        })
        $vp.Controls.Add($b)
        [void]$verButtons.Add($b)
    }
    function Paint-VerButtons {
        foreach ($b in $verButtons) {
            $b.BackColor = if ([int]$b.Tag -eq $state.Ver) { $th.CardOn } else { $th.Panel }
            $b.Invalidate()
        }
    }
    Paint-VerButtons
    $y += 64 + 26

    # 2. Language
    New-Section $y 'Language'
    $y += 32
    $lCols = 5; $lGap = 8; $lBh = 32
    $langPanel = New-Object System.Windows.Forms.Panel
    $langPanel.Location = New-Object System.Drawing.Point($CX, $y)
    $langPanel.Size = New-Object System.Drawing.Size($GW, (2 * $lBh + $lGap))
    $f.Controls.Add($langPanel)
    $lBw = [Math]::Floor(($GW - ($lCols - 1) * $lGap) / $lCols)
    $langButtons = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $langs.Count; $i++) {
        $lg = $langs[$i]; $col = $i % $lCols; $row = [Math]::Floor($i / $lCols)
        $b = New-Object System.Windows.Forms.Button
        $b.Tag = $lg.Code
        $b.Text = "  $($lg.Name)"
        $b.TextAlign = 'MiddleLeft'
        $b.Image = New-FlagImage $lg.Flag 26 18
        $b.ImageAlign = 'MiddleLeft'
        $b.TextImageRelation = 'ImageBeforeText'
        $b.Padding = New-Object System.Windows.Forms.Padding(6, 0, 0, 0)
        $b.Location = New-Object System.Drawing.Point(($col * ($lBw + $lGap)), ($row * ($lBh + $lGap)))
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
            $b.FlatAppearance.MouseOverBackColor = if ($on) { $th.CardOn } else { $th.Hover }
            $b.Font = if ($on) { $fontBold } else { $fontNormal }
        }
    }
    Paint-LangButtons
    $y += 2 * $lBh + $lGap + 26

    # 3. Applications: one tile per app, tinted with the app's colour when chosen.
    New-Section $y 'Applications'
    $selLink = New-Object System.Windows.Forms.LinkLabel
    $selLink.Location = New-Object System.Drawing.Point(($CX + $GW - 160), ($y + 5))
    $selLink.Size = New-Object System.Drawing.Size(160, 20)
    $selLink.TextAlign = 'TopRight'
    $selLink.Font = New-Object System.Drawing.Font($fnt, 9)
    $selLink.LinkBehavior = 'HoverUnderline'
    $selLink.LinkColor = $th.Link; $selLink.ActiveLinkColor = $th.Link
    $selLink.BackColor = [System.Drawing.Color]::Transparent
    $f.Controls.Add($selLink)
    $y += 32

    $cols = 5; $gap = 8; $cardH = 96
    $bw = [Math]::Floor(($GW - ($cols - 1) * $gap) / $cols)
    $ap = New-Object System.Windows.Forms.Panel
    $ap.Location = New-Object System.Drawing.Point($CX, $y)
    $ap.Size = New-Object System.Drawing.Size($GW, (2 * $cardH + $gap))
    $f.Controls.Add($ap)
    $checks = New-Object System.Collections.ArrayList
    $cards = @{}

    for ($i = 0; $i -lt $apps.Count; $i++) {
        $a = $apps[$i]; $col = $i % $cols; $row = [Math]::Floor($i / $cols)
        $card = New-Object System.Windows.Forms.Panel
        $card.Tag = $a.I
        $card.Location = New-Object System.Drawing.Point(($col * ($bw + $gap)), ($row * ($cardH + $gap)))
        $card.Size = New-Object System.Drawing.Size($bw, $cardH)
        $card.Cursor = 'Hand'
        $card.Add_Paint({
            param($s, $e)
            $g = $e.Graphics
            $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
            $on = $cards[[string]$s.Tag].Check.Checked
            $ac = $appColors[[string]$s.Tag].D
            $w = $s.ClientSize.Width; $h = $s.ClientSize.Height
            if ($on) { $pen = New-Object System.Drawing.Pen($ac, 2); $g.DrawRectangle($pen, 1, 1, $w - 2, $h - 2) }
            else { $pen = New-Object System.Drawing.Pen($th.CardBd, 1); $g.DrawRectangle($pen, 0, 0, $w - 1, $h - 1) }
            $pen.Dispose()
            # Selection badge: filled circle with a tick in the app colour, or an empty ring; none when the app is not in this version.
            if (-not (Test-AppAvailable ([string]$s.Tag))) { }
            elseif ($on) {
                $br = New-Object System.Drawing.SolidBrush($ac); $g.FillEllipse($br, $w - 24, 8, 16, 16); $br.Dispose()
                $cp = New-Object System.Drawing.Pen($white, 2)
                $g.DrawLines($cp, [System.Drawing.Point[]]@((New-Object System.Drawing.Point(($w - 20), 16)), (New-Object System.Drawing.Point(($w - 17), 19)), (New-Object System.Drawing.Point(($w - 12), 13)))); $cp.Dispose()
            } else {
                $rp = New-Object System.Drawing.Pen($th.CardBd, 1.5); $g.DrawEllipse($rp, $w - 24, 8, 16, 16); $rp.Dispose()
            }
        })
        $ap.Controls.Add($card)

        $pic = New-Object System.Windows.Forms.PictureBox
        $pic.Image = New-AppLogo $a.I 36
        $pic.BackColor = [System.Drawing.Color]::Transparent
        $pic.Location = New-Object System.Drawing.Point([int](($bw - 36) / 2), 12)
        $pic.Size = New-Object System.Drawing.Size(36, 36)
        $pic.Tag = $a.I
        $card.Controls.Add($pic)

        $lbl = New-Label $card 4 53 ($bw - 8) 20 $(if ($a.N) { $a.N } else { $a.D }) 8.5 'Bold'
        $lbl.TextAlign = 'TopCenter'; $lbl.Tag = $a.I
        $sub = New-Label $card 4 72 ($bw - 8) 19 $a.S 7.5 'Regular' $th.Dim
        $sub.TextAlign = 'TopCenter'; $sub.Tag = $a.I

        $c = New-Object System.Windows.Forms.CheckBox
        $c.Tag = $a.I
        $c.Checked = if ($state.ContainsKey('Picked')) { $state.Picked -contains $a.I } else { $a.C }
        $c.Visible = $false   # state holder; the tile paints its own badge
        $card.Controls.Add($c)
        [void]$checks.Add($c)
        $cards[$a.I] = @{ Check = $c; Card = $card; Pic = $pic; Lbl = $lbl; Sub = $sub; Tag = $a.I; S = $a.S; Tint = (Get-Blend $th.Panel $appColors[$a.I].D $th.TintAmt) }

        $toggle = { $t = [string]$this.Tag; if (-not (Test-AppAvailable $t)) { return }; $chk = $cards[$t].Check; $chk.Checked = -not $chk.Checked }
        $card.Add_Click($toggle); $pic.Add_Click($toggle); $lbl.Add_Click($toggle); $sub.Add_Click($toggle)
        $c.Add_CheckedChanged({
            if (-not $state.Updating) { Update-SelLink }
            Paint-Cards; Update-Summary
        })
    }
    # Publisher is not part of Office LTSC 2024 (Microsoft retired it), so its tile is greyed out there.
    function Test-AppAvailable {
        param([string]$Tag)
        -not ($Tag -eq 'Publisher' -and $versions[$state.Ver].C -eq 'PerpetualVL2024')
    }
    function Paint-Cards {
        foreach ($k in $cards.Keys) {
            $cd = $cards[$k]
            $ok = Test-AppAvailable $k
            $cd.Card.BackColor = if ($cd.Check.Checked -and $ok) { $cd.Tint } else { $th.Panel }
            $cd.Card.Cursor = if ($ok) { 'Hand' } else { 'No' }
            $cd.Pic.Image = New-AppLogo $k 36 $(if ($ok) { 255 } else { 80 })
            $cd.Lbl.ForeColor = if ($ok) { $th.Text } else { $th.Dim }
            $cd.Sub.Text = if ($ok) { $cd.S } else { 'Not in 2024' }
            $cd.Card.Invalidate()
        }
    }
    # Unticks apps the chosen version does not include, then repaints.
    function Sync-Availability {
        foreach ($k in $cards.Keys) {
            if (-not (Test-AppAvailable $k) -and $cards[$k].Check.Checked) { $cards[$k].Check.Checked = $false }
        }
        Update-SelLink; Paint-Cards
    }
    function Update-SelLink {
        $selLink.Text = if (@($checks | Where-Object { -not $_.Checked -and (Test-AppAvailable ([string]$_.Tag)) }).Count -eq 0) { 'Clear all' } else { 'Select all' }
    }
    $selLink.Add_LinkClicked({
        $target = @($checks | Where-Object { -not $_.Checked -and (Test-AppAvailable ([string]$_.Tag)) }).Count -gt 0
        $state.Updating = $true
        foreach ($x in $checks) { $x.Checked = $target -and (Test-AppAvailable ([string]$x.Tag)) }
        $state.Updating = $false
        Update-SelLink; Paint-Cards; Update-Summary
    })
    Sync-Availability
    $y += 2 * $cardH + $gap + 26

    # ---- status, progress and buttons
    $track = New-Object System.Windows.Forms.Panel
    $track.Location = New-Object System.Drawing.Point($CX, $y)
    $track.Size = New-Object System.Drawing.Size($GW, 4)
    $track.BackColor = $th.Track
    $f.Controls.Add($track)
    $fill = New-Object System.Windows.Forms.Panel
    $fill.Location = New-Object System.Drawing.Point(0, 0)
    $fill.Size = New-Object System.Drawing.Size(0, 4)
    $fill.BackColor = $th.Accent
    $track.Controls.Add($fill)
    $y += 20

    $biW = 180; $bcW = 110
    $sb = New-Label $f $CX $y ($GW - $biW - $bcW - 30) 40 'Ready to install.' 9 'Regular' $th.Dim
    $sb.TextAlign = 'MiddleLeft'; $sb.AutoEllipsis = $true

    $bc = New-Object System.Windows.Forms.Button
    $bc.Text = 'Close'
    $bc.Location = New-Object System.Drawing.Point(($CX + $GW - $biW - 12 - $bcW), $y)
    $bc.Size = New-Object System.Drawing.Size($bcW, 40)
    $bc.Font = New-Object System.Drawing.Font($fnt, 9.5)
    $bc.FlatStyle = 'Flat'
    $bc.FlatAppearance.BorderColor = $th.Border
    $bc.FlatAppearance.MouseOverBackColor = $th.Hover
    $bc.BackColor = $th.Panel
    $bc.ForeColor = $th.Text
    $bc.Cursor = 'Hand'
    $f.Controls.Add($bc)

    $bi = New-Object System.Windows.Forms.Button
    $bi.Text = 'Install Office'
    $bi.Location = New-Object System.Drawing.Point(($CX + $GW - $biW), $y)
    $bi.Size = New-Object System.Drawing.Size($biW, 40)
    $bi.Font = New-Object System.Drawing.Font($fnt, 9.5, [System.Drawing.FontStyle]::Bold)
    $bi.FlatStyle = 'Flat'
    $bi.FlatAppearance.BorderSize = 0
    $bi.FlatAppearance.MouseOverBackColor = $th.AccentH
    $bi.BackColor = $th.Accent
    $bi.ForeColor = $white
    $bi.Cursor = 'Hand'
    $f.Controls.Add($bi)
    $FH = $y + 40 + 28

    $f.ClientSize = New-Object System.Drawing.Size($FW, $FH)
    $sd.Height = $FH
    $bt.Location = New-Object System.Drawing.Point(24, ($FH - 100))
    $sdFoot.Top = $FH - 56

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
        $sd.Invalidate()
        [System.Windows.Forms.Application]::DoEvents()
    }

    function Get-SelectedTags { @($checks | Where-Object { $_.Checked } | ForEach-Object { [string]$_.Tag }) }

    # The sidebar is the summary: each step shows what will be installed.
    function Update-Summary {
        $stepVal[0].Text = $versions[$state.Ver].Label -replace '^Office ', ''
        $stepVal[1].Text = "$(($langs | Where-Object { $_.Code -eq $state.Lang }).Name) ($($state.Lang))"
        $picked = Get-SelectedTags
        if ($picked.Count -eq 0) {
            $stepVal[2].Text = 'Nothing selected yet'
            $stepVal[2].ForeColor = $th.SideWarn
        } else {
            $names = @($picked | ForEach-Object { $t = $_; ($apps | Where-Object { $_.I -eq $t }).D })
            # Two lines at most: name the first three, count the rest.
            $stepVal[2].Text = if ($names.Count -gt 3) { "$(($names[0..2]) -join ', ') and $($names.Count - 3) more" } else { $names -join ', ' }
            $stepVal[2].ForeColor = $th.HeadDim
        }
        $stepVal[3].Text = "$arch-bit Windows, without activation"
    }
    Update-Summary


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

        $ask = "About to install:`n`n  Edition  : $($ver.Label)`n  Language : $lang`n  System   : $arch-bit`n  Apps     : $($sel -join ', ')`n`nOffice will be installed without activation. Continue?"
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
            $cp = Join-Path $odtTemp 'configuration.xml'
            Set-Content -Path $cp -Value (Get-ConfigurationXml -Ver $ver -Lang $lang -Selected $sel -Arch $arch) -Encoding UTF8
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
