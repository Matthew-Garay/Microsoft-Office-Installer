<div align="center">

<img src="assets/logos/office.png" alt="Office 标志" width="88" height="88">

# Microsoft Office 安装器

**通过一条 PowerShell 命令，直接从微软服务器在 Windows 上安装 Office 2024、2021、2019 或 2016，可在窗口或控制台中操作。
**

<br>

[English](README.md) &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; [Deutsch](README.de.md) &nbsp;·&nbsp; **中文** &nbsp;·&nbsp; [العربية](README.ar.md) &nbsp;·&nbsp; [हिन्दी](README.hi.md)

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
  <a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="项目页面" width="900"></a><br>
  <sub><b>项目页面</b> · 一键复制安装命令</sub>
</p>

<table>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="图形界面版" width="480"></picture><br><sub><b>图形界面版</b> · 在一个窗口中选择版本、语言和应用</sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="控制台版" width="480"><br><sub><b>控制台版</b> · 在 PowerShell 中逐步完成</sub></td>
  </tr>
</table>

</div>

<br>

## 元数据与 SEO

- **标题：** Microsoft Office Installer
- **描述：** 通过一条 PowerShell 命令，直接从微软服务器在 Windows 上安装 Office 2024、2021、2019 或 2016，可在窗口或控制台中操作。
- **规范 URL：** `https://matthew-garay.github.io/Microsoft-Office-Installer/`（`index.html` 中的 `<link rel="canonical">`）。
- **限制：** 项目页面的元数据只有英文。项目没有按语言划分的 URL，因此搜索引擎只会收录一个版本。其他语言需通过页面上的语言菜单切换。
- **扩展为真正的 i18n：** 为每种语言建立一个路由（例如 `/zh/` 或 `/ar/`），在每个路由上添加指向所有其他路由的 `<link rel="alternate" hreflang="…">`，并为每个路由设置各自的规范 URL。

## 项目简介

Microsoft Office Installer 使用微软官方的 Office 部署工具（Office Deployment Tool）下载 Office，并通过一条 PowerShell 命令在 Windows 上安装。它提供图形界面版、控制台版，以及供技术人员使用的免询问模式。它只安装 Office，不会激活。

## 安装方法

<table>
  <tr>
    <td width="33%" valign="top"><a href="#方式-1--一条命令推荐
"><b>1 · 一条命令</b></a><br><sub>适合大多数人。在 PowerShell 中粘贴一行命令，并在窗口中完成所有选择。</sub></td>
    <td width="33%" valign="top"><a href="#方式-2--使用本地副本
"><b>2 · 本地副本</b></a><br><sub>运行前先阅读脚本。</sub></td>
    <td width="33%" valign="top"><a href="#方式-3--无需询问适合技术人员
"><b>3 · 无需询问</b></a><br><sub>适合技术人员：在命令中指定版本、语言和应用，无需提示。</sub></td>
  </tr>
</table>

<br>

> [!IMPORTANT]
> 请以**管理员身份**运行 PowerShell。若未提升权限，脚本会停止。

### 方式 1 · 一条命令（推荐）

#### 1. 以管理员身份打开 PowerShell

打开**开始菜单**，搜索 **PowerShell**，右键单击并选择**以管理员身份运行**。

#### 2. 允许运行脚本（仅第一次）

仅当 Windows 阻止脚本时执行：

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

#### 3. 运行您想要的版本

**图形界面版 · 推荐**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

**控制台版**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### 方式 2 · 使用本地副本

如果您想在运行前先阅读脚本，请使用此方式。

**1.** 通过 **Code → Download ZIP** 下载仓库并解压，或克隆它：

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
```

**2.** 在该文件夹中以管理员身份打开 PowerShell。

**3.** 运行您想要的版本：

```powershell
.\install-gui.ps1    # 图形界面版
.\install-cli.ps1    # 控制台版
```

### 方式 3 · 无需询问（适合技术人员）

控制台版可以在命令中指定版本、语言和应用，并且无需任何询问即可安装。

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
```

