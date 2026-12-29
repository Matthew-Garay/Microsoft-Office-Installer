<div align="center">

<img src="assets/logos/office.png" alt="Office-Logo" width="88" height="88">

# Microsoft Office Installer

**Microsoft Office unter Windows mit einem einzigen PowerShell-Befehl installieren.**

![Windows 10 | 11](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4?logo=windows&logoColor=white)
![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)
![MIT-Lizenz](https://img.shields.io/badge/License-MIT-green)

<br>

[English](README.md) &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; [हिन्दी](README.hi.md) &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; **Deutsch**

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
    <td colspan="2" align="center"><a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="Projektseite" width="780"></a></td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="Grafische Version" width="380"></picture><br><sub><b>Grafisch</b></sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="Konsolenversion" width="380"><br><sub><b>Konsole</b></sub></td>
  </tr>
</table>

</div>

<br>

## Schnellstart

> [!IMPORTANT]
> Öffnen Sie PowerShell **als Administrator** (Start → PowerShell → *Als Administrator ausführen*).

### Grafisch · empfohlen

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

### Konsole

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### Ohne Rückfragen · für Techniker

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
```

### Lokale Kopie

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
cd Microsoft-Office-Installer
.\install-gui.ps1
```

> [!TIP]
> Blockiert Windows die Skripte, führen Sie diesen Befehl einmal aus: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass`

## Optionen

| Option | Werte |
|:--|:--|
| `-Version` | `2024` · `2021` · `2019` · `2016` |
| `-Language` | `en-US` · `es-ES` · `fr-FR` · `de-DE` · `pt-BR` · `it-IT` · `nl-NL` · `pl-PL` · `ru-RU` · `ja-JP` |
| `-Apps` | `All`, oder `Word` · `Excel` · `PowerPoint` · `Outlook` · `Access` · `Publisher` · `OneNote` · `SkypeForBusiness` · `Project` · `Visio` |
| `-Force` | Schließt Office und entfernt das installierte Office. Ohne diesen Schalter ändert sich nichts. |
| `-Silent` | Blendet das Office-Setupfenster aus. |

> [!NOTE]
> `-Version`, `-Language` und `-Apps` sind Pflicht. Alles wird geprüft, bevor etwas geändert wird. Publisher ist für 2024 nicht verfügbar. Für Verteilungstools `; exit $LASTEXITCODE` ans Ende des Befehls hängen (0 = installiert, 1 = fehlgeschlagen oder abgebrochen).

## Systemanforderungen

| | Anforderung | Details |
|:-:|:--|:--|
| <img src="assets/requirements/windows.svg" alt="" width="28" height="28"> | **Windows 10 oder 11** | 32- oder 64-Bit |
| <img src="assets/requirements/powershell.svg" alt="" width="28" height="28"> | **PowerShell 5.1+** | In Windows enthalten |
| <img src="assets/requirements/admin.svg" alt="" width="28" height="28"> | **Administrator** | Office wird für alle Benutzer des PCs installiert |
| <img src="assets/requirements/disk.svg" alt="" width="28" height="28"> | **4 GB frei** | Auf dem Systemlaufwerk (meist C:) |
| <img src="assets/requirements/network.svg" alt="" width="28" height="28"> | **Internet** | Office wird von Microsoft-Servern geladen |

## Häufige Fragen

<details>
<summary><b>Aktiviert das Office?</b></summary>

Nein. Aktivieren Sie es danach mit Ihrem Produktschlüssel oder Ihrer Lizenz.

</details>

<details>
<summary><b>Warum sind Administratorrechte nötig?</b></summary>

Windows installiert Office nur dann für alle Benutzer, wenn der Befehl mit Administratorrechten läuft.

</details>

<details>
<summary><b>Office ist schon installiert. Was passiert?</b></summary>

Der Installer fragt zuerst. Bei Zustimmung schließt er Office und entfernt die aktuelle Version. Ohne Ihre Bestätigung wird nichts entfernt.

</details>

<details>
<summary><b>Warum fehlt Publisher bei 2024?</b></summary>

Microsoft hat Publisher aus Office LTSC 2024 entfernt. Für 2021, 2019 und 2016 ist es weiterhin verfügbar.

</details>

<details>
<summary><b>Etwas ist schiefgelaufen?</b></summary>

Jeder Schritt wird im Temp-Ordner protokolliert. Siehe den [Leitfaden zur Fehlerbehebung](docs/troubleshooting.md).

</details>

## Projektstruktur

```text
Microsoft-Office-Installer/
├── install-gui.ps1                  # grafische Version
├── install-cli.ps1                  # Konsolenversion
├── index.html                       # Projektseite (GitHub Pages)
├── README.md
├── README.zh.md
├── README.hi.md
├── README.es.md
├── README.fr.md
├── README.de.md
├── CHANGELOG.md
├── CONTRIBUTING.md
├── CODE_OF_CONDUCT.md
├── SECURITY.md
├── LICENSE
├── .gitignore
├── .markdownlint.jsonc
│
├── assets/
│   ├── contact/
│   │   ├── github.svg
│   │   ├── gmail.svg
│   │   └── linkedin.svg
│   ├── logos/
│   │   ├── access.png
│   │   ├── excel.png
│   │   ├── office.png
│   │   ├── onenote.png
│   │   ├── outlook.png
│   │   ├── powerpoint.png
│   │   ├── project.png
│   │   ├── publisher.png
│   │   ├── skype.png
│   │   ├── visio.png
│   │   └── word.png
│   ├── requirements/
│   │   ├── admin.svg
│   │   ├── disk.svg
│   │   ├── network.svg
│   │   ├── powershell.svg
│   │   └── windows.svg
│   ├── screenshots/
│   │   ├── cli.png
│   │   ├── gui-dark.png
│   │   ├── gui-light.png
│   │   └── web.png
│   ├── flags/
│   │   ├── cn.svg
│   │   ├── de.svg
│   │   ├── fr.svg
│   │   ├── in.svg
│   │   ├── mx.svg
│   │   ├── us.svg
│   │   └── LICENSE-flag-icons.txt
│   ├── favicon.png
│   └── social-card.png
│
├── docs/
│   ├── adr/
│   │   ├── 0001-use-official-office-deployment-tool.md
│   │   ├── 0002-powershell-only-no-dependencies.md
│   │   └── 0003-two-standalone-scripts.md
│   ├── architecture.md
│   └── troubleshooting.md
│
├── tests/
│   ├── cli-unattended.Tests.ps1
│   └── config-xml.Tests.ps1
│
└── .github/
    ├── ISSUE_TEMPLATE/
    │   ├── bug_report.md
    │   └── feature_request.md
    ├── workflows/
    │   ├── docs.yml
    │   ├── lint.yml
    │   └── odt-check.yml
    └── PULL_REQUEST_TEMPLATE.md
```

## Kontakt

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.3 &nbsp;·&nbsp; MIT-Lizenz</sub><br>
  <sub>Icons von <a href="https://icons8.com">Icons8</a>. Microsoft Office und seine App-Namen sind Marken von Microsoft.</sub>
</div>
