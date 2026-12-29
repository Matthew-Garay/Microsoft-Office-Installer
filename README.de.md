<div align="center">

<img src="assets/logos/office.png" alt="Office-Logo" width="88" height="88">

# Microsoft Office Installer

**Installiert Office 2024, 2021, 2019 oder 2016 unter Windows direkt von den Servern von Microsoft, mit einem einzigen PowerShell-Befehl, im Fenster oder in der Konsole.
**

<br>

[English](README.md) &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; **Deutsch** &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; [العربية](README.ar.md) &nbsp;·&nbsp; [हिन्दी](README.hi.md)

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
  <a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="Projektseite" width="900"></a><br>
  <sub><b>Projektseite</b> · Installationsbefehl kopieren</sub>
</p>

<table>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="Grafische Edition" width="480"></picture><br><sub><b>Grafische Edition</b> · Version, Sprache und Apps in einem Fenster</sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="Konsolen-Edition" width="480"><br><sub><b>Konsolen-Edition</b> · Schritt für Schritt in PowerShell</sub></td>
  </tr>
</table>

</div>

<br>

## Metadaten und SEO

- **Titel:** Microsoft Office Installer
- **Beschreibung:** Installiert Office 2024, 2021, 2019 oder 2016 unter Windows direkt von den Servern von Microsoft, mit einem einzigen PowerShell-Befehl, im Fenster oder in der Konsole.
- **Kanonische URL:** `https://matthew-garay.github.io/Microsoft-Office-Installer/` (`<link rel="canonical">` in `index.html`).
- **Einschränkung:** Die Metadaten der Projektseite sind nur auf Englisch. Das Projekt hat keine URL pro Sprache, daher indexieren Suchmaschinen nur eine Version. Die anderen Sprachen sind über das Sprachmenü der Seite erreichbar.
- **Für echtes i18n:** eine Route pro Sprache anlegen (z. B. `/de/` oder `/ar/`), auf jeder Route `<link rel="alternate" hreflang="…">` zu allen anderen Routen setzen und jeder Route eine eigene kanonische URL geben.

## Projektbeschreibung

Microsoft Office Installer lädt Office mit dem offiziellen Office Deployment Tool von Microsoft herunter und installiert es unter Windows mit einem einzigen PowerShell-Befehl. Es gibt eine grafische Edition, eine Konsolen-Edition und einen Modus ohne Rückfragen für Techniker. Es installiert nur Office und aktiviert es nicht.

## Installation

<table>
  <tr>
    <td width="33%" valign="top"><a href="#option-1--ein-einziger-befehl-empfohlen
"><b>1 · Ein Befehl</b></a><br><sub>Für die meisten. Eine Zeile in PowerShell einfügen und alles im Fenster wählen.</sub></td>
    <td width="33%" valign="top"><a href="#option-2--eine-lokale-kopie-verwenden
"><b>2 · Lokale Kopie</b></a><br><sub>Das Skript vor dem Start lesen.</sub></td>
    <td width="33%" valign="top"><a href="#option-3--ohne-rückfragen-für-techniker
"><b>3 · Ohne Rückfragen</b></a><br><sub>Für Techniker: Version, Sprache und Apps im Befehl, ohne Abfragen.</sub></td>
  </tr>
</table>

<br>

> [!IMPORTANT]
> Starten Sie PowerShell **als Administrator**. Die Skripte brechen ab, wenn sie nicht erhöht laufen.

### Option 1 · Ein einziger Befehl (empfohlen)

#### 1. PowerShell als Administrator öffnen

Öffnen Sie das **Startmenü**, suchen Sie nach **PowerShell**, klicken Sie mit der rechten Maustaste darauf und wählen Sie **Als Administrator ausführen**.

#### 2. Skripte erlauben (nur beim ersten Mal)

Nur wenn Windows Skripte blockiert:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

#### 3. Die gewünschte Edition starten

**Grafische Edition · empfohlen**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

**Konsolen-Edition**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### Option 2 · Eine lokale Kopie verwenden

Nutzen Sie diese Option, wenn Sie das Skript vor dem Start lesen möchten.

**1.** Laden Sie das Repository über **Code → Download ZIP** herunter und entpacken Sie es, oder klonen Sie es:

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
```

**2.** Öffnen Sie PowerShell als Administrator in diesem Ordner.

**3.** Starten Sie die gewünschte Edition:

```powershell
.\install-gui.ps1    # grafische Edition
.\install-cli.ps1    # Konsolen-Edition
```

### Option 3 · Ohne Rückfragen (für Techniker)

Die Konsolen-Edition kann Version, Sprache und Apps im Befehl entgegennehmen und ohne Rückfragen installieren.

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language de-DE -Apps Word,Excel,PowerPoint
```

