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

<table>
  <tr>
    <td colspan="2" align="center"><a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="Die Projektseite mit dem Installationsbefehl zum Kopieren" width="780"></a><br><sub><b>Projektseite</b> · Befehl kopieren, in vier Sprachen</sub></td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="Die grafische Edition: Version, Sprache und Apps in einem Fenster" width="380"></picture><br><sub><b>Grafische Edition</b> · Version, Sprache und Apps in einem Fenster</sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="Die Konsolen-Edition fragt, welche Apps installiert werden sollen" width="380"><br><sub><b>Konsolen-Edition</b> · Schritt für Schritt in PowerShell</sub></td>
  </tr>
</table>

<br>

## Installation

<table>
  <tr>
    <td width="33%" valign="top"><a href="#option-1--ein-einziger-befehl-empfohlen"><b>1 · Ein Befehl</b></a><br><sub>Für die meisten. Eine Zeile in PowerShell einfügen und alles in einem Fenster auswählen.</sub></td>
    <td width="33%" valign="top"><a href="#option-2--eine-lokale-kopie-verwenden"><b>2 · Lokale Kopie</b></a><br><sub>Das Skript vor dem Start lesen.</sub></td>
    <td width="33%" valign="top"><a href="#option-3--ohne-rückfragen-für-techniker"><b>3 · Ohne Rückfragen</b></a><br><sub>Für Techniker: Version, Sprache und Apps im Befehl, ohne Rückfragen.</sub></td>
  </tr>
</table>

> [!IMPORTANT]
> Starten Sie PowerShell **als Administrator**. Ohne Administratorrechte brechen die Skripte ab.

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

