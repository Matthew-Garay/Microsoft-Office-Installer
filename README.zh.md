<div align="center">

<img src="assets/logos/office.png" alt="Office 标志" width="88" height="88">

# Microsoft Office 安装器

**用一条 PowerShell 命令在 Windows 上安装 Microsoft Office。**

![Windows 10 | 11](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4?logo=windows&logoColor=white)
![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)
![MIT 许可证](https://img.shields.io/badge/License-MIT-green)

<br>

[English](README.md) &nbsp;·&nbsp; **中文** &nbsp;·&nbsp; [हिन्दी](README.hi.md) &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; [Deutsch](README.de.md)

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
    <td colspan="2" align="center"><a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="项目页面" width="780"></a></td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="图形界面版" width="380"></picture><br><sub><b>图形界面</b></sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="控制台版" width="380"><br><sub><b>控制台</b></sub></td>
  </tr>
</table>

</div>

<br>

## 快速开始

> [!IMPORTANT]
> 请以**管理员身份**打开 PowerShell（开始菜单 → PowerShell → *以管理员身份运行*）。

### 图形界面 · 推荐

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

### 控制台

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### 无人值守 · 适合技术人员

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
```

### 本地副本

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
cd Microsoft-Office-Installer
.\install-gui.ps1
```

> [!TIP]
> 如果 Windows 阻止运行脚本，请先执行一次：`Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass`

## 参数

| 参数 | 可选值 |
|:--|:--|
| `-Version` | `2024` · `2021` · `2019` · `2016` |
| `-Language` | `en-US` · `es-ES` · `fr-FR` · `de-DE` · `pt-BR` · `it-IT` · `nl-NL` · `pl-PL` · `ru-RU` · `ja-JP` |
| `-Apps` | `All`，或 `Word` · `Excel` · `PowerPoint` · `Outlook` · `Access` · `Publisher` · `OneNote` · `SkypeForBusiness` · `Project` · `Visio` |
| `-Force` | 关闭 Office，并卸载已安装的 Office。不加此参数则不做任何更改。 |
| `-Silent` | 隐藏 Office 安装窗口。 |

> [!NOTE]
> `-Version`、`-Language` 和 `-Apps` 为必填项。所有内容都会在更改前检查。2024 版不提供 Publisher。部署工具可在命令末尾加上 `; exit $LASTEXITCODE`（0 = 已安装，1 = 失败或已停止）。

## 系统要求

| | 要求 | 说明 |
|:-:|:--|:--|
| <img src="assets/requirements/windows.svg" alt="" width="28" height="28"> | **Windows 10 或 11** | 32 位或 64 位 |
| <img src="assets/requirements/powershell.svg" alt="" width="28" height="28"> | **PowerShell 5.1+** | Windows 自带 |
| <img src="assets/requirements/admin.svg" alt="" width="28" height="28"> | **管理员权限** | Office 会为该电脑的所有用户安装 |
| <img src="assets/requirements/disk.svg" alt="" width="28" height="28"> | **可用空间 4 GB** | 系统盘（通常为 C:） |
| <img src="assets/requirements/network.svg" alt="" width="28" height="28"> | **互联网连接** | Office 从微软服务器下载 |

## 常见问题

<details>
<summary><b>会激活 Office 吗？</b></summary>

不会。之后请使用您自己的产品密钥或许可证激活。

</details>

<details>
<summary><b>为什么需要管理员权限？</b></summary>

只有以管理员权限运行，Windows 才会为所有用户安装 Office。

</details>

<details>
<summary><b>已经安装了 Office，会怎样？</b></summary>

安装程序会先询问。若您同意，它会关闭 Office 并卸载当前版本。未经您确认，不会删除任何内容。

</details>

<details>
<summary><b>为什么 2024 版没有 Publisher？</b></summary>

微软已将 Publisher 从 Office LTSC 2024 中移除。2021、2019 和 2016 版仍可使用。

</details>

<details>
<summary><b>出错了怎么办？</b></summary>

每个步骤都会记录在临时文件夹中。请参阅[故障排除指南](docs/troubleshooting.md)。

</details>

## 项目结构

```text
Microsoft-Office-Installer/
├── install-gui.ps1                  # 图形界面版
├── install-cli.ps1                  # 控制台版
├── index.html                       # 项目页面（GitHub Pages）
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

## 联系方式

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; 版本 2.4.3 &nbsp;·&nbsp; MIT 许可证</sub><br>
  <sub>图标来自 <a href="https://icons8.com">Icons8</a>。Microsoft Office 及其应用名称和标志是微软的商标。</sub>
</div>