Für Verteilungstools, die den Exitcode auswerten (0 = installiert, 1 = fehlgeschlagen oder abgebrochen), beenden Sie den Befehl mit `; exit $LASTEXITCODE`:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language de-DE -Apps All -Force -Silent; exit $LASTEXITCODE"
```

## Systemanforderungen

<table>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/windows.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Windows 10 oder 11</b><br><sub>32- oder 64-Bit.</sub><br><sub>Prüfen mit <code>winver</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/powershell.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>PowerShell 5.1 oder neuer</b><br><sub>In Windows 10 und 11 enthalten.</sub><br><sub>Prüfen mit <code>$PSVersionTable.PSVersion</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/admin.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Administratorrechte</b><br><sub>Der Titel des PowerShell-Fensters beginnt mit <i>Administrator:</i>.</sub><br><sub>Office wird für alle Benutzer des PCs installiert.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/disk.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>4 GB freier Speicher auf dem Systemlaufwerk</b><br><sub>Meist <code>C:</code>. Wird vor jedem Download geprüft.</sub><br><sub>Prüfen mit <code>Get-PSDrive C</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/network.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Internetverbindung</b><br><sub>Office wird von den Servern von Microsoft geladen.</sub></td>
  </tr>
</table>

### Test mit Screenreader (Projektseite)

- Ein Klick auf **Kopieren** auf der Projektseite kündigt „Kopiert“ über eine `aria-live`-Region an.
- Status: **AUSSTEHEND**. Der Test mit einem Screenreader (NVDA oder Narrator) ist noch nicht dokumentiert.

## Projektstruktur

```text
Microsoft-Office-Installer/
├── install-gui.ps1 · install-cli.ps1   Installer: grafisch und Konsole
├── index.html                          Projektseite (GitHub Pages)
├── README*.md                          Dokumentation in 7 Sprachen
├── assets/                             Logos, Screenshots, Icons, Flaggen
├── docs/                               Architektur, Fehlerbehebung, Entscheidungen (ADR)
├── tests/                              Konfigurationstests
└── .github/                            Vorlagen und CI-Workflows
```

Dateien im Hauptordner: `CHANGELOG.md` · `CONTRIBUTING.md` · `CODE_OF_CONDUCT.md` · `SECURITY.md` · `LICENSE` · `.gitignore` · `.markdownlint.jsonc`

## Häufige Fragen

<details>
<summary><b>Aktiviert das Office?</b></summary>

Nein. Aktivieren Sie es danach mit Ihrem eigenen Produktschlüssel oder Ihrer Lizenz.

</details>

<details>
<summary><b>Warum sind Administratorrechte nötig?</b></summary>

Windows installiert Office nur dann für alle Benutzer, wenn der Installer mit Administratorrechten läuft.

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
<summary><b>Welche Versionen werden noch unterstützt?</b></summary>

Die [Seite zum Supportende von Microsoft](https://learn.microsoft.com/en-us/microsoft-365-apps/end-of-support/resources) nennt Office LTSC 2021 bis zum 13. Oktober 2026 sowie Office 2019 und 2016 bis zum 14. Oktober 2025. Office LTSC 2024 hat laut seiner [Lifecycle-Seite](https://learn.microsoft.com/en-us/lifecycle/products/office-ltsc-2024) ein Mainstream-Ende am 10.10.2029 06:59:59 PT.

**Erinnerung:** Prüfen Sie die Angaben zu Office 2024 in diesem Dokument vor Oktober 2029.

</details>

<details>
<summary><b>Wo ist der Prüf-Hash?</b></summary>

**AUSSTEHEND.** Die SHA-256-Werte der Skripte sind noch nicht veröffentlicht. Lesen Sie das Skript bis dahin vor dem Start (Option 2).

</details>

<details>
<summary><b>Etwas ist schiefgelaufen?</b></summary>

Jeder Schritt wird im Temp-Ordner protokolliert. Siehe den [Leitfaden zur Fehlerbehebung](docs/troubleshooting.md).

</details>

## Kontakt

<div align="center">

<a href="https://matthew-garay.github.io/Microsoft-Office-Installer/" title="Projektseite"><img src="assets/contact/web.svg" alt="Projektseite" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>

<br>

---

<sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.3 &nbsp;·&nbsp; MIT-Lizenz</sub><br>
<sub>Icons von <a href="https://icons8.com">Icons8</a>. Microsoft Office und seine App-Namen sind Marken von Microsoft.</sub>

</div>
