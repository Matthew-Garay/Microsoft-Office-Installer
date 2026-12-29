<div align="center">

<img src="assets/logos/office.png" alt="Logo de Office" width="88" height="88">

# Microsoft Office Installer

**Instala Microsoft Office en Windows con un solo comando de PowerShell.**

![Windows 10 | 11](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4?logo=windows&logoColor=white)
![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)
![Licencia MIT](https://img.shields.io/badge/License-MIT-green)

<br>

[English](README.md) &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; [हिन्दी](README.hi.md) &nbsp;·&nbsp; **Español** &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; [Deutsch](README.de.md)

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
    <td colspan="2" align="center"><a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="Página del proyecto" width="780"></a></td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="Versión gráfica" width="380"></picture><br><sub><b>Gráfica</b></sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="Versión de consola" width="380"><br><sub><b>Consola</b></sub></td>
  </tr>
</table>

</div>

<br>

## Inicio rápido

> [!IMPORTANT]
> Abre PowerShell **como administrador** (Inicio → PowerShell → *Ejecutar como administrador*).

### Gráfica · recomendada

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

### Consola

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### Sin preguntas · para técnicos

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
```

### Copia local

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
cd Microsoft-Office-Installer
.\install-gui.ps1
```

> [!TIP]
> Si Windows bloquea los scripts, ejecuta una vez: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass`

## Opciones

| Opción | Valores |
|:--|:--|
| `-Version` | `2024` · `2021` · `2019` · `2016` |
| `-Language` | `en-US` · `es-ES` · `fr-FR` · `de-DE` · `pt-BR` · `it-IT` · `nl-NL` · `pl-PL` · `ru-RU` · `ja-JP` |
| `-Apps` | `All`, o `Word` · `Excel` · `PowerPoint` · `Outlook` · `Access` · `Publisher` · `OneNote` · `SkypeForBusiness` · `Project` · `Visio` |
| `-Force` | Cierra Office y elimina el Office instalado. Sin él, no cambia nada. |
| `-Silent` | Oculta la ventana de instalación de Office. |

> [!NOTE]
> `-Version`, `-Language` y `-Apps` son obligatorios. Todo se comprueba antes de cambiar nada. Publisher no está disponible en 2024. Para herramientas de despliegue, añade `; exit $LASTEXITCODE` al final del comando (0 = instalado, 1 = fallido o detenido).

## Requisitos

| | Requisito | Detalles |
|:-:|:--|:--|
| <img src="assets/requirements/windows.svg" alt="" width="28" height="28"> | **Windows 10 u 11** | 32 o 64 bits |
| <img src="assets/requirements/powershell.svg" alt="" width="28" height="28"> | **PowerShell 5.1+** | Incluido en Windows |
| <img src="assets/requirements/admin.svg" alt="" width="28" height="28"> | **Administrador** | Office se instala para todos los usuarios del equipo |
| <img src="assets/requirements/disk.svg" alt="" width="28" height="28"> | **4 GB libres** | En la unidad del sistema (normalmente C:) |
| <img src="assets/requirements/network.svg" alt="" width="28" height="28"> | **Internet** | Office se descarga de los servidores de Microsoft |

## Preguntas frecuentes

<details>
<summary><b>¿Activa Office?</b></summary>

No. Actívalo después con tu clave de producto o licencia.

</details>

<details>
<summary><b>¿Por qué necesita derechos de administrador?</b></summary>

Windows instala Office para todos los usuarios solo si se ejecuta con derechos de administrador.

</details>

<details>
<summary><b>Office ya está instalado. ¿Qué pasa?</b></summary>

El instalador pregunta antes. Si aceptas, cierra Office y elimina la versión actual. No se elimina nada sin tu confirmación.

</details>

<details>
<summary><b>¿Por qué falta Publisher en 2024?</b></summary>

Microsoft lo retiró de Office LTSC 2024. Sigue disponible para 2021, 2019 y 2016.

</details>

<details>
<summary><b>Algo salió mal</b></summary>

Cada paso se registra en la carpeta temporal. Consulta la [guía de solución de problemas](docs/troubleshooting.md).

</details>

## Estructura del proyecto

```text
Microsoft-Office-Installer/
├── install-gui.ps1                  # versión gráfica
├── install-cli.ps1                  # versión de consola
├── index.html                       # página del proyecto (GitHub Pages)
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

## Contacto

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Versión 2.4.3 &nbsp;·&nbsp; Licencia MIT</sub><br>
  <sub>Iconos de <a href="https://icons8.com">Icons8</a>. Microsoft Office y sus nombres de aplicación son marcas de Microsoft.</sub>
</div>
