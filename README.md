<div align="center">

<img src="assets/logos/office.png" alt="Office logo" width="88" height="88">

# Microsoft Office Installer

**Install Microsoft Office on Windows with one PowerShell command.**

![Windows 10 | 11](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4?logo=windows&logoColor=white)
![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)
![MIT License](https://img.shields.io/badge/License-MIT-green)

<br>

**English** &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; [Deutsch](README.de.md) &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; [العربية](README.ar.md) &nbsp;·&nbsp; [हिन्दी](README.hi.md)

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

<br>
<br>

<table>
  <tr>
    <td colspan="2" align="center"><a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="Project page" width="780"></a></td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="Graphical edition" width="380"></picture><br><sub><b>Graphical</b></sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="Console edition" width="380"><br><sub><b>Console</b></sub></td>
  </tr>
</table>

</div>

<br>

## Metadata and SEO

- **Title:** Microsoft Office Installer
- **Description:** Install Office 2024, 2021, 2019 or 2016 on Windows straight from Microsoft's servers with one PowerShell command, in a window or in the console.
- **Canonical URL:** `https://matthew-garay.github.io/Microsoft-Office-Installer/` (`<link rel="canonical">` in `index.html`).
- **Limit:** the metadata of the project page is in English only. The project has no URL per language, so search engines index one version. The other languages are reached through the language menu on the page.
- **To scale to real i18n:** add one route per language (for example `/es/` or `/ar/`), add `<link rel="alternate" hreflang="…">` on every route pointing to all the others, and give each route its own canonical URL.

## About the project

Microsoft Office Installer downloads Office with Microsoft's official Office Deployment Tool and installs it on Windows with one PowerShell command. It has a graphical edition, a console edition and an unattended mode for technicians. It installs Office only. It does not activate it.

## How to install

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

The console edition can take the version, language and apps in the command and install without asking anything. The values are explained in [Options](#options).

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
```

For deployment tools that read the exit code (0 = installed, 1 = failed or stopped), end the command with `; exit $LASTEXITCODE`:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps All -Force -Silent; exit $LASTEXITCODE"
```

> [!NOTE]
> The tool installs Office only. It does not activate it. Activate Office afterwards with your own product key or licence.

## Options

### `-Version` · required

- Values: `2024` · `2021` · `2019` · `2016`
- The Office version to install.

### `-Language` · required

- Values: `en-US` · `es-ES` · `fr-FR` · `de-DE` · `pt-BR` · `it-IT` · `nl-NL` · `pl-PL` · `ru-RU` · `ja-JP`
- The language of the Office installation.

### `-Apps` · required

- `All`, or any of: `Word` · `Excel` · `PowerPoint` · `Outlook` · `Access` · `Publisher` · `OneNote` · `SkypeForBusiness` · `Project` · `Visio`
- Publisher is not available with 2024.

### `-Force` · optional

- Closes open Office programs and removes an installed Office.
- Without it, the installer stops and changes nothing.

### `-Silent` · optional

- Hides the Office setup window.

> [!NOTE]
> The three required options are checked before anything changes. A wrong value stops the installer with the list of valid values. With a local copy, use `.\install-cli.ps1 -Version 2024 ...`.

## Requirements

### Windows 10 or 11

- 32-bit or 64-bit.
- Check with `winver`.

### PowerShell 5.1 or later

- Included with Windows 10 and 11.
- Check with `$PSVersionTable.PSVersion`.

### Administrator rights

- The PowerShell window title starts with *Administrator:*.
- Office is installed for every user of the PC.

### 4 GB free on the system drive

- Usually `C:`. Checked before anything is downloaded.
- Check with `Get-PSDrive C`.

### Internet connection

- Office is downloaded from Microsoft's servers.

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

**Does it activate Office?**
No. Activate it afterwards with your own product key or licence.

**Why does it need Administrator rights?**
Windows installs Office for every user only when the installer runs with administrator rights.

**Office is already installed. What happens?**
The installer asks first. If you agree, it closes Office and removes the current version. Nothing is removed without your confirmation.

**Why is Publisher missing for 2024?**
Microsoft retired Publisher from Office LTSC 2024. It is still available for 2021, 2019 and 2016.

**Which versions are still supported?**
Microsoft's [end-of-support page](https://learn.microsoft.com/en-us/microsoft-365-apps/end-of-support/resources) lists Office LTSC 2021 until October 13, 2026, and Office 2019 and 2016 until October 14, 2025. Office LTSC 2024 has a mainstream end date of 10/10/2029 06:59:59 PT on its [lifecycle page](https://learn.microsoft.com/en-us/lifecycle/products/office-ltsc-2024).

**Reminder:** review the Office 2024 information in this document before October 2029.

**Where is the verification hash?**
**PENDING.** The SHA-256 of the scripts is not published yet. Until it is, read the script before you run it (Option 2).

**Something went wrong?**
Every step is logged in your temp folder. See the [troubleshooting guide](docs/troubleshooting.md).

## Contact

<div align="center">

**[Project page](https://matthew-garay.github.io/Microsoft-Office-Installer/)** &nbsp;·&nbsp; [GitHub](https://github.com/Matthew-Garay) &nbsp;·&nbsp; [LinkedIn](https://www.linkedin.com/in/matthewgarayperez/) &nbsp;·&nbsp; [Gmail](mailto:1911.garay.perez@gmail.com)

<br>

---

<sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.3 &nbsp;·&nbsp; MIT License</sub><br>
<sub>Icons by <a href="https://icons8.com">Icons8</a>. Microsoft Office and its app names are trademarks of Microsoft.</sub>

</div>
