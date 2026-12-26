<div align="center">

<img src="assets/logos/office.png" alt="Office-Logo" width="88" height="88">

# Microsoft Office Installer

**Microsoft Office unter Windows mit einem einzigen PowerShell-Befehl herunterladen und installieren.**

Office LTSC 2024, 2021, 2019 und 2016 &nbsp;·&nbsp; Grafische und Konsolen-Edition &nbsp;·&nbsp; Keine externen Abhängigkeiten

[English](README.md) &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; **Deutsch**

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

<p align="center">
<picture>
<source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png">
<img src="assets/screenshots/gui-light.png" alt="Die grafische Edition: Version, Sprache und Apps in einem Fenster" width="760">
</picture>
</p>

<br>

## Installation

> [!IMPORTANT]
> Starten Sie PowerShell **als Administrator**. Ohne Administratorrechte brechen die Skripte ab.

### Option 1 · Ein einziger Befehl (empfohlen)

**1.** Öffnen Sie das **Startmenü**, suchen Sie nach **PowerShell**, klicken Sie mit der rechten Maustaste darauf und wählen Sie **Als Administrator ausführen**.

**2.** Nur beim ersten Mal und nur, wenn Windows Skripte blockiert:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

**3.** Starten Sie die gewünschte Edition.

**Grafische Edition** · empfohlen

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

Die Konsolen-Edition kann Version, Sprache und Apps im Befehl entgegennehmen und ohne Rückfragen installieren:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language de-DE -Apps Word,Excel,PowerPoint
```

| Option | Werte |
| --- | --- |
| `-Version` | `2024`, `2021`, `2019` oder `2016` |
| `-Language` | `en-US`, `es-ES`, `fr-FR`, `de-DE`, `pt-BR`, `it-IT`, `nl-NL`, `pl-PL`, `ru-RU` oder `ja-JP` |
| `-Apps` | `All` oder beliebige aus `Word`, `Excel`, `PowerPoint`, `Outlook`, `Access`, `Publisher`, `OneNote`, `SkypeForBusiness`, `Project`, `Visio` (Publisher ist mit 2024 nicht verfügbar) |
| `-Force` | Schließt geöffnete Office-Programme und entfernt ein installiertes Office. Ohne diese Option bricht der Installer ab und ändert nichts. |
| `-Silent` | Blendet das Office-Setupfenster aus. |

`-Version`, `-Language` und `-Apps` sind alle drei Pflicht. Alles wird geprüft, bevor sich etwas ändert, und ein falscher Wert bricht mit einer Meldung ab, die die gültigen Werte nennt. Mit einer lokalen Kopie verwenden Sie `.\install-cli.ps1 -Version 2024 ...`.

Für Verteilungstools, die den Exitcode auswerten (0 = installiert, 1 = fehlgeschlagen oder abgebrochen), beenden Sie den Befehl mit `; exit $LASTEXITCODE`:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language de-DE -Apps All -Force -Silent; exit $LASTEXITCODE"
```

> [!NOTE]
> Das Tool installiert Office nur. Es aktiviert Office nicht. Aktivieren Sie Office danach mit Ihrem eigenen Produktschlüssel oder Ihrer Lizenz.

<br>

## Systemanforderungen

<table>
  <tr>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/windows.svg" alt="" width="48" height="48"><br><b>Windows 10 oder 11</b><br><sub>32 oder 64 Bit</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/powershell.svg" alt="" width="48" height="48"><br><b>PowerShell 5.1+</b><br><sub>In Windows enthalten</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/admin.svg" alt="" width="48" height="48"><br><b>Administrator</b><br><sub>Office wird für alle Benutzer installiert</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/disk.svg" alt="" width="48" height="48"><br><b>4 GB frei</b><br><sub>Auf dem Systemlaufwerk</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/network.svg" alt="" width="48" height="48"><br><b>Internet</b><br><sub>Zu den Servern von Microsoft</sub></td>
  </tr>
</table>

<br>

## Häufige Fragen

