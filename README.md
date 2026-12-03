<div align="center">

<img src="https://img.icons8.com/color/96/microsoft-office-2019.png" alt="Office Logo" class="logo-office" width="80" height="80">

# Microsoft Office Installer

 </div>

<p align="center">
  <b>A tool for Windows that allows downloading and deploying Microsoft Office (from LTSC 2024 down to 2016) through a single PowerShell command; it includes both graphical and console interfaces and requires no external dependencies.</b>
</p>
 
## About the Project

**Microsoft Office Installer** is an automated and modern solution developed in PowerShell that completely simplifies the deployment of Microsoft productivity suites for home or professional environments on Windows systems.

<p align="center">
  <img src="https://img.icons8.com/color/48/microsoft-word-2019.png" alt="Word" title="Microsoft Word" width="40" height="40">
  &nbsp;&nbsp;
  <img src="https://img.icons8.com/color/48/microsoft-excel-2019.png" alt="Excel" title="Microsoft Excel" width="40" height="40">
  &nbsp;&nbsp;
  <img src="https://img.icons8.com/color/48/microsoft-powerpoint-2019.png" alt="PowerPoint" title="Microsoft PowerPoint" width="40" height="40">
  &nbsp;&nbsp;
  <img src="https://img.icons8.com/color/48/microsoft-outlook-2019.png" alt="Outlook" title="Microsoft Outlook" width="40" height="40">
  &nbsp;&nbsp;
  <img src="https://img.icons8.com/color/48/microsoft-access-2019.png" alt="Access" title="Microsoft Access" width="40" height="40">
  &nbsp;&nbsp;
  <img src="https://img.icons8.com/color/48/microsoft-publisher-2019.png" alt="Publisher" title="Microsoft Publisher" width="40" height="40">
  &nbsp;&nbsp;
  <img src="https://img.icons8.com/color/48/microsoft-onenote-2019.png" alt="OneNote" title="Microsoft OneNote" width="40" height="40">
  &nbsp;&nbsp;
  <img src="https://img.icons8.com/color/48/skype.png" alt="Skype" title="Skype for Business" width="40" height="40">
  &nbsp;&nbsp;
  <img src="https://img.icons8.com/color/48/microsoft-project-2019.png" alt="Project" title="Microsoft Project" width="40" height="40">
  &nbsp;&nbsp;
  <img src="https://img.icons8.com/color/48/microsoft-visio-2019.png" alt="Visio" title="Microsoft Visio" width="40" height="40">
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

**Office is already installed. What happens?**
The installer shows a warning. Installing a second version next to an existing one can fail, so consider removing the old one first.

**Why is Publisher skipped with Office LTSC 2024?**
Publisher is not part of Office LTSC 2024, so the installer skips it and shows a notice.

**Why is Office 2013 not offered?**
It needs a retired version of the Office Deployment Tool and is out of support.

---

## Contact

<div align="center">

[![Gmail](https://skillicons.dev/icons?i=gmail)](mailto:1911.garay.perez@gmail.com "Gmail")&nbsp;&nbsp;&nbsp;[![GitHub](https://skillicons.dev/icons?i=github)](https://github.com/Matthew-Garay "GitHub")&nbsp;&nbsp;&nbsp;[![LinkedIn](https://skillicons.dev/icons?i=linkedin)](https://www.linkedin.com/in/matthewgarayperez/ "LinkedIn")

</div>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.0.0 &nbsp;·&nbsp; MIT License</sub>
</div>
