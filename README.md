<div align="center">

<img src="assets/logos/office.png" alt="Office Logo" width="88" height="88">

# Microsoft Office Installer

**Download and install Microsoft Office on Windows with a single PowerShell command.**

Office LTSC 2024, 2021, 2019 and 2016 &nbsp;·&nbsp; Graphical and console editions &nbsp;·&nbsp; No external dependencies

**English** &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; [Deutsch](README.de.md)

<br>

<img src="assets/logos/word.png" alt="Word" title="Microsoft Word" width="40" height="40">
&nbsp;&nbsp;
<img src="assets/logos/excel.png" alt="Excel" title="Microsoft Excel" width="40" height="40">
&nbsp;&nbsp;
<img src="assets/logos/powerpoint.png" alt="PowerPoint" title="Microsoft PowerPoint" width="40" height="40">
&nbsp;&nbsp;
<img src="assets/logos/outlook.png" alt="Outlook" title="Microsoft Outlook" width="40" height="40">
&nbsp;&nbsp;
<img src="assets/logos/access.png" alt="Access" title="Microsoft Access" width="40" height="40">
&nbsp;&nbsp;
<img src="assets/logos/publisher.png" alt="Publisher" title="Microsoft Publisher" width="40" height="40">
&nbsp;&nbsp;
<img src="assets/logos/onenote.png" alt="OneNote" title="Microsoft OneNote" width="40" height="40">
&nbsp;&nbsp;
<img src="assets/logos/skype.png" alt="Skype" title="Skype for Business" width="40" height="40">
&nbsp;&nbsp;
<img src="assets/logos/project.png" alt="Project" title="Microsoft Project" width="40" height="40">
&nbsp;&nbsp;
<img src="assets/logos/visio.png" alt="Visio" title="Microsoft Visio" width="40" height="40">

</div>

<br>

<p align="center">
<picture>
<source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png">
<img src="assets/screenshots/gui-light.png" alt="The graphical edition: version, language and app choices in one window" width="760">
</picture>
</p>

<br>

## How to Install

> [!IMPORTANT]
> Run PowerShell **as Administrator**. The scripts stop if they are not elevated.

### Option 1 · One command (recommended)

**1.** Open the **Start menu**, search for **PowerShell**, right-click it and choose **Run as administrator**.

**2.** Only the first time, and only if Windows blocks scripts:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

**3.** Run the edition you want.

**Graphical edition** · recommended

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

**Console edition**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### Option 2 · Run a local copy

Use this if you want to read the script before running it.

**1.** Download the repository with **Code → Download ZIP** and extract it, or clone it:

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
```

**2.** Open PowerShell as Administrator inside the folder.

**3.** Run the edition you want:

```powershell
.\install-gui.ps1    # graphical edition
.\install-cli.ps1    # console edition
```

### Option 3 · No questions (for technicians)

The console edition can take the version, language and apps in the command and install without asking anything:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
```

| Option | Values |
| --- | --- |
| `-Version` | `2024`, `2021`, `2019` or `2016` |
| `-Language` | `en-US`, `es-ES`, `fr-FR`, `de-DE`, `pt-BR`, `it-IT`, `nl-NL`, `pl-PL`, `ru-RU` or `ja-JP` |
| `-Apps` | `All`, or any of `Word`, `Excel`, `PowerPoint`, `Outlook`, `Access`, `Publisher`, `OneNote`, `SkypeForBusiness`, `Project`, `Visio` (Publisher is not available with 2024) |
| `-Force` | Closes open Office programs and removes an installed Office. Without it, the installer stops and changes nothing. |
| `-Silent` | Hides the Office setup window. |

All three of `-Version`, `-Language` and `-Apps` are required. Everything is checked before anything changes, and a wrong value stops with a message that lists the valid ones. With a local copy, use `.\install-cli.ps1 -Version 2024 ...`.

For deployment tools that read the exit code (0 = installed, 1 = failed or stopped), end the command with `; exit $LASTEXITCODE`:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps All -Force -Silent; exit $LASTEXITCODE"
```

> [!NOTE]
> The tool installs Office only. It does not activate it. Activate Office afterwards with your own product key or licence.

<br>

## System Requirements

<table>
  <tr>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/windows.svg" alt="" width="48" height="48"><br><b>Windows 10 or 11</b><br><sub>32-bit or 64-bit</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/powershell.svg" alt="" width="48" height="48"><br><b>PowerShell 5.1+</b><br><sub>Included with Windows</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/admin.svg" alt="" width="48" height="48"><br><b>Administrator</b><br><sub>Office installs for all users</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/disk.svg" alt="" width="48" height="48"><br><b>4 GB free</b><br><sub>On the system drive</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/network.svg" alt="" width="48" height="48"><br><b>Internet</b><br><sub>To Microsoft's servers</sub></td>
  </tr>
</table>

<br>

## FAQ

<details>
<summary><b>Does this activate Office?</b></summary>
<br>
No. The installer only installs Office. Activate it afterwards with your own product key or licence.
</details>

<details>
<summary><b>Why does it need Administrator rights?</b></summary>
<br>
Office is installed for every user of the PC, which Windows only allows with administrator rights. The scripts stop if PowerShell is not running as Administrator.
</details>

<details>
<summary><b>What does it check before installing?</b></summary>
<br>
Windows 10 or 11, at least 4 GB free on the system drive, a pending Windows restart, an older Office installed with the MSI installer, open Office programs and the Click-to-Run service. Nothing is downloaded or changed until the check passes.
</details>

<details>
<summary><b>Office is already installed. What happens?</b></summary>
<br>
The installer tells you and asks before doing anything. If you agree, it closes open Office programs and removes the current Click-to-Run Office before installing the new version. Nothing is removed without your confirmation.
</details>

<details>
<summary><b>Why can't I pick Publisher with Office LTSC 2024?</b></summary>
<br>
Microsoft retired Publisher and left it out of Office LTSC 2024. When you choose 2024, the graphical edition greys out the Publisher tile and the command line edition marks it as unavailable. It is still there for 2021, 2019 and 2016.
</details>

<details>
<summary><b>Why is Office 2013 not offered?</b></summary>
<br>
It needs a retired version of the Office Deployment Tool and is out of support.
</details>

<details>
<summary><b>Something went wrong. Where do I look?</b></summary>
<br>
Every step is written to a log file in your temp folder. The <a href="docs/troubleshooting.md">troubleshooting guide</a> lists the common errors and how to fix them.
</details>

<br>

## Project Structure

```text
Microsoft-Office-Installer/
├── install-gui.ps1          Graphical installer (WinForms)
├── install-cli.ps1          Console installer (step-by-step prompts, or no questions)
├── index.html               Multilingual project page (GitHub Pages)
├── assets/                  Office and app logos, contact and requirement icons, screenshots, share image, favicon
├── tests/                   Checks for the configuration file and the unattended options, run in CI
├── docs/                    Architecture, decision records (ADR), troubleshooting
├── .github/                 Issue and pull request templates, CI workflows
├── CHANGELOG.md             Version history
├── CONTRIBUTING.md          How to contribute
├── SECURITY.md              How to report vulnerabilities
├── CODE_OF_CONDUCT.md       Community guidelines
├── LICENSE                  MIT License
└── README.md                This file (README.es.md, README.fr.md and README.de.md in Spanish, French and German)
```

<br>

## Contact

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.2 &nbsp;·&nbsp; MIT License</sub><br>
  <sub>App icons by <a href="https://icons8.com">Icons8</a>. Microsoft Office and its app names and logos are trademarks of Microsoft.</sub>
</div>
