<div align="center">

<img src="assets/icons/installer.svg" alt="Office Installer logo" width="84" height="84">

# Microsoft Office Installer

**Install Office LTSC 2024, 2021, 2019 or 2016 on Windows with one PowerShell command.**<br>
Graphical or console interface, no external dependencies, everything downloaded from Microsoft.

![Windows 10 | 11](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4?style=flat-square)
![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-012456?style=flat-square)
![Office 2016 to 2024](https://img.shields.io/badge/Office-2016%20to%202024-D83B01?style=flat-square)
![License MIT](https://img.shields.io/badge/License-MIT-555?style=flat-square)

<img src="assets/terminal.svg" alt="PowerShell running the installer command" width="760">

</div>

## About the Project

**Microsoft Office Installer** is a PowerShell tool that takes the work out of installing Office. It downloads Microsoft's official **Office Deployment Tool**, checks that it is signed by Microsoft, writes the XML configuration for you and lets Office download straight from Microsoft's servers. No ISO files, no extras, no third-party tools.

<table align="center">
  <tr>
    <td align="center" width="96"><img src="assets/icons/word.svg" width="44" alt=""><br><sub><b>Word</b></sub></td>
    <td align="center" width="96"><img src="assets/icons/excel.svg" width="44" alt=""><br><sub><b>Excel</b></sub></td>
    <td align="center" width="96"><img src="assets/icons/powerpoint.svg" width="44" alt=""><br><sub><b>PowerPoint</b></sub></td>
    <td align="center" width="96"><img src="assets/icons/outlook.svg" width="44" alt=""><br><sub><b>Outlook</b></sub></td>
    <td align="center" width="96"><img src="assets/icons/access.svg" width="44" alt=""><br><sub><b>Access</b></sub></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/icons/publisher.svg" width="44" alt=""><br><sub><b>Publisher</b></sub></td>
    <td align="center"><img src="assets/icons/onenote.svg" width="44" alt=""><br><sub><b>OneNote</b></sub></td>
    <td align="center"><img src="assets/icons/skype.svg" width="44" alt=""><br><sub><b>Skype for Business</b></sub></td>
    <td align="center"><img src="assets/icons/project.svg" width="44" alt=""><br><sub><b>Project</b>*</sub></td>
    <td align="center"><img src="assets/icons/visio.svg" width="44" alt=""><br><sub><b>Visio</b>*</sub></td>
  </tr>
</table>

<p align="center"><sub>* Project and Visio install as separate products next to Office. Publisher is not part of Office LTSC 2024.</sub></p>

### What you get

| | |
| --- | --- |
| **Pick your version** | Office LTSC Pro Plus 2024 and 2021, Office Pro Plus 2019 and 2016 |
| **Pick your language** | English, Spanish, French, German, Portuguese, Italian, Dutch, Polish, Russian, Japanese |
| **Pick your apps** | Install only what you need; the rest is left out of the configuration |
| **Safe download** | The Office Deployment Tool is checked for a valid Microsoft signature before it runs |
| **Clean up** | Temporary files are removed when the installer closes |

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
├── assets/                  Logos, favicon and the animated terminal (SVG)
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
