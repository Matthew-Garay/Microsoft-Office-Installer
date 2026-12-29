<div align="center">

<img src="assets/logos/office.png" alt="Office logo" width="88" height="88">

# Microsoft Office Installer

**Microsoft Office Installer downloads Office with Microsoft's official Office Deployment Tool and installs it on Windows with one PowerShell command. It has a graphical edition, a console edition and an unattended mode for technicians. It installs Office only. It does not activate it.**

<br>

**English** &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; [Deutsch](README.de.md) &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; [العربية](README.ar.md) &nbsp;·&nbsp; [हिन्दी](README.hi.md)

<br>

<table>
  <tr>
    <td align="center" valign="top" width="96"><img src="assets/logos/word.png" alt="Word" width="48" height="48"><br><sub>Word</sub></td>
    <td align="center" valign="top" width="96"><img src="assets/logos/excel.png" alt="Excel" width="48" height="48"><br><sub>Excel</sub></td>
    <td align="center" valign="top" width="96"><img src="assets/logos/powerpoint.png" alt="PowerPoint" width="48" height="48"><br><sub>PowerPoint</sub></td>
    <td align="center" valign="top" width="96"><img src="assets/logos/outlook.png" alt="Outlook" width="48" height="48"><br><sub>Outlook</sub></td>
    <td align="center" valign="top" width="96"><img src="assets/logos/access.png" alt="Access" width="48" height="48"><br><sub>Access</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="96"><img src="assets/logos/publisher.png" alt="Publisher" width="48" height="48"><br><sub>Publisher</sub></td>
    <td align="center" valign="top" width="96"><img src="assets/logos/onenote.png" alt="OneNote" width="48" height="48"><br><sub>OneNote</sub></td>
    <td align="center" valign="top" width="96"><img src="assets/logos/skype.png" alt="Skype for Business" width="48" height="48"><br><sub>Skype for Business</sub></td>
    <td align="center" valign="top" width="96"><img src="assets/logos/project.png" alt="Project" width="48" height="48"><br><sub>Project</sub></td>
    <td align="center" valign="top" width="96"><img src="assets/logos/visio.png" alt="Visio" width="48" height="48"><br><sub>Visio</sub></td>
  </tr>
</table>

<br>

<p align="center">
  <a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="Project page" width="900"></a><br>
  <sub><b>Project page</b> · copy the install command</sub>
</p>

<table>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="Graphical edition" width="480"></picture><br><sub><b>Graphical edition</b> · version, language and apps in one window</sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="Console edition" width="480"><br><sub><b>Console edition</b> · step by step in PowerShell</sub></td>
  </tr>
</table>

</div>

<br>

## How to install

<table>
  <tr>
    <td width="33%" valign="top"><a href="#option-1--one-command-recommended"><b>1 · One command</b></a><br><sub>For most people. Paste one line into PowerShell and choose everything in a window.</sub></td>
    <td width="33%" valign="top"><a href="#option-2--run-a-local-copy"><b>2 · Local copy</b></a><br><sub>Read the script before you run it.</sub></td>
    <td width="33%" valign="top"><a href="#option-3--no-questions-for-technicians"><b>3 · No questions</b></a><br><sub>For technicians: version, language and apps in the command, with no prompts.</sub></td>
  </tr>
</table>

<br>

> [!IMPORTANT]
> Run PowerShell **as Administrator**. The scripts stop if they are not elevated.

### Option 1 · One command (recommended)

#### 1. Open PowerShell as administrator

Open the **Start menu**, search for **PowerShell**, right-click it and choose **Run as administrator**.

#### 2. Allow scripts (first time only)

Only if Windows blocks scripts:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

#### 3. Run the edition you want

**Graphical edition · recommended**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

**Console edition**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### Option 2 · Run a local copy

Use this if you want to read the script before you run it.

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

