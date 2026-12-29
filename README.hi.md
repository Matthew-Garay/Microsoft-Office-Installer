<div align="center">

<img src="assets/logos/office.png" alt="Office लोगो" width="88" height="88">

# Microsoft Office Installer

**एक PowerShell कमांड से सीधे Microsoft के सर्वरों से Windows पर Office 2024, 2021, 2019 या 2016 इंस्टॉल करें, विंडो में या कंसोल में।
**

<br>

[English](README.md) &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; [Deutsch](README.de.md) &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; [العربية](README.ar.md) &nbsp;·&nbsp; **हिन्दी**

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
  <a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="प्रोजेक्ट पेज" width="900"></a><br>
  <sub><b>प्रोजेक्ट पेज</b> · इंस्टॉल कमांड एक क्लिक में कॉपी करें</sub>
</p>

<table>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="ग्राफ़िकल संस्करण" width="480"></picture><br><sub><b>ग्राफ़िकल संस्करण</b> · एक विंडो में संस्करण, भाषा और ऐप चुनें</sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="कंसोल संस्करण" width="480"><br><sub><b>कंसोल संस्करण</b> · PowerShell में चरण-दर-चरण</sub></td>
  </tr>
</table>

</div>

<br>

## मेटाडेटा और SEO

- **शीर्षक:** Microsoft Office Installer
- **विवरण:** एक PowerShell कमांड से सीधे Microsoft के सर्वरों से Windows पर Office 2024, 2021, 2019 या 2016 इंस्टॉल करें, विंडो में या कंसोल में।
- **कैनोनिकल URL:** `https://matthew-garay.github.io/Microsoft-Office-Installer/` (`index.html` में `<link rel="canonical">`)।
- **सीमा:** प्रोजेक्ट पेज का मेटाडेटा केवल अंग्रेज़ी में है। प्रोजेक्ट के पास हर भाषा का अलग URL नहीं है, इसलिए खोज इंजन केवल एक संस्करण इंडेक्स करते हैं। बाकी भाषाएँ पेज के भाषा मेनू से खुलती हैं।
- **असली i18n तक बढ़ाने के लिए:** हर भाषा के लिए एक रूट बनाएँ (जैसे `/hi/` या `/ar/`), हर रूट पर बाकी सभी रूट की ओर `<link rel="alternate" hreflang="…">` जोड़ें, और हर रूट को अपना कैनोनिकल URL दें।

## प्रोजेक्ट विवरण

Microsoft Office Installer, Microsoft के आधिकारिक Office Deployment Tool से Office डाउनलोड करता है और एक PowerShell कमांड से Windows पर इंस्टॉल करता है। इसमें ग्राफ़िकल संस्करण, कंसोल संस्करण और तकनीशियनों के लिए बिना प्रश्नों वाला मोड है। यह केवल Office इंस्टॉल करता है, उसे एक्टिवेट नहीं करता।

## इंस्टॉल कैसे करें

<table>
  <tr>
    <td width="33%" valign="top"><a href="#वकलप-1--एक-ह-कमड-अनशसत
"><b>1 · एक कमांड</b></a><br><sub>ज़्यादातर लोगों के लिए। PowerShell में एक पंक्ति चिपकाएँ और विंडो में सब चुनें।</sub></td>
    <td width="33%" valign="top"><a href="#वकलप-2--सथनय-परत-चलए
"><b>2 · स्थानीय प्रति</b></a><br><sub>चलाने से पहले स्क्रिप्ट पढ़ें।</sub></td>
    <td width="33%" valign="top"><a href="#वकलप-3--बन-परशन-क-तकनशयन-क-लए
"><b>3 · बिना प्रश्नों के</b></a><br><sub>तकनीशियनों के लिए: कमांड में संस्करण, भाषा और ऐप, बिना किसी प्रश्न के।</sub></td>
  </tr>
</table>

<br>

