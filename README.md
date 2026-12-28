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

<table>
  <tr>
    <td colspan="2" align="center"><a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="The project page with the install command ready to copy" width="780"></a><br><sub><b>Project page</b> · copy the command, in four languages</sub></td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="The graphical edition: version, language and apps in one window" width="380"></picture><br><sub><b>Graphical edition</b> · version, language and apps in one window</sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="The console edition asking which apps to install" width="380"><br><sub><b>Console edition</b> · step by step in PowerShell</sub></td>
  </tr>
</table>

<br>

## How to Install

<table>
  <tr>
    <td width="33%" valign="top"><a href="#option-1--one-command-recommended"><b>1 · One command</b></a><br><sub>For most people. Paste one line into PowerShell and choose everything in a window.</sub></td>
    <td width="33%" valign="top"><a href="#option-2--run-a-local-copy"><b>2 · Local copy</b></a><br><sub>Read the script before you run it.</sub></td>
    <td width="33%" valign="top"><a href="#option-3--no-questions-for-technicians"><b>3 · No questions</b></a><br><sub>For technicians: version, language and apps in the command, with no prompts.</sub></td>
  </tr>
</table>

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

<table>
  <tr>
    <th align="left" width="130">Option</th>
    <th align="left">Values</th>
  </tr>
  <tr>
    <td><code>-Version</code></td>
    <td><code>2024</code>, <code>2021</code>, <code>2019</code> or <code>2016</code></td>
  </tr>
  <tr>
    <td><code>-Language</code></td>
    <td><code>en-US</code>, <code>es-ES</code>, <code>fr-FR</code>, <code>de-DE</code>, <code>pt-BR</code>, <code>it-IT</code>, <code>nl-NL</code>, <code>pl-PL</code>, <code>ru-RU</code> or <code>ja-JP</code></td>
  </tr>
  <tr>
    <td><code>-Apps</code></td>
    <td><code>All</code>, or any of <code>Word</code>, <code>Excel</code>, <code>PowerPoint</code>, <code>Outlook</code>, <code>Access</code>, <code>Publisher</code>, <code>OneNote</code>, <code>SkypeForBusiness</code>, <code>Project</code>, <code>Visio</code> (Publisher is not available with 2024)</td>
  </tr>
  <tr>
    <td><code>-Force</code></td>
    <td>Closes open Office programs and removes an installed Office. Without it, the installer stops and changes nothing.</td>
  </tr>
  <tr>
    <td><code>-Silent</code></td>
    <td>Hides the Office setup window.</td>
  </tr>
</table>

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
    <th></th>
    <th align="left">Requirement</th>
    <th align="left">Details</th>
    <th align="left">How to check</th>
  </tr>
  <tr>
    <td align="center" width="56"><img src="assets/requirements/windows.svg" alt="" width="32" height="32"></td>
    <td><b>Windows 10 or 11</b></td>
    <td>32-bit or 64-bit. If a 32-bit Office is already installed, the new one is 32-bit too.</td>
    <td><code>winver</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/powershell.svg" alt="" width="32" height="32"></td>
    <td><b>PowerShell 5.1 or later</b></td>
    <td>Included with Windows 10 and 11.</td>
    <td><code>$PSVersionTable.PSVersion</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/admin.svg" alt="" width="32" height="32"></td>
    <td><b>Administrator rights</b></td>
    <td>Office is installed for every user of the PC.</td>
    <td>The PowerShell title starts with <i>Administrator:</i></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/disk.svg" alt="" width="32" height="32"></td>
    <td><b>4 GB free</b></td>
    <td>On the system drive, usually C:. Checked before anything is downloaded.</td>
    <td><code>Get-PSDrive C</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/network.svg" alt="" width="32" height="32"></td>
    <td><b>Internet connection</b></td>
    <td>Office is downloaded straight from Microsoft's servers.</td>
    <td>Open microsoft.com in a browser</td>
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