The console edition can take the version, language and apps in the command and install without asking anything.

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
```

For deployment tools that read the exit code (0 = installed, 1 = failed or stopped), end the command with `; exit $LASTEXITCODE`:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps All -Force -Silent; exit $LASTEXITCODE"
```

## Requirements

<table>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/windows.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Windows 10 or 11</b><br><sub>32-bit or 64-bit.</sub><br><sub>Check with <code>winver</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/powershell.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>PowerShell 5.1 or later</b><br><sub>Included with Windows 10 and 11.</sub><br><sub>Check with <code>$PSVersionTable.PSVersion</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/admin.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Administrator rights</b><br><sub>The PowerShell window title starts with <i>Administrator:</i>.</sub><br><sub>Office is installed for every user of the PC.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/disk.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>4 GB free on the system drive</b><br><sub>Usually <code>C:</code>. Checked before anything is downloaded.</sub><br><sub>Check with <code>Get-PSDrive C</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/network.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Internet connection</b><br><sub>Office is downloaded from Microsoft's servers.</sub></td>
  </tr>
</table>

### Screen reader check (project page)

- Pressing **Copy** on the project page announces "Copied" through an `aria-live` region.
- Status: **PENDING**. The test with a screen reader (NVDA or Narrator) has not been recorded yet.

## Project structure

```text
Microsoft-Office-Installer/
├── install-gui.ps1 · install-cli.ps1   installers: graphical and console
├── index.html                          project page (GitHub Pages)
├── README*.md                          documentation in 7 languages
├── assets/                             logos, screenshots, icons, flags
├── docs/                               architecture, troubleshooting, decisions (ADR)
├── tests/                              configuration tests
└── .github/                            templates and CI workflows
```

Root files: `CHANGELOG.md` · `CONTRIBUTING.md` · `CODE_OF_CONDUCT.md` · `SECURITY.md` · `LICENSE` · `.gitignore` · `.markdownlint.jsonc`

## FAQ

<details>
<summary><b>Does it activate Office?</b></summary>

No. Activate it afterwards with your own product key or licence.

</details>

<details>
<summary><b>Why does it need Administrator rights?</b></summary>

Windows installs Office for every user only when the installer runs with administrator rights.

</details>

<details>
<summary><b>Office is already installed. What happens?</b></summary>

The installer asks first. If you agree, it closes Office and removes the current version. Nothing is removed without your confirmation.

</details>

<details>
<summary><b>Why is Publisher missing for 2024?</b></summary>

Microsoft retired Publisher from Office LTSC 2024. It is still available for 2021, 2019 and 2016.

</details>

<details>
<summary><b>Which versions are still supported?</b></summary>

Microsoft's [end-of-support page](https://learn.microsoft.com/en-us/microsoft-365-apps/end-of-support/resources) lists Office LTSC 2021 until October 13, 2026, and Office 2019 and 2016 until October 14, 2025. Office LTSC 2024 has a mainstream end date of 10/10/2029 06:59:59 PT on its [lifecycle page](https://learn.microsoft.com/en-us/lifecycle/products/office-ltsc-2024).

**Reminder:** review the Office 2024 information in this document before October 2029.

</details>

<details>
<summary><b>Where is the verification hash?</b></summary>

**PENDING.** The SHA-256 of the scripts is not published yet. Until it is, read the script before you run it (Option 2).

</details>

<details>
<summary><b>Something went wrong?</b></summary>

Every step is logged in your temp folder. See the [troubleshooting guide](docs/troubleshooting.md).

</details>

## Contact

<div align="center">

<a href="https://matthew-garay.github.io/Microsoft-Office-Installer/" title="Project page"><img src="assets/contact/web.svg" alt="Project page" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>

<br>

---

<sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.3 &nbsp;·&nbsp; MIT License</sub><br>
<sub>Icons by <a href="https://icons8.com">Icons8</a>. Microsoft Office and its app names are trademarks of Microsoft.</sub>

</div>