对于读取退出代码的部署工具（0 = 已安装，1 = 失败或已停止），请在命令末尾加上 `; exit $LASTEXITCODE`：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps All -Force -Silent; exit $LASTEXITCODE"
```

## 系统要求

<table>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/windows.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Windows 10 或 11</b><br><sub>32 位或 64 位。</sub><br><sub>使用 <code>winver</code> 检查。</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/powershell.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>PowerShell 5.1 或更高版本</b><br><sub>Windows 10 和 11 已自带。</sub><br><sub>使用 <code>$PSVersionTable.PSVersion</code> 检查。</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/admin.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>管理员权限</b><br><sub>PowerShell 窗口标题以 <i>Administrator:</i> 开头。</sub><br><sub>Office 会为该电脑的所有用户安装。</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/disk.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>系统盘可用空间 4 GB</b><br><sub>通常为 <code>C:</code>。下载前会先检查。</sub><br><sub>使用 <code>Get-PSDrive C</code> 检查。</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/network.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>互联网连接</b><br><sub>Office 从微软服务器下载。</sub></td>
  </tr>
</table>

### 屏幕阅读器测试（项目页面）

- 在项目页面点击**复制**后，会通过 `aria-live` 区域播报“已复制”。
- 状态：**待定**。尚未记录使用屏幕阅读器（NVDA 或讲述人）的测试结果。

## 项目结构

```text
Microsoft-Office-Installer/
├── install-gui.ps1 · install-cli.ps1   安装程序：图形界面和控制台
├── index.html                          项目页面（GitHub Pages）
├── README*.md                          7 种语言的文档
├── assets/                             标志、截图、图标、旗帜
├── docs/                               架构、故障排除、设计决策（ADR）
├── tests/                              配置测试
└── .github/                            模板和 CI 工作流
```

根目录文件：`CHANGELOG.md` · `CONTRIBUTING.md` · `CODE_OF_CONDUCT.md` · `SECURITY.md` · `LICENSE` · `.gitignore` · `.markdownlint.jsonc`

## 常见问题

<details>
<summary><b>会激活 Office 吗？</b></summary>

不会。之后请使用您自己的产品密钥或许可证激活。

</details>

<details>
<summary><b>为什么需要管理员权限？</b></summary>

只有以管理员权限运行安装程序时，Windows 才会为所有用户安装 Office。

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
<summary><b>哪些版本仍在支持期内？</b></summary>

微软的[支持终止页面](https://learn.microsoft.com/en-us/microsoft-365-apps/end-of-support/resources)列出：Office LTSC 2021 支持至 2026 年 10 月 13 日；Office 2019 和 2016 支持至 2025 年 10 月 14 日。Office LTSC 2024 在其[生命周期页面](https://learn.microsoft.com/en-us/lifecycle/products/office-ltsc-2024)上的主流支持结束时间为 10/10/2029 06:59:59 PT。

**提醒：** 请在 2029 年 10 月之前复查本文档中关于 Office 2024 的信息。

</details>

<details>
<summary><b>校验哈希在哪里？</b></summary>

**待定。** 脚本的 SHA-256 尚未发布。在此之前，请先阅读脚本再运行（方式 2）。

</details>

<details>
<summary><b>出错了怎么办？</b></summary>

每个步骤都会记录在临时文件夹中。请参阅[故障排除指南](docs/troubleshooting.md)。

</details>

## 联系方式

<div align="center">

<a href="https://matthew-garay.github.io/Microsoft-Office-Installer/" title="项目页面"><img src="assets/contact/web.svg" alt="项目页面" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>

<br>

---

<sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; 版本 2.4.3 &nbsp;·&nbsp; MIT 许可证</sub><br>
<sub>图标来自 <a href="https://icons8.com">Icons8</a>。Microsoft Office 及其应用名称和标志是微软的商标。</sub>

</div>