<details>
<summary><b>Wird Office damit aktiviert?</b></summary>
<br>
Nein. Der Installer installiert Office nur. Aktivieren Sie es danach mit Ihrem eigenen Produktschlüssel oder Ihrer Lizenz.
</details>

<details>
<summary><b>Warum werden Administratorrechte benötigt?</b></summary>
<br>
Office wird für alle Benutzer des PCs installiert, und das erlaubt Windows nur mit Administratorrechten. Die Skripte brechen ab, wenn PowerShell nicht als Administrator läuft.
</details>

<details>
<summary><b>Was wird vor der Installation geprüft?</b></summary>
<br>
Windows 10 oder 11, mindestens 4 GB frei auf dem Systemlaufwerk, ein ausstehender Windows-Neustart, ein älteres Office, das mit dem MSI-Installer installiert wurde, geöffnete Office-Programme und der Click-to-Run-Dienst. Erst wenn die Prüfung erfolgreich ist, wird etwas heruntergeladen oder geändert.
</details>

<details>
<summary><b>Office ist bereits installiert. Was passiert?</b></summary>
<br>
Der Installer weist Sie darauf hin und fragt, bevor er etwas tut. Wenn Sie zustimmen, schließt er geöffnete Office-Programme und entfernt das aktuelle Click-to-Run-Office, bevor er die neue Version installiert. Ohne Ihre Bestätigung wird nichts entfernt.
</details>

<details>
<summary><b>Warum kann ich Publisher mit Office LTSC 2024 nicht auswählen?</b></summary>
<br>
Microsoft hat Publisher eingestellt und nicht in Office LTSC 2024 aufgenommen. Wenn Sie 2024 wählen, graut die grafische Edition die Publisher-Kachel aus, und die Konsolen-Edition markiert Publisher als nicht verfügbar. Für 2021, 2019 und 2016 ist Publisher weiterhin verfügbar.
</details>

<details>
<summary><b>Warum wird Office 2013 nicht angeboten?</b></summary>
<br>
Es braucht eine eingestellte Version des Office Deployment Tool und wird nicht mehr unterstützt.
</details>

<details>
<summary><b>Etwas ist schiefgelaufen. Wo sehe ich nach?</b></summary>
<br>
Jeder Schritt wird in einer Protokolldatei in Ihrem Temp-Ordner gespeichert. Die <a href="docs/troubleshooting.md">Anleitung zur Fehlerbehebung</a> (auf Englisch) beschreibt häufige Fehler und ihre Lösung.
</details>

<br>

## Projektstruktur

```text
Microsoft-Office-Installer/
├── install-gui.ps1          Grafischer Installer (WinForms)
├── install-cli.ps1          Konsolen-Installer (Schritt für Schritt oder ohne Rückfragen)
├── index.html               Mehrsprachige Projektseite (GitHub Pages)
├── assets/                  Logos von Office und den Apps, Kontakt- und Anforderungssymbole, Screenshots, Vorschaubild, Favicon
├── tests/                   Tests für die Konfigurationsdatei und den Modus ohne Rückfragen, laufen in der CI
├── docs/                    Architektur, Architekturentscheidungen (ADR), Fehlerbehebung
├── .github/                 Vorlagen für Issues und Pull Requests, CI-Workflows
├── CHANGELOG.md             Versionsverlauf
├── CONTRIBUTING.md          So können Sie beitragen
├── SECURITY.md              So melden Sie Sicherheitslücken
├── CODE_OF_CONDUCT.md       Verhaltensregeln der Community
├── LICENSE                  MIT-Lizenz
└── README.md                Diese Datei auf Englisch (README.es.md, README.fr.md und README.de.md auf Spanisch, Französisch und Deutsch)
```

<br>

## Kontakt

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.1 &nbsp;·&nbsp; MIT-Lizenz</sub><br>
  <sub>App-Symbole von <a href="https://icons8.com">Icons8</a>. Microsoft Office sowie die Namen und Logos seiner Apps sind Marken von Microsoft.</sub>
</div>