<table>
  <tr>
    <th colspan="2" align="left">Installers</th>
  </tr>
  <tr>
    <td width="300"><a href="install-gui.ps1"><code>install-gui.ps1</code></a></td>
    <td>Graphical edition: one window with the version, language and apps</td>
  </tr>
  <tr>
    <td><a href="install-cli.ps1"><code>install-cli.ps1</code></a></td>
    <td>Console edition: step by step, or with no questions</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Project page</th>
  </tr>
  <tr>
    <td><a href="index.html"><code>index.html</code></a></td>
    <td>The <a href="https://matthew-garay.github.io/Microsoft-Office-Installer/">project page</a> on GitHub Pages, in English, Spanish, French and German</td>
  </tr>
  <tr>
    <td><a href="assets"><code>assets/</code></a></td>
    <td>Office and app logos, screenshots, contact and requirement icons, share image, favicon</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Tests and CI</th>
  </tr>
  <tr>
    <td><a href="tests/config-xml.Tests.ps1"><code>tests/config-xml.Tests.ps1</code></a></td>
    <td>Checks the configuration file both editions send to Office setup</td>
  </tr>
  <tr>
    <td><a href="tests/cli-unattended.Tests.ps1"><code>tests/cli-unattended.Tests.ps1</code></a></td>
    <td>Checks the options of the no-questions mode</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/lint.yml"><code>.github/workflows/lint.yml</code></a></td>
    <td>On every push: PSScriptAnalyzer, a syntax check and both tests</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/docs.yml"><code>.github/workflows/docs.yml</code></a></td>
    <td>Markdown style and broken links</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/odt-check.yml"><code>.github/workflows/odt-check.yml</code></a></td>
    <td>Every Monday: checks that Microsoft's Office Deployment Tool download still works</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Documentation</th>
  </tr>
  <tr>
    <td><a href="README.md"><code>README.md</code></a></td>
    <td>This guide, also in <a href="README.es.md">Spanish</a>, <a href="README.fr.md">French</a> and <a href="README.de.md">German</a></td>
  </tr>
  <tr>
    <td><a href="docs/architecture.md"><code>docs/architecture.md</code></a></td>
    <td>How the scripts are built, and where the logs are</td>
  </tr>
  <tr>
    <td><a href="docs/troubleshooting.md"><code>docs/troubleshooting.md</code></a></td>
    <td>Common errors and how to fix them</td>
  </tr>
  <tr>
    <td><a href="docs/adr"><code>docs/adr/</code></a></td>
    <td>The design decisions behind the project</td>
  </tr>
  <tr>
    <td><a href="CHANGELOG.md"><code>CHANGELOG.md</code></a></td>
    <td>What changed in each version</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Community</th>
  </tr>
  <tr>
    <td><a href="CONTRIBUTING.md"><code>CONTRIBUTING.md</code></a></td>
    <td>How to contribute</td>
  </tr>
  <tr>
    <td><a href="SECURITY.md"><code>SECURITY.md</code></a></td>
    <td>How to report a vulnerability</td>
  </tr>
  <tr>
    <td><a href="CODE_OF_CONDUCT.md"><code>CODE_OF_CONDUCT.md</code></a></td>
    <td>Community guidelines</td>
  </tr>
  <tr>
    <td><a href=".github/ISSUE_TEMPLATE"><code>.github/ISSUE_TEMPLATE/</code></a></td>
    <td>Forms for bug reports and feature requests</td>
  </tr>
  <tr>
    <td><a href="LICENSE"><code>LICENSE</code></a></td>
    <td>MIT License</td>
  </tr>
</table>

<br>

## Contact

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.3 &nbsp;·&nbsp; MIT License</sub><br>
  <sub>App icons by <a href="https://icons8.com">Icons8</a>. Microsoft Office and its app names and logos are trademarks of Microsoft.</sub>
</div>
