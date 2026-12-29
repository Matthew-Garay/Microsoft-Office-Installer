<div align="center">

<img src="assets/logos/office.png" alt="Office लोगो" width="88" height="88">

# Microsoft Office Installer

**एक PowerShell कमांड से Windows पर Microsoft Office इंस्टॉल करें।**

![Windows 10 | 11](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4?logo=windows&logoColor=white)
![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)
![MIT लाइसेंस](https://img.shields.io/badge/License-MIT-green)

<br>

[English](README.md) &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; **हिन्दी** &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; [Deutsch](README.de.md)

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
    <td colspan="2" align="center"><a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="प्रोजेक्ट पेज" width="780"></a></td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="ग्राफ़िकल संस्करण" width="380"></picture><br><sub><b>ग्राफ़िकल</b></sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="कंसोल संस्करण" width="380"><br><sub><b>कंसोल</b></sub></td>
  </tr>
</table>

</div>

<br>

## त्वरित शुरुआत

> [!IMPORTANT]
> PowerShell को **एडमिनिस्ट्रेटर के रूप में** खोलें (Start → PowerShell → *Run as administrator*)।

### ग्राफ़िकल · अनुशंसित

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

### कंसोल

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### बिना प्रश्नों के · तकनीशियनों के लिए

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
```

### स्थानीय प्रति

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
cd Microsoft-Office-Installer
.\install-gui.ps1
```

> [!TIP]
> यदि Windows स्क्रिप्ट्स को ब्लॉक करे, तो इसे एक बार चलाएँ: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass`

## विकल्प

| विकल्प | मान |
|:--|:--|
| `-Version` | `2024` · `2021` · `2019` · `2016` |
| `-Language` | `en-US` · `es-ES` · `fr-FR` · `de-DE` · `pt-BR` · `it-IT` · `nl-NL` · `pl-PL` · `ru-RU` · `ja-JP` |
| `-Apps` | `All`, या `Word` · `Excel` · `PowerPoint` · `Outlook` · `Access` · `Publisher` · `OneNote` · `SkypeForBusiness` · `Project` · `Visio` |
| `-Force` | Office बंद करता है और इंस्टॉल किया गया Office हटाता है। इसके बिना कुछ नहीं बदलता। |
| `-Silent` | Office सेटअप विंडो छिपाता है। |

> [!NOTE]
> `-Version`, `-Language` और `-Apps` अनिवार्य हैं। कुछ भी बदलने से पहले सब कुछ जाँचा जाता है। 2024 में Publisher उपलब्ध नहीं है। डिप्लॉयमेंट टूल्स के लिए कमांड के अंत में `; exit $LASTEXITCODE` जोड़ें (0 = इंस्टॉल हो गया, 1 = विफल या रुका हुआ)।

## सिस्टम आवश्यकताएँ

| | आवश्यकता | विवरण |
|:-:|:--|:--|
| <img src="assets/requirements/windows.svg" alt="" width="28" height="28"> | **Windows 10 या 11** | 32-bit या 64-bit |
| <img src="assets/requirements/powershell.svg" alt="" width="28" height="28"> | **PowerShell 5.1+** | Windows के साथ आता है |
| <img src="assets/requirements/admin.svg" alt="" width="28" height="28"> | **एडमिनिस्ट्रेटर** | Office पीसी के सभी उपयोगकर्ताओं के लिए इंस्टॉल होता है |
| <img src="assets/requirements/disk.svg" alt="" width="28" height="28"> | **4 GB खाली जगह** | सिस्टम ड्राइव पर (आमतौर पर C:) |
| <img src="assets/requirements/network.svg" alt="" width="28" height="28"> | **इंटरनेट** | Office Microsoft के सर्वरों से आता है |

## अक्सर पूछे जाने वाले प्रश्न

<details>
<summary><b>क्या यह Office को एक्टिवेट करता है?</b></summary>

नहीं। बाद में अपनी प्रोडक्ट की या लाइसेंस से एक्टिवेट करें।

</details>

<details>
<summary><b>एडमिनिस्ट्रेटर अधिकार क्यों चाहिए?</b></summary>

Windows सभी उपयोगकर्ताओं के लिए Office तभी इंस्टॉल करता है जब इसे एडमिनिस्ट्रेटर अधिकारों के साथ चलाया जाए।

</details>

<details>
<summary><b>Office पहले से इंस्टॉल है, तो क्या होगा?</b></summary>

इंस्टॉलर पहले पूछता है। सहमति देने पर यह Office बंद करके मौजूदा संस्करण हटा देता है। आपकी पुष्टि के बिना कुछ नहीं हटाया जाता।

</details>

<details>
<summary><b>Office 2024 में Publisher क्यों नहीं है?</b></summary>

Microsoft ने Office LTSC 2024 से Publisher हटा दिया है। यह 2021, 2019 और 2016 में अब भी उपलब्ध है।

</details>

<details>
<summary><b>कुछ गड़बड़ हो गया?</b></summary>

हर चरण आपके टेम्प फ़ोल्डर में लॉग होता है। देखें [समस्या-निवारण गाइड](docs/troubleshooting.md)।

</details>

## प्रोजेक्ट संरचना

```text
Microsoft-Office-Installer/
├── install-gui.ps1                  # ग्राफ़िकल संस्करण
├── install-cli.ps1                  # कंसोल संस्करण
├── index.html                       # प्रोजेक्ट पेज (GitHub Pages)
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

## संपर्क

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; संस्करण 2.4.3 &nbsp;·&nbsp; MIT लाइसेंस</sub><br>
  <sub>आइकन <a href="https://icons8.com">Icons8</a> द्वारा। Microsoft Office और इसके ऐप के नाम Microsoft के ट्रेडमार्क हैं।</sub>
</div>
