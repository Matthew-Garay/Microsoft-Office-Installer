<div align="center">

<img src="https://img.icons8.com/color/96/microsoft-office-2019.png" alt="Microsoft Office logo" width="80" height="80">

# Microsoft Office Installer

**Install Microsoft Office LTSC and Professional Plus on Windows with a single PowerShell command.**

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4?logo=windows&logoColor=white)

[Quick start](#quick-start) · [Supported versions](#supported-versions) · [How it works](#how-it-works) · [FAQ](#faq)

</div>

---

## About

Microsoft Office Installer is a PowerShell tool that downloads the official **Office Deployment Tool (ODT)** from Microsoft and uses it to install the Office edition you choose. It ships with two interfaces:

- **GUI**: a graphical window with light and dark themes, several languages and a progress view.
- **CLI**: a step-by-step console wizard that works in any PowerShell window.

It has no external dependencies: everything it needs is already included in Windows.

> **Note:** this tool installs Office only. It does **not** activate it, and it does not include a license. You need a valid product key or licence to activate Office after installation.

## Features

- Installs Office directly from Microsoft's servers, not from third-party mirrors.
- Checks the digital signature of the downloaded ODT before running it.
- Lets you choose the Office version, the language and the apps to install (Word, Excel, PowerPoint, Outlook, Access, Publisher, OneNote, Skype for Business, Project and Visio).
- Warns you if Office is already installed on the computer.

## Supported versions

| Edition | Channel | Included in the GUI and CLI |
| --- | --- | --- |
| Office LTSC Professional Plus 2024 | Volume licence (LTSC) | Yes |
| Office LTSC Professional Plus 2021 | Volume licence (LTSC) | Yes |
| Office Professional Plus 2019 | Volume licence | Yes |
| Office Professional Plus 2016 | Retail | Yes |

Office 2013 is not offered because it needs a retired version of the ODT and is out of support.

> Publisher is not part of Office LTSC 2024. If you select it with that version, the installer skips it and shows a notice.

## Requirements

| Requirement | Details |
| --- | --- |
| Operating system | Windows 10 or Windows 11 |
| PowerShell | Version 5.1 or later (included with Windows) |
| Permissions | Administrator rights (the scripts stop if they are not elevated) |
| Internet connection | Needed to download the ODT and the Office files from Microsoft |

## Quick start

1. Open the **Start menu**, search for **PowerShell**, right-click it and choose **Run as administrator**.
2. *(Only if your system blocks scripts)* allow scripts for your user:

   ```powershell
   Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
   ```

3. Run one of the following commands:

   **Graphical interface (recommended):**

   ```powershell
   irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
   ```

   **Console interface:**

   ```powershell
   irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
   ```

### Run a local copy

1. Download the repository as a ZIP file (**Code → Download ZIP**) and extract it.
2. Open PowerShell as Administrator in the extracted folder.
3. Run the script you want:

   ```powershell
   .\install-gui.ps1
   ```

   or

   ```powershell
   .\install-cli.ps1
   ```

## How it works

1. The script checks that it is running as Administrator.
2. It downloads the Office Deployment Tool from Microsoft and checks its digital signature.
3. It extracts the ODT to a temporary folder.
4. It writes a `configuration.xml` file with the edition, language and apps you selected.
5. It runs `setup.exe /configure` with that file, which downloads and installs Office from Microsoft.

## Project structure

```text
Microsoft-Office-Installer/
├── install-gui.ps1   Graphical installer (WinForms window)
├── install-cli.ps1   Console installer (step-by-step wizard)
├── index.html        Project web page (GitHub Pages)
├── LICENSE           MIT License
└── README.md         This documentation
```

## FAQ

**Does this activate Office?**
No. Activation is a separate step. Use your own product key or licence after installing.

**Office is already installed. What happens?**
The installer warns you. Installing a second version next to an existing one can fail, so consider uninstalling the old version first.

**The script will not run.**
Check that PowerShell is running as Administrator and that the execution policy allows scripts (see [Quick start](#quick-start)). If your network blocks Microsoft downloads, the installation cannot complete.

## License

Distributed under the MIT License. See [LICENSE](LICENSE) for details.

This project is not affiliated with or endorsed by Microsoft. Microsoft Office is a trademark of Microsoft Corporation.

## Contact

<div align="center">

[![Gmail](https://skillicons.dev/icons?i=gmail)](mailto:1911.garay.perez@gmail.com "Gmail")&nbsp;&nbsp;&nbsp;[![GitHub](https://skillicons.dev/icons?i=github)](https://github.com/Matthew-Garay "GitHub")&nbsp;&nbsp;&nbsp;[![LinkedIn](https://skillicons.dev/icons?i=linkedin)](https://www.linkedin.com/in/matthewgarayperez/ "LinkedIn")

</div>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> · Version 2.0 · MIT License · © 2026 Matthew Garay</sub>
</div>
