<div align="center">

<img src="assets/logos/office.png" alt="شعار Office" width="88" height="88">

# Microsoft Office Installer

**ثبّت Office 2024 أو 2021 أو 2019 أو 2016 على Windows مباشرةً من خوادم Microsoft بأمر PowerShell واحد، في نافذة أو في الوحدة الطرفية.
**

<br>

<div dir="ltr">

[English](README.md) &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; [Deutsch](README.de.md) &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; **العربية** &nbsp;·&nbsp; [हिन्दी](README.hi.md)

</div>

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
  <a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="صفحة المشروع" width="900"></a><br>
  <sub><b>صفحة المشروع</b> · انسخ أمر التثبيت بنقرة واحدة</sub>
</p>

<table>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="النسخة الرسومية" width="480"></picture><br><sub><b>النسخة الرسومية</b> · الإصدار واللغة والتطبيقات في نافذة واحدة</sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="نسخة الوحدة الطرفية" width="480"><br><sub><b>نسخة الوحدة الطرفية</b> · خطوة بخطوة في PowerShell</sub></td>
  </tr>
</table>

</div>

<br>

<div dir="rtl" align="right">

## البيانات الوصفية وتحسين محركات البحث (SEO)

- **العنوان:** Microsoft Office Installer
- **الوصف:** ثبّت Office 2024 أو 2021 أو 2019 أو 2016 على Windows مباشرةً من خوادم Microsoft بأمر PowerShell واحد، في نافذة أو في الوحدة الطرفية.
- **الرابط القانوني (Canonical):** `https://matthew-garay.github.io/Microsoft-Office-Installer/` (وسم `<link rel="canonical">` في `index.html`).
- **القيد:** بيانات الصفحة الوصفية باللغة الإنجليزية فقط. لا يملك المشروع رابطاً منفصلاً لكل لغة، لذلك تفهرس محركات البحث نسخة واحدة. تُفتح اللغات الأخرى من قائمة اللغات في الصفحة.
- **للتوسع إلى i18n حقيقي:** أنشئ مساراً لكل لغة (مثل `/ar/`)، وأضف `<link rel="alternate" hreflang="…">` في كل مسار يشير إلى جميع المسارات الأخرى، وامنح كل مسار رابطه القانوني الخاص.

## وصف المشروع

يُنزّل Microsoft Office Installer برنامج Office باستخدام أداة النشر الرسمية من Microsoft (Office Deployment Tool)، ويثبّته على Windows بأمر PowerShell واحد. يتوفر بنسخة رسومية، ونسخة للوحدة الطرفية، ووضع بلا أسئلة للفنيين. يثبّت Office فقط ولا يفعّله.

## طريقة التثبيت

<table>
  <tr>
    <td width="33%" valign="top"><a href="#الخيار-1--أمر-واحد-موصى-به
"><b>1 · أمر واحد</b></a><br><sub>للأغلبية. الصق سطراً واحداً في PowerShell واختر كل شيء من نافذة.</sub></td>
    <td width="33%" valign="top"><a href="#الخيار-2--استخدام-نسخة-محلية
"><b>2 · نسخة محلية</b></a><br><sub>اقرأ السكربت قبل تشغيله.</sub></td>
    <td width="33%" valign="top"><a href="#الخيار-3--بدون-أسئلة-للفنيين
"><b>3 · بدون أسئلة</b></a><br><sub>للفنيين: الإصدار واللغة والتطبيقات داخل الأمر، دون أي أسئلة.</sub></td>
  </tr>
</table>

<br>

> [!IMPORTANT]
> شغّل PowerShell **كمسؤول**. تتوقف السكربتات إذا لم تُشغَّل بصلاحيات مرتفعة.

### الخيار 1 · أمر واحد (موصى به)

#### 1. افتح PowerShell كمسؤول

افتح **قائمة ابدأ**، وابحث عن **PowerShell**، ثم انقر عليه بالزر الأيمن واختر **تشغيل كمسؤول (Run as administrator)**.

#### 2. اسمح بتشغيل السكربتات (مرة واحدة فقط)

فقط إذا حجبها Windows:

<div dir="ltr" align="left">

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

</div>

#### 3. شغّل النسخة التي تريدها

**النسخة الرسومية · موصى بها**

<div dir="ltr" align="left">

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

</div>

**نسخة الوحدة الطرفية**

<div dir="ltr" align="left">

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

</div>

### الخيار 2 · استخدام نسخة محلية

استخدمه إذا أردت قراءة السكربت قبل تشغيله.

**1.** نزّل المستودع عبر **Code → Download ZIP** وفك ضغطه، أو استنسخه:

<div dir="ltr" align="left">

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
```

</div>

**2.** افتح PowerShell كمسؤول داخل المجلد.

**3.** شغّل النسخة التي تريدها:

<div dir="ltr" align="left">

```powershell
.\install-gui.ps1    # النسخة الرسومية
.\install-cli.ps1    # نسخة الوحدة الطرفية
```

</div>

### الخيار 3 · بدون أسئلة (للفنيين)

تستطيع نسخة الوحدة الطرفية استقبال الإصدار واللغة والتطبيقات داخل الأمر، ثم التثبيت دون أي سؤال.

<div dir="ltr" align="left">

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
```

</div>