> [!IMPORTANT]
> PowerShell को **एडमिनिस्ट्रेटर के रूप में** चलाएँ। यदि इसे एलिवेटेड अनुमति न मिली हो, तो स्क्रिप्ट रुक जाती हैं।

### विकल्प 1 · एक ही कमांड (अनुशंसित)

#### 1. PowerShell को एडमिनिस्ट्रेटर के रूप में खोलें

**Start मेनू** खोलें, **PowerShell** खोजें, उस पर राइट-क्लिक करें और **Run as administrator** चुनें।

#### 2. स्क्रिप्ट्स की अनुमति दें (केवल पहली बार)

केवल तभी जब Windows स्क्रिप्ट्स को ब्लॉक करे:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

#### 3. जो संस्करण चाहिए, वह चलाएँ

**ग्राफ़िकल संस्करण · अनुशंसित**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

**कंसोल संस्करण**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### विकल्प 2 · स्थानीय प्रति चलाएँ

इसका उपयोग करें यदि आप चलाने से पहले स्क्रिप्ट पढ़ना चाहते हैं।

**1.** **Code → Download ZIP** से रिपॉज़िटरी डाउनलोड करें और उसे निकालें, या उसे क्लोन करें:

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
```

**2.** उस फ़ोल्डर के अंदर एडमिनिस्ट्रेटर के रूप में PowerShell खोलें।

**3.** जो संस्करण चाहिए, वह चलाएँ:

```powershell
.\install-gui.ps1    # ग्राफ़िकल संस्करण
.\install-cli.ps1    # कंसोल संस्करण
```

### विकल्प 3 · बिना प्रश्नों के (तकनीशियनों के लिए)

कंसोल संस्करण कमांड में संस्करण, भाषा और ऐप ले सकता है और बिना कुछ पूछे इंस्टॉल कर सकता है।

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
```

