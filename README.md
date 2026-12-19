<div align="center">

<img src="assets/logos/office.png" alt="Office Logo" width="80" height="80">

# Microsoft Office Installer

**Download and install Microsoft Office (LTSC 2024 down to 2016) on Windows with a single PowerShell command.**<br>
Graphical and console editions, no external dependencies.

[Project page](https://matthew-garay.github.io/Microsoft-Office-Installer/) &nbsp;·&nbsp; [Troubleshooting](docs/troubleshooting.md) &nbsp;·&nbsp; [Changelog](CHANGELOG.md)

</div>

## About the Project

**Microsoft Office Installer** is an automated and modern solution developed in PowerShell that completely simplifies the deployment of Microsoft productivity suites for home or professional environments on Windows systems.

<p align="center">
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
</p>

---

## How to Install

> Run PowerShell **as Administrator**. The scripts stop if they are not elevated.

### Option 1: One command (recommended)

1. Open the **Start menu**, search for **PowerShell**, right-click it and choose **Run as administrator**.
2. *(Only if your system blocks scripts; first time only)*

   ```powershell
   Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
   ```

3. Run the edition you want:

   **Graphical edition (recommended)**

   ```powershell
   irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
   ```

   **Console edition**

   ```powershell
   irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
   ```

### Option 2: Run a local copy

Use this option if you want to read the script before running it.

1. Download the repository: **Code → Download ZIP**, then extract it. (Or run `git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git`.)
2. Open PowerShell as Administrator inside the extracted folder.
3. Run the edition you want:

   ```powershell
   .\install-gui.ps1
   ```

   ```powershell
   .\install-cli.ps1
   ```

> The tool installs Office only. It does not activate it. Activate Office afterwards with your own product key or licence.

---

## System Requirements

| Requirement | Details |
| --- | --- |
| Operating system | Windows 10 or Windows 11 (32-bit or 64-bit) |
| PowerShell | Windows PowerShell 5.1 or later (included with Windows) |
| Permissions | Administrator rights |
| Network | Access to `microsoft.com` and `download.microsoft.com` |

---

## Project Structure

```text
Microsoft-Office-Installer/
├── install-gui.ps1          Graphical installer (WinForms)
├── install-cli.ps1          Console installer (step-by-step prompts)
├── index.html               Multilingual project page (GitHub Pages)
├── assets/                  Office and app logos, contact icons, favicon
├── docs/                    Architecture, decision records (ADR), troubleshooting
├── .github/                 Issue and pull request templates, CI workflows
├── CHANGELOG.md             Version history
├── CONTRIBUTING.md          How to contribute
├── SECURITY.md              How to report vulnerabilities
├── CODE_OF_CONDUCT.md       Community guidelines
├── LICENSE                  MIT License
└── README.md                This file
```

---

## FAQ

**Does this activate Office?**
No. The installer only installs Office. Activate it afterwards with your own product key or licence.

**Why does it need Administrator rights?**
The scripts stop if PowerShell is not running as Administrator, because Office is deployed system-wide.

**What does it check before installing?**
Windows 10 or 11, at least 4 GB free on the system drive, a pending Windows restart, an older Office installed with the MSI installer, open Office programs and the Click-to-Run service. Nothing is downloaded or changed until the check passes.

**Office is already installed. What happens?**
The installer tells you and asks before doing anything. If you agree, it closes open Office programs and removes the current Click-to-Run Office before installing the new version. Nothing is removed without your confirmation.

**Why is Publisher skipped with Office LTSC 2024?**
Publisher is not part of Office LTSC 2024, so the installer skips it and shows a notice.

**Why is Office 2013 not offered?**
It needs a retired version of the Office Deployment Tool and is out of support.

---

## Contact

<div align="center">

[![Gmail](https://skillicons.dev/icons?i=gmail)](mailto:1911.garay.perez@gmail.com "Gmail")&nbsp;&nbsp;&nbsp;[![GitHub](https://skillicons.dev/icons?i=github)](https://github.com/Matthew-Garay "GitHub")&nbsp;&nbsp;&nbsp;[![LinkedIn](https://skillicons.dev/icons?i=linkedin)](https://www.linkedin.com/in/matthewgarayperez/ "LinkedIn")

**Matthew Garay** · [1911.garay.perez@gmail.com](mailto:1911.garay.perez@gmail.com)

</div>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.2.3 &nbsp;·&nbsp; MIT License</sub><br>
  <sub>App icons by <a href="https://icons8.com">Icons8</a>. Microsoft Office and its app names and logos are trademarks of Microsoft.</sub>
</div>