لأدوات النشر التي تقرأ رمز الخروج (0 = تم التثبيت، 1 = فشل أو توقف)، أنهِ الأمر بـ `; exit $LASTEXITCODE`:

<div dir="ltr" align="left">

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps All -Force -Silent; exit $LASTEXITCODE"
```

</div>

## المتطلبات

<table>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/windows.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Windows 10 أو 11</b><br><sub>32 أو 64 بت.</sub><br><sub>تحقّق بالأمر <code>winver</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/powershell.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>PowerShell 5.1 أو أحدث</b><br><sub>مضمّن في Windows 10 و11.</sub><br><sub>تحقّق بالأمر <code>$PSVersionTable.PSVersion</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/admin.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>صلاحيات المسؤول</b><br><sub>يبدأ عنوان نافذة PowerShell بـ <i>Administrator:</i>.</sub><br><sub>يُثبَّت Office لكل مستخدمي الجهاز.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/disk.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>4 GB مساحة حرة على قرص النظام</b><br><sub>عادةً <code>C:</code>. تُفحص قبل أي تنزيل.</sub><br><sub>تحقّق بالأمر <code>Get-PSDrive C</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/network.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>اتصال بالإنترنت</b><br><sub>يُنزَّل Office من خوادم Microsoft.</sub></td>
  </tr>
</table>

### اختبار قارئ الشاشة (صفحة المشروع)

- عند الضغط على **نسخ** في صفحة المشروع، يُعلَن "تم النسخ" عبر منطقة `aria-live`.
- الحالة: **معلّق**. لم يُسجَّل بعد اختبار بقارئ شاشة (NVDA أو Narrator).

## بنية المشروع

<div dir="ltr" align="left">

```text
Microsoft-Office-Installer/
├── install-gui.ps1 · install-cli.ps1   المثبّتات: رسومي ووحدة طرفية
├── index.html                          صفحة المشروع (GitHub Pages)
├── README*.md                          التوثيق بـ 7 لغات
├── assets/                             الشعارات واللقطات والأيقونات والأعلام
├── docs/                               البنية، وحل المشكلات، والقرارات (ADR)
├── tests/                              اختبارات الإعداد
└── .github/                            القوالب وسير عمل CI
```

</div>

ملفات الجذر: `CHANGELOG.md` · `CONTRIBUTING.md` · `CODE_OF_CONDUCT.md` · `SECURITY.md` · `LICENSE` · `.gitignore` · `.markdownlint.jsonc`

## الأسئلة الشائعة

<details>
<summary><b>هل يفعّل Office؟</b></summary>

لا. فعّله لاحقاً بمفتاح المنتج أو الترخيص الخاص بك.

</details>

<details>
<summary><b>لماذا يحتاج إلى صلاحيات المسؤول؟</b></summary>

لا يثبّت Windows برنامج Office لكل المستخدمين إلا عندما يعمل المثبّت بصلاحيات المسؤول.

</details>

<details>
<summary><b>Office مثبّت مسبقاً. ماذا يحدث؟</b></summary>

يسأل المثبّت أولاً. إذا وافقت، يغلق Office ويزيل النسخة الحالية. لا يُحذف شيء دون تأكيدك.

</details>

<details>
<summary><b>لماذا لا يوجد Publisher في 2024؟</b></summary>

سحبت Microsoft برنامج Publisher من Office LTSC 2024. ما زال متوفراً للإصدارات 2021 و2019 و2016.

</details>

<details>
<summary><b>ما الإصدارات التي ما زالت مدعومة؟</b></summary>

تذكر [صفحة انتهاء الدعم من Microsoft](https://learn.microsoft.com/en-us/microsoft-365-apps/end-of-support/resources) أن Office LTSC 2021 مدعوم حتى 13 أكتوبر 2026، وأن Office 2019 و2016 مدعومان حتى 14 أكتوبر 2025. أما Office LTSC 2024 فتاريخ انتهاء دعمه الرئيسي 10/10/2029 06:59:59 PT حسب [صفحة دورة حياته](https://learn.microsoft.com/en-us/lifecycle/products/office-ltsc-2024).

**تذكير:** راجع معلومات Office 2024 في هذا المستند قبل أكتوبر 2029.

</details>

<details>
<summary><b>أين تجزئة التحقق (hash)؟</b></summary>

**معلّق.** لم يُنشر بعد قيمة SHA-256 للسكربتات. إلى ذلك الحين، اقرأ السكربت قبل تشغيله (الخيار 2).

</details>

<details>
<summary><b>حدث خطأ ما؟</b></summary>

تُسجَّل كل خطوة في مجلد الملفات المؤقتة. راجع [دليل حل المشكلات](docs/troubleshooting.md).

</details>

## التواصل

<div align="center">

<a href="https://matthew-garay.github.io/Microsoft-Office-Installer/" title="صفحة المشروع"><img src="assets/contact/web.svg" alt="صفحة المشروع" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>

<br>

---

<sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; الإصدار 2.4.3 &nbsp;·&nbsp; ترخيص MIT</sub><br>
<sub>الأيقونات من <a href="https://icons8.com">Icons8</a>. Microsoft Office وأسماء تطبيقاته وشعاراته علامات تجارية لشركة Microsoft.</sub>

</div>

</div>
