<div align="center">

<img src="assets/logos/office.png" alt="Logo de Office" width="88" height="88">

# Microsoft Office Installer

**Descarga e instala Microsoft Office en Windows con un solo comando de PowerShell.**

Office LTSC 2024, 2021, 2019 y 2016 &nbsp;·&nbsp; Versión gráfica y de consola &nbsp;·&nbsp; Sin dependencias externas

[English](README.md) &nbsp;·&nbsp; **Español** &nbsp;·&nbsp; [Français](README.fr.md) &nbsp;·&nbsp; [Deutsch](README.de.md)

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
<img src="assets/screenshots/gui-light.png" alt="La versión gráfica: versión, idioma y aplicaciones en una sola ventana" width="760">
</picture>
</p>

<br>

## Cómo se instala

> [!IMPORTANT]
> Ejecuta PowerShell **como administrador**. Los scripts se detienen si no tienen permisos de administrador.

### Opción 1 · Un solo comando (recomendada)

**1.** Abre el **menú Inicio**, busca **PowerShell**, haz clic derecho y elige **Ejecutar como administrador**.

**2.** Solo la primera vez, y solo si Windows bloquea los scripts:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

**3.** Ejecuta la versión que quieras.

**Versión gráfica** · recomendada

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

La versión de consola puede recibir la versión, el idioma y las aplicaciones en el comando e instalar sin preguntar nada:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language es-ES -Apps Word,Excel,PowerPoint
```

| Opción | Valores |
| --- | --- |
| `-Version` | `2024`, `2021`, `2019` o `2016` |
| `-Language` | `en-US`, `es-ES`, `fr-FR`, `de-DE`, `pt-BR`, `it-IT`, `nl-NL`, `pl-PL`, `ru-RU` o `ja-JP` |
| `-Apps` | `All`, o cualquiera de `Word`, `Excel`, `PowerPoint`, `Outlook`, `Access`, `Publisher`, `OneNote`, `SkypeForBusiness`, `Project`, `Visio` (Publisher no está disponible con 2024) |
| `-Force` | Cierra los programas de Office abiertos y quita el Office instalado. Sin esta opción, el instalador se detiene y no cambia nada. |
| `-Silent` | Oculta la ventana de instalación de Office. |

`-Version`, `-Language` y `-Apps` son obligatorias las tres. Todo se revisa antes de cambiar nada, y un valor incorrecto se detiene con un mensaje que indica los valores válidos. Con una copia local, usa `.\install-cli.ps1 -Version 2024 ...`.

Para herramientas de despliegue que leen el código de salida (0 = instalado, 1 = falló o se detuvo), termina el comando con `; exit $LASTEXITCODE`:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language es-ES -Apps All -Force -Silent; exit $LASTEXITCODE"
```

> [!NOTE]
> La herramienta solo instala Office. No lo activa. Actívalo después con tu propia clave de producto o licencia.

<br>

## Requisitos del sistema

<table>
  <tr>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/windows.svg" alt="" width="48" height="48"><br><b>Windows 10 u 11</b><br><sub>32 o 64 bits</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/powershell.svg" alt="" width="48" height="48"><br><b>PowerShell 5.1+</b><br><sub>Incluido en Windows</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/admin.svg" alt="" width="48" height="48"><br><b>Administrador</b><br><sub>Office se instala para todos los usuarios</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/disk.svg" alt="" width="48" height="48"><br><b>4 GB libres</b><br><sub>En la unidad del sistema</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/network.svg" alt="" width="48" height="48"><br><b>Internet</b><br><sub>Hacia los servidores de Microsoft</sub></td>
  </tr>
</table>

<br>

## Preguntas frecuentes

<details>
<summary><b>¿Esto activa Office?</b></summary>
<br>
No. El instalador solo instala Office. Actívalo después con tu propia clave de producto o licencia.
</details>

<details>
<summary><b>¿Por qué necesita permisos de administrador?</b></summary>
<br>
Office se instala para todos los usuarios del PC, y Windows solo lo permite con permisos de administrador. Los scripts se detienen si PowerShell no se ejecuta como administrador.
</details>

<details>
<summary><b>¿Qué revisa antes de instalar?</b></summary>
<br>
Windows 10 u 11, al menos 4 GB libres en la unidad del sistema, un reinicio pendiente de Windows, un Office antiguo instalado con el instalador MSI, programas de Office abiertos y el servicio Click-to-Run. No se descarga ni se cambia nada hasta que la revisión sale bien.
</details>

<details>
<summary><b>Ya tengo Office instalado. ¿Qué pasa?</b></summary>
<br>
El instalador te avisa y pregunta antes de hacer nada. Si aceptas, cierra los programas de Office abiertos y quita el Office Click-to-Run actual antes de instalar la nueva versión. No se quita nada sin tu confirmación.
</details>

<details>
<summary><b>¿Por qué no puedo elegir Publisher con Office LTSC 2024?</b></summary>
<br>
Microsoft retiró Publisher y lo dejó fuera de Office LTSC 2024. Al elegir 2024, la versión gráfica pone en gris el cuadro de Publisher y la de consola lo marca como no disponible. Sigue disponible para 2021, 2019 y 2016.
</details>

<details>
<summary><b>¿Por qué no se ofrece Office 2013?</b></summary>
<br>
Necesita una versión retirada de la Office Deployment Tool y ya no tiene soporte.
</details>

<details>
<summary><b>Algo salió mal. ¿Dónde reviso?</b></summary>
<br>
Cada paso se guarda en un archivo de registro en tu carpeta temporal. La <a href="docs/troubleshooting.md">guía de solución de problemas</a> (en inglés) explica los errores comunes y cómo resolverlos.
</details>

<br>

## Estructura del proyecto

```text
Microsoft-Office-Installer/
├── install-gui.ps1          Instalador gráfico (WinForms)
├── install-cli.ps1          Instalador de consola (paso a paso, o sin preguntas)
├── index.html               Página del proyecto en varios idiomas (GitHub Pages)
├── assets/                  Logos de Office y de las aplicaciones, iconos de contacto y de requisitos, capturas, imagen para compartir, favicon
├── tests/                   Pruebas del archivo de configuración y del modo sin preguntas, en el CI
├── docs/                    Arquitectura, registros de decisiones (ADR), solución de problemas
├── .github/                 Plantillas de issues y pull requests, flujos de CI
├── CHANGELOG.md             Historial de versiones
├── CONTRIBUTING.md          Cómo contribuir
├── SECURITY.md              Cómo reportar vulnerabilidades
├── CODE_OF_CONDUCT.md       Normas de la comunidad
├── LICENSE                  Licencia MIT
└── README.md                Este archivo en inglés (README.es.md, README.fr.md y README.de.md en español, francés y alemán)
```

<br>

## Contacto

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Versión 2.4.2 &nbsp;·&nbsp; Licencia MIT</sub><br>
  <sub>Iconos de las aplicaciones de <a href="https://icons8.com">Icons8</a>. Microsoft Office y los nombres y logos de sus aplicaciones son marcas registradas de Microsoft.</sub>
</div>