डिप्लॉयमेंट टूल्स के लिए, जो एग्ज़िट कोड पढ़ते हैं (0 = इंस्टॉल हो गया, 1 = विफल या रुका हुआ), कमांड के अंत में `; exit $LASTEXITCODE` जोड़ें:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps All -Force -Silent; exit $LASTEXITCODE"
```

## सिस्टम आवश्यकताएँ

<table>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/windows.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Windows 10 या 11</b><br><sub>32-bit या 64-bit।</sub><br><sub><code>winver</code> से जाँचें।</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/powershell.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>PowerShell 5.1 या उससे नया</b><br><sub>Windows 10 और 11 में शामिल।</sub><br><sub><code>$PSVersionTable.PSVersion</code> से जाँचें।</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/admin.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>एडमिनिस्ट्रेटर अधिकार</b><br><sub>PowerShell विंडो का शीर्षक <i>Administrator:</i> से शुरू होता है।</sub><br><sub>Office पीसी के सभी उपयोगकर्ताओं के लिए इंस्टॉल होता है।</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/disk.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>सिस्टम ड्राइव पर 4 GB खाली जगह</b><br><sub>आमतौर पर <code>C:</code>। कुछ भी डाउनलोड होने से पहले जाँची जाती है।</sub><br><sub><code>Get-PSDrive C</code> से जाँचें।</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/network.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>इंटरनेट कनेक्शन</b><br><sub>Office Microsoft के सर्वरों से डाउनलोड होता है।</sub></td>
  </tr>
</table>

### स्क्रीन रीडर जाँच (प्रोजेक्ट पेज)

- प्रोजेक्ट पेज पर **कॉपी** दबाने पर `aria-live` क्षेत्र के ज़रिए "कॉपी हो गया" घोषित होता है।
- स्थिति: **लंबित**। स्क्रीन रीडर (NVDA या Narrator) से परीक्षण अभी दर्ज नहीं हुआ है।

## प्रोजेक्ट संरचना

```text
Microsoft-Office-Installer/
├── install-gui.ps1 · install-cli.ps1   इंस्टॉलर: ग्राफ़िकल और कंसोल
├── index.html                          प्रोजेक्ट पेज (GitHub Pages)
├── README*.md                          7 भाषाओं में दस्तावेज़
├── assets/                             लोगो, स्क्रीनशॉट, आइकन, झंडे
├── docs/                               आर्किटेक्चर, समस्या-निवारण, निर्णय (ADR)
├── tests/                              कॉन्फ़िगरेशन टेस्ट
└── .github/                            टेम्पलेट और CI वर्कफ़्लो
```

रूट की फ़ाइलें: `CHANGELOG.md` · `CONTRIBUTING.md` · `CODE_OF_CONDUCT.md` · `SECURITY.md` · `LICENSE` · `.gitignore` · `.markdownlint.jsonc`

## अक्सर पूछे जाने वाले प्रश्न

<details>
<summary><b>क्या यह Office को एक्टिवेट करता है?</b></summary>

नहीं। बाद में अपनी प्रोडक्ट की या लाइसेंस से एक्टिवेट करें।

</details>

<details>
<summary><b>एडमिनिस्ट्रेटर अधिकार क्यों चाहिए?</b></summary>

Windows सभी उपयोगकर्ताओं के लिए Office तभी इंस्टॉल करता है जब इंस्टॉलर एडमिनिस्ट्रेटर अधिकारों के साथ चले।

</details>

<details>
<summary><b>Office पहले से इंस्टॉल है, तो क्या होगा?</b></summary>

इंस्टॉलर पहले पूछता है। सहमति देने पर वह Office बंद करके मौजूदा संस्करण हटा देता है। आपकी पुष्टि के बिना कुछ नहीं हटता।

</details>

<details>
<summary><b>Office 2024 में Publisher क्यों नहीं है?</b></summary>

Microsoft ने Office LTSC 2024 से Publisher हटा दिया है। यह 2021, 2019 और 2016 में अब भी उपलब्ध है।

</details>

<details>
<summary><b>कौन से संस्करण अभी भी समर्थित हैं?</b></summary>

Microsoft के [सपोर्ट समाप्ति पेज](https://learn.microsoft.com/en-us/microsoft-365-apps/end-of-support/resources) के अनुसार Office LTSC 2021 का समर्थन 13 अक्टूबर 2026 तक है, और Office 2019 व 2016 का 14 अक्टूबर 2025 तक। Office LTSC 2024 की मुख्य समर्थन समाप्ति तिथि उसके [लाइफ़साइकल पेज](https://learn.microsoft.com/en-us/lifecycle/products/office-ltsc-2024) पर 10/10/2029 06:59:59 PT दी गई है।

**याद दिलाना:** अक्टूबर 2029 से पहले इस दस्तावेज़ की Office 2024 से जुड़ी जानकारी की समीक्षा करें।

</details>

<details>
<summary><b>सत्यापन हैश कहाँ है?</b></summary>

**लंबित।** स्क्रिप्ट्स का SHA-256 अभी प्रकाशित नहीं हुआ है। तब तक चलाने से पहले स्क्रिप्ट पढ़ें (विकल्प 2)।

</details>

<details>
<summary><b>कुछ गड़बड़ हो गया?</b></summary>

हर चरण आपके टेम्प फ़ोल्डर में लॉग होता है। देखें [समस्या-निवारण गाइड](docs/troubleshooting.md)।

</details>

## संपर्क

<div align="center">

<a href="https://matthew-garay.github.io/Microsoft-Office-Installer/" title="प्रोजेक्ट पेज"><img src="assets/contact/web.svg" alt="प्रोजेक्ट पेज" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>

<br>

---

<sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; संस्करण 2.4.3 &nbsp;·&nbsp; MIT लाइसेंस</sub><br>
<sub>आइकन <a href="https://icons8.com">Icons8</a> द्वारा। Microsoft Office और इसके ऐप के नाम Microsoft के ट्रेडमार्क हैं।</sub>

</div>
