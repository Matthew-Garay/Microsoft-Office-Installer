<div align="center">

<img src="assets/logos/office.png" alt="Logo de Office" width="88" height="88">

# Microsoft Office Installer

**Instala Office 2024, 2021, 2019 o 2016 en Windows directamente desde los servidores de Microsoft con un solo comando de PowerShell, en ventana o en la consola.
**

<br>

[English](README.md) &nbsp;·&nbsp; **Español** &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; [Deutsch](README.de.md) &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; [العربية](README.ar.md) &nbsp;·&nbsp; [हिन्दी](README.hi.md)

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

## Metadatos y SEO

- **Título:** Microsoft Office Installer
- **Descripción:** Instala Office 2024, 2021, 2019 o 2016 en Windows directamente desde los servidores de Microsoft con un solo comando de PowerShell, en ventana o en la consola.
- **URL canónica:** `https://matthew-garay.github.io/Microsoft-Office-Installer/` (`<link rel="canonical">` en `index.html`).
- **Limitación:** los metadatos de la página del proyecto están solo en inglés. El proyecto no tiene una URL por idioma, así que los buscadores indexan una sola versión. Los demás idiomas se abren desde el menú de idiomas de la página.
- **Para escalar a i18n real:** crear una ruta por idioma (por ejemplo `/es/` o `/ar/`), añadir `<link rel="alternate" hreflang="…">` en cada ruta apuntando a todas las demás, y dar a cada ruta su propia URL canónica.

## Descripción del proyecto

Microsoft Office Installer descarga Office con la herramienta oficial de despliegue de Microsoft (Office Deployment Tool) e instala Office en Windows con un solo comando de PowerShell. Tiene una versión gráfica, una versión de consola y un modo sin preguntas para técnicos. Solo instala Office; no lo activa.

## Cómo se instala

<table>
  <tr>
    <td width="33%" valign="top"><a href="#opción-1--un-solo-comando-recomendada"><b>1 · Un solo comando</b></a><br><sub>Para la mayoría. Pega una línea en PowerShell y elige todo en una ventana.</sub></td>
    <td width="33%" valign="top"><a href="#opción-2--usar-una-copia-local"><b>2 · Copia local</b></a><br><sub>Lee el script antes de ejecutarlo.</sub></td>
    <td width="33%" valign="top"><a href="#opción-3--sin-preguntas-para-técnicos"><b>3 · Sin preguntas</b></a><br><sub>Para técnicos: versión, idioma y apps en el comando, sin preguntas.</sub></td>
  </tr>
</table>

<br>

> [!IMPORTANT]
> Ejecuta PowerShell **como administrador**. Los scripts se detienen si no tienen permisos de administrador.

### Opción 1 · Un solo comando (recomendada)

#### 1. Abre PowerShell como administrador

Abre el **menú Inicio**, busca **PowerShell**, haz clic derecho y elige **Ejecutar como administrador**.

#### 2. Permite scripts (solo la primera vez)

Solo si Windows bloquea los scripts:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

#### 3. Ejecuta la versión que quieras

**Versión gráfica · recomendada**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

**Versión de consola**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### Opción 2 · Usar una copia local

Úsala si quieres leer el script antes de ejecutarlo.

**1.** Descarga el repositorio con **Code → Download ZIP** y descomprímelo, o clónalo:

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
```

**2.** Abre PowerShell como administrador dentro de la carpeta.

**3.** Ejecuta la versión que quieras:

```powershell
.\install-gui.ps1    # versión gráfica
.\install-cli.ps1    # versión de consola
```

### Opción 3 · Sin preguntas (para técnicos)

La versión de consola puede recibir la versión, el idioma y las aplicaciones en el comando e instalar sin preguntar nada. Los valores se explican en [Opciones](#opciones).

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language es-ES -Apps Word,Excel,PowerPoint
```