Die Konsolen-Edition kann Version, Sprache und Apps im Befehl entgegennehmen und ohne Rückfragen installieren:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language de-DE -Apps Word,Excel,PowerPoint
```

<table>
  <tr>
    <th align="left" width="130">Option</th>
    <th align="left">Werte</th>
  </tr>
  <tr>
    <td><code>-Version</code></td>
    <td><code>2024</code>, <code>2021</code>, <code>2019</code> oder <code>2016</code></td>
  </tr>
  <tr>
    <td><code>-Language</code></td>
    <td><code>en-US</code>, <code>es-ES</code>, <code>fr-FR</code>, <code>de-DE</code>, <code>pt-BR</code>, <code>it-IT</code>, <code>nl-NL</code>, <code>pl-PL</code>, <code>ru-RU</code> oder <code>ja-JP</code></td>
  </tr>
  <tr>
    <td><code>-Apps</code></td>
    <td><code>All</code> oder beliebige aus <code>Word</code>, <code>Excel</code>, <code>PowerPoint</code>, <code>Outlook</code>, <code>Access</code>, <code>Publisher</code>, <code>OneNote</code>, <code>SkypeForBusiness</code>, <code>Project</code>, <code>Visio</code> (Publisher ist mit 2024 nicht verfügbar)</td>
  </tr>
  <tr>
    <td><code>-Force</code></td>
    <td>Schließt geöffnete Office-Programme und entfernt ein installiertes Office. Ohne diese Option bricht der Installer ab und ändert nichts.</td>
  </tr>
  <tr>
    <td><code>-Silent</code></td>
    <td>Blendet das Office-Setupfenster aus.</td>
  </tr>
</table>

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
    <th></th>
    <th align="left">Anforderung</th>
    <th align="left">Details</th>
    <th align="left">So prüfen Sie es</th>
  </tr>
  <tr>
    <td align="center" width="56"><img src="assets/requirements/windows.svg" alt="" width="32" height="32"></td>
    <td><b>Windows 10 oder 11</b></td>
    <td>32 oder 64 Bit. Ist bereits ein 32-Bit-Office installiert, wird auch das neue in 32 Bit installiert.</td>
    <td><code>winver</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/powershell.svg" alt="" width="32" height="32"></td>
    <td><b>PowerShell 5.1 oder neuer</b></td>
    <td>In Windows 10 und 11 enthalten.</td>
    <td><code>$PSVersionTable.PSVersion</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/admin.svg" alt="" width="32" height="32"></td>
    <td><b>Administratorrechte</b></td>
    <td>Office wird für alle Benutzer des PCs installiert.</td>
    <td>Der PowerShell-Titel beginnt mit <i>Administrator:</i></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/disk.svg" alt="" width="32" height="32"></td>
    <td><b>4 GB frei</b></td>
    <td>Auf dem Systemlaufwerk, meist C:. Wird vor jedem Download geprüft.</td>
    <td><code>Get-PSDrive C</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/network.svg" alt="" width="32" height="32"></td>
    <td><b>Internetverbindung</b></td>
    <td>Office wird direkt von den Servern von Microsoft heruntergeladen.</td>
    <td>microsoft.com im Browser öffnen</td>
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

<table>
  <tr>
    <th colspan="2" align="left">Installer</th>
  </tr>
  <tr>
    <td width="300"><a href="install-gui.ps1"><code>install-gui.ps1</code></a></td>
    <td>Grafische Edition: ein Fenster mit Version, Sprache und Apps</td>
  </tr>
  <tr>
    <td><a href="install-cli.ps1"><code>install-cli.ps1</code></a></td>
    <td>Konsolen-Edition: Schritt für Schritt oder ohne Rückfragen</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Projektseite</th>
  </tr>
  <tr>
    <td><a href="index.html"><code>index.html</code></a></td>
    <td>Die <a href="https://matthew-garay.github.io/Microsoft-Office-Installer/">Projektseite</a> auf GitHub Pages, auf Englisch, Spanisch, Französisch und Deutsch</td>
  </tr>
  <tr>
    <td><a href="assets"><code>assets/</code></a></td>
    <td>Logos von Office und den Apps, Screenshots, Kontakt- und Anforderungssymbole, Vorschaubild, Favicon</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Tests und CI</th>
  </tr>
  <tr>
    <td><a href="tests/config-xml.Tests.ps1"><code>tests/config-xml.Tests.ps1</code></a></td>
    <td>Prüft die Konfigurationsdatei, die beide Editionen an das Office-Setup übergeben</td>
  </tr>
  <tr>
    <td><a href="tests/cli-unattended.Tests.ps1"><code>tests/cli-unattended.Tests.ps1</code></a></td>
    <td>Prüft die Optionen des Modus ohne Rückfragen</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/lint.yml"><code>.github/workflows/lint.yml</code></a></td>
    <td>Bei jeder Änderung: PSScriptAnalyzer, Syntaxprüfung und beide Tests</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/docs.yml"><code>.github/workflows/docs.yml</code></a></td>
    <td>Markdown-Stil und defekte Links</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/odt-check.yml"><code>.github/workflows/odt-check.yml</code></a></td>
    <td>Jeden Montag: prüft, ob der Download des Office Deployment Tool von Microsoft noch funktioniert</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Dokumentation</th>
  </tr>
  <tr>
    <td><a href="README.md"><code>README.md</code></a></td>
    <td>Diese Anleitung auf Englisch; auch auf <a href="README.es.md">Spanisch</a>, <a href="README.fr.md">Französisch</a> und <a href="README.de.md">Deutsch</a></td>
  </tr>
  <tr>
    <td><a href="docs/architecture.md"><code>docs/architecture.md</code></a></td>
    <td>Wie die Skripte aufgebaut sind und wo die Protokolle liegen (auf Englisch)</td>
  </tr>
  <tr>
    <td><a href="docs/troubleshooting.md"><code>docs/troubleshooting.md</code></a></td>
    <td>Häufige Fehler und ihre Lösung (auf Englisch)</td>
  </tr>
  <tr>
    <td><a href="docs/adr"><code>docs/adr/</code></a></td>
    <td>Die Designentscheidungen hinter dem Projekt (auf Englisch)</td>
  </tr>
  <tr>
    <td><a href="CHANGELOG.md"><code>CHANGELOG.md</code></a></td>
    <td>Was sich in jeder Version geändert hat</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Community</th>
  </tr>
  <tr>
    <td><a href="CONTRIBUTING.md"><code>CONTRIBUTING.md</code></a></td>
    <td>So können Sie beitragen</td>
  </tr>
  <tr>
    <td><a href="SECURITY.md"><code>SECURITY.md</code></a></td>
    <td>So melden Sie eine Sicherheitslücke</td>
  </tr>
  <tr>
    <td><a href="CODE_OF_CONDUCT.md"><code>CODE_OF_CONDUCT.md</code></a></td>
    <td>Verhaltensregeln der Community</td>
  </tr>
  <tr>
    <td><a href=".github/ISSUE_TEMPLATE"><code>.github/ISSUE_TEMPLATE/</code></a></td>
    <td>Formulare für Fehlermeldungen und Funktionswünsche</td>
  </tr>
  <tr>
    <td><a href="LICENSE"><code>LICENSE</code></a></td>
    <td>MIT-Lizenz</td>
  </tr>
</table>

<br>

## Kontakt

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.3 &nbsp;·&nbsp; MIT-Lizenz</sub><br>
  <sub>App-Symbole von <a href="https://icons8.com">Icons8</a>. Microsoft Office sowie die Namen und Logos seiner Apps sind Marken von Microsoft.</sub>
</div>
