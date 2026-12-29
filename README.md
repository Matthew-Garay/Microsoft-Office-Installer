<div align="center">

<img src="assets/logos/office.png" alt="Office logo" width="88" height="88">

# Microsoft Office Installer

**Install Office 2024, 2021, 2019 or 2016 on Windows straight from Microsoft's servers with one PowerShell command, in a window or in the console.**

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

<table>
  <tr>
    <td width="33%" valign="top"><a href="#option-1--one-command-recommended"><b>1 · One command</b></a><br><sub>For most people. Paste one line into PowerShell and choose everything in a window.</sub></td>
    <td width="33%" valign="top"><a href="#option-2--run-a-local-copy"><b>2 · Local copy</b></a><br><sub>Read the script before you run it.</sub></td>
    <td width="33%" valign="top"><a href="#option-3--no-questions-for-technicians"><b>3 · No questions</b></a><br><sub>For technicians: version, language and apps in the command, with no prompts.</sub></td>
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

### ![required](https://img.shields.io/badge/required-0078D4?style=flat-square) `-Version`

**Values** &nbsp; `2024` `2021` `2019` `2016`

The Office version to install.

### ![required](https://img.shields.io/badge/required-0078D4?style=flat-square) `-Language`

**Values** &nbsp; `en-US` `es-ES` `fr-FR` `de-DE` `pt-BR` `it-IT` `nl-NL` `pl-PL` `ru-RU` `ja-JP`

The language of the Office installation.

### ![required](https://img.shields.io/badge/required-0078D4?style=flat-square) `-Apps`

**Values** &nbsp; `All` `Word` `Excel` `PowerPoint` `Outlook` `Access` `Publisher` `OneNote` `SkypeForBusiness` `Project` `Visio`

Publisher is not available with 2024.

### ![optional](https://img.shields.io/badge/optional-6E7681?style=flat-square) `-Force`

Closes open Office programs and removes an installed Office. Without it, the installer stops and changes nothing.

### ![optional](https://img.shields.io/badge/optional-6E7681?style=flat-square) `-Silent`

Hides the Office setup window.

> [!NOTE]
> The three required options are checked before anything changes. A wrong value stops the installer with the list of valid values. With a local copy, use `.\install-cli.ps1 -Version 2024 ...`.

## Requirements

### <img src="assets/requirements/windows.svg" alt="" width="28" height="28"> Windows 10 or 11

- 32-bit or 64-bit.
- Check with `winver`.

### <img src="assets/requirements/powershell.svg" alt="" width="28" height="28"> PowerShell 5.1 or later

- Included with Windows 10 and 11.
- Check with `$PSVersionTable.PSVersion`.

### <img src="assets/requirements/admin.svg" alt="" width="28" height="28"> Administrator rights

- The PowerShell window title starts with *Administrator:*.
- Office is installed for every user of the PC.

### <img src="assets/requirements/disk.svg" alt="" width="28" height="28"> 4 GB free on the system drive

- Usually `C:`. Checked before anything is downloaded.
- Check with `Get-PSDrive C`.

### <img src="assets/requirements/network.svg" alt="" width="28" height="28"> Internet connection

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

[![Project page](https://img.shields.io/badge/Project_page-0078D4?style=for-the-badge&logo=githubpages&logoColor=white)](https://matthew-garay.github.io/Microsoft-Office-Installer/)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Matthew-Garay)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/matthewgarayperez/)
[![Gmail](https://img.shields.io/badge/Gmail-EA4335?style=for-the-badge&logo=gmail&logoColor=white)](mailto:1911.garay.perez@gmail.com)

<br>

---

<sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.3 &nbsp;·&nbsp; MIT License</sub><br>
<sub>Icons by <a href="https://icons8.com">Icons8</a>. Microsoft Office and its app names are trademarks of Microsoft.</sub>

</div>