Para herramientas de despliegue que leen el código de salida (0 = instalado, 1 = falló o se detuvo), termina el comando con `; exit $LASTEXITCODE`:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language es-ES -Apps All -Force -Silent; exit $LASTEXITCODE"
```

> [!NOTE]
> La herramienta solo instala Office. No lo activa. Actívalo después con tu propia clave de producto o licencia.

## Opciones

### ![obligatoria](https://img.shields.io/badge/obligatoria-0078D4?style=flat-square) `-Version`

**Valores** &nbsp; `2024` `2021` `2019` `2016`

La versión de Office que se instala.

### ![obligatoria](https://img.shields.io/badge/obligatoria-0078D4?style=flat-square) `-Language`

**Valores** &nbsp; `en-US` `es-ES` `fr-FR` `de-DE` `pt-BR` `it-IT` `nl-NL` `pl-PL` `ru-RU` `ja-JP`

El idioma de la instalación de Office.

### ![obligatoria](https://img.shields.io/badge/obligatoria-0078D4?style=flat-square) `-Apps`

**Valores** &nbsp; `All` `Word` `Excel` `PowerPoint` `Outlook` `Access` `Publisher` `OneNote` `SkypeForBusiness` `Project` `Visio`

Publisher no está disponible con 2024.

### ![opcional](https://img.shields.io/badge/opcional-6E7681?style=flat-square) `-Force`

Cierra los programas de Office abiertos y quita el Office instalado. Sin esta opción, el instalador se detiene y no cambia nada.

### ![opcional](https://img.shields.io/badge/opcional-6E7681?style=flat-square) `-Silent`

Oculta la ventana de instalación de Office.

> [!NOTE]
> Las tres opciones obligatorias se revisan antes de cambiar nada. Un valor incorrecto detiene el instalador y muestra los valores válidos. Con una copia local, usa `.\install-cli.ps1 -Version 2024 ...`.

## Requisitos

### <img src="assets/requirements/windows.svg" alt="" width="28" height="28"> Windows 10 u 11

- 32 o 64 bits.
- Compruébalo con `winver`.

### <img src="assets/requirements/powershell.svg" alt="" width="28" height="28"> PowerShell 5.1 o posterior

- Incluido en Windows 10 y 11.
- Compruébalo con `$PSVersionTable.PSVersion`.

### <img src="assets/requirements/admin.svg" alt="" width="28" height="28"> Derechos de administrador

- El título de la ventana de PowerShell empieza por *Administrador:*.
- Office se instala para todos los usuarios del equipo.

### <img src="assets/requirements/disk.svg" alt="" width="28" height="28"> 4 GB libres en la unidad del sistema

- Normalmente `C:`. Se comprueba antes de descargar nada.
- Compruébalo con `Get-PSDrive C`.

### <img src="assets/requirements/network.svg" alt="" width="28" height="28"> Conexión a Internet

- Office se descarga desde los servidores de Microsoft.

### Prueba con lector de pantalla (página del proyecto)

- Al pulsar **Copiar** en la página del proyecto, se anuncia "Copiado" mediante una región `aria-live`.
- Estado: **PENDIENTE**. La prueba con un lector de pantalla (NVDA o Narrador) aún no está registrada.

## Estructura del proyecto

```text
Microsoft-Office-Installer/
├── install-gui.ps1 · install-cli.ps1   instaladores: gráfico y consola
├── index.html                          página del proyecto (GitHub Pages)
├── README*.md                          documentación en 7 idiomas
├── assets/                             logotipos, capturas, iconos, banderas
├── docs/                               arquitectura, solución de problemas, decisiones (ADR)
├── tests/                              pruebas de configuración
└── .github/                            plantillas y flujos de CI
```

Archivos de la raíz: `CHANGELOG.md` · `CONTRIBUTING.md` · `CODE_OF_CONDUCT.md` · `SECURITY.md` · `LICENSE` · `.gitignore` · `.markdownlint.jsonc`

## Preguntas frecuentes

<details>
<summary><b>¿Activa Office?</b></summary>

No. Actívalo después con tu propia clave de producto o licencia.

</details>

<details>
<summary><b>¿Por qué necesita derechos de administrador?</b></summary>

Windows instala Office para todos los usuarios solo cuando el instalador se ejecuta con derechos de administrador.

</details>

<details>
<summary><b>Office ya está instalado. ¿Qué pasa?</b></summary>

El instalador pregunta antes. Si aceptas, cierra Office y elimina la versión actual. No se elimina nada sin tu confirmación.

</details>

<details>
<summary><b>¿Por qué falta Publisher en 2024?</b></summary>

Microsoft retiró Publisher de Office LTSC 2024. Sigue disponible para 2021, 2019 y 2016.

</details>

<details>
<summary><b>¿Qué versiones siguen con soporte?</b></summary>

La [página de fin de soporte de Microsoft](https://learn.microsoft.com/en-us/microsoft-365-apps/end-of-support/resources) indica Office LTSC 2021 hasta el 13 de octubre de 2026, y Office 2019 y 2016 hasta el 14 de octubre de 2025. Office LTSC 2024 tiene como fecha de fin del soporte principal el 10/10/2029 06:59:59 PT, según su [página del ciclo de vida](https://learn.microsoft.com/en-us/lifecycle/products/office-ltsc-2024).

**Recordatorio:** revisa la información de Office 2024 de este documento antes de octubre de 2029.

</details>

<details>
<summary><b>¿Dónde está el hash de verificación?</b></summary>

**PENDIENTE.** El SHA-256 de los scripts todavía no está publicado. Mientras tanto, lee el script antes de ejecutarlo (Opción 2).

</details>

<details>
<summary><b>Algo salió mal</b></summary>

Cada paso se registra en la carpeta temporal. Consulta la [guía de solución de problemas](docs/troubleshooting.md).

</details>

## Contacto

<div align="center">

[![Página del proyecto](https://img.shields.io/badge/P%C3%A1gina_del_proyecto-0078D4?style=for-the-badge&logo=githubpages&logoColor=white)](https://matthew-garay.github.io/Microsoft-Office-Installer/)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Matthew-Garay)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/matthewgarayperez/)
[![Gmail](https://img.shields.io/badge/Gmail-EA4335?style=for-the-badge&logo=gmail&logoColor=white)](mailto:1911.garay.perez@gmail.com)

<br>

---

<sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Versión 2.4.3 &nbsp;·&nbsp; Licencia MIT</sub><br>
<sub>Iconos de <a href="https://icons8.com">Icons8</a>. Microsoft Office y sus nombres de aplicación son marcas de Microsoft.</sub>

</div>
