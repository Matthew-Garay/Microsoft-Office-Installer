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

<table>
  <tr>
    <td colspan="2" align="center"><a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="La página del proyecto con el comando de instalación listo para copiar" width="780"></a><br><sub><b>Página del proyecto</b> · copia el comando, en cuatro idiomas</sub></td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="La versión gráfica: versión, idioma y aplicaciones en una sola ventana" width="380"></picture><br><sub><b>Versión gráfica</b> · versión, idioma y aplicaciones en una ventana</sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="La versión de consola preguntando qué aplicaciones instalar" width="380"><br><sub><b>Versión de consola</b> · paso a paso en PowerShell</sub></td>
  </tr>
</table>

<br>

## Cómo se instala

<table>
  <tr>
    <td width="33%" valign="top"><a href="#opción-1--un-solo-comando-recomendada"><b>1 · Un solo comando</b></a><br><sub>Para la mayoría. Pegas una línea en PowerShell y eliges todo en una ventana.</sub></td>
    <td width="33%" valign="top"><a href="#opción-2--usar-una-copia-local"><b>2 · Copia local</b></a><br><sub>Lee el script antes de ejecutarlo.</sub></td>
    <td width="33%" valign="top"><a href="#opción-3--sin-preguntas-para-técnicos"><b>3 · Sin preguntas</b></a><br><sub>Para técnicos: versión, idioma y aplicaciones en el comando, sin preguntas.</sub></td>
  </tr>
</table>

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

La versión de consola puede recibir la versión, el idioma y las aplicaciones en el comando e instalar sin preguntar nada:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language es-ES -Apps Word,Excel,PowerPoint
```

<table>
  <tr>
    <th align="left" width="130">Opción</th>
    <th align="left">Valores</th>
  </tr>
  <tr>
    <td><code>-Version</code></td>
    <td><code>2024</code>, <code>2021</code>, <code>2019</code> o <code>2016</code></td>
  </tr>
  <tr>
    <td><code>-Language</code></td>
    <td><code>en-US</code>, <code>es-ES</code>, <code>fr-FR</code>, <code>de-DE</code>, <code>pt-BR</code>, <code>it-IT</code>, <code>nl-NL</code>, <code>pl-PL</code>, <code>ru-RU</code> o <code>ja-JP</code></td>
  </tr>
  <tr>
    <td><code>-Apps</code></td>
    <td><code>All</code>, o cualquiera de <code>Word</code>, <code>Excel</code>, <code>PowerPoint</code>, <code>Outlook</code>, <code>Access</code>, <code>Publisher</code>, <code>OneNote</code>, <code>SkypeForBusiness</code>, <code>Project</code>, <code>Visio</code> (Publisher no está disponible con 2024)</td>
  </tr>
  <tr>
    <td><code>-Force</code></td>
    <td>Cierra los programas de Office abiertos y quita el Office instalado. Sin esta opción, el instalador se detiene y no cambia nada.</td>
  </tr>
  <tr>
    <td><code>-Silent</code></td>
    <td>Oculta la ventana de instalación de Office.</td>
  </tr>
</table>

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
    <th></th>
    <th align="left">Requisito</th>
    <th align="left">Detalle</th>
    <th align="left">Cómo comprobarlo</th>
  </tr>
  <tr>
    <td align="center" width="56"><img src="assets/requirements/windows.svg" alt="" width="32" height="32"></td>
    <td><b>Windows 10 u 11</b></td>
    <td>32 o 64 bits. Si ya hay un Office de 32 bits instalado, el nuevo también será de 32 bits.</td>
    <td><code>winver</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/powershell.svg" alt="" width="32" height="32"></td>
    <td><b>PowerShell 5.1 o posterior</b></td>
    <td>Viene incluido en Windows 10 y 11.</td>
    <td><code>$PSVersionTable.PSVersion</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/admin.svg" alt="" width="32" height="32"></td>
    <td><b>Permisos de administrador</b></td>
    <td>Office se instala para todos los usuarios del PC.</td>
    <td>El título de PowerShell empieza con <i>Administrador:</i></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/disk.svg" alt="" width="32" height="32"></td>
    <td><b>4 GB libres</b></td>
    <td>En la unidad del sistema, normalmente C:. Se revisa antes de descargar nada.</td>
    <td><code>Get-PSDrive C</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/network.svg" alt="" width="32" height="32"></td>
    <td><b>Conexión a Internet</b></td>
    <td>Office se descarga directo de los servidores de Microsoft.</td>
    <td>Abre microsoft.com en el navegador</td>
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

<table>
  <tr>
    <th colspan="2" align="left">Instaladores</th>
  </tr>
  <tr>
    <td width="300"><a href="install-gui.ps1"><code>install-gui.ps1</code></a></td>
    <td>Versión gráfica: una ventana con la versión, el idioma y las aplicaciones</td>
  </tr>
  <tr>
    <td><a href="install-cli.ps1"><code>install-cli.ps1</code></a></td>
    <td>Versión de consola: paso a paso, o sin preguntas</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Página del proyecto</th>
  </tr>
  <tr>
    <td><a href="index.html"><code>index.html</code></a></td>
    <td>La <a href="https://matthew-garay.github.io/Microsoft-Office-Installer/">página del proyecto</a> en GitHub Pages, en inglés, español, francés y alemán</td>
  </tr>
  <tr>
    <td><a href="assets"><code>assets/</code></a></td>
    <td>Logos de Office y de las aplicaciones, capturas, iconos de contacto y de requisitos, imagen para compartir, favicon</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Pruebas y CI</th>
  </tr>
  <tr>
    <td><a href="tests/config-xml.Tests.ps1"><code>tests/config-xml.Tests.ps1</code></a></td>
    <td>Revisa el archivo de configuración que las dos versiones envían a la instalación de Office</td>
  </tr>
  <tr>
    <td><a href="tests/cli-unattended.Tests.ps1"><code>tests/cli-unattended.Tests.ps1</code></a></td>
    <td>Revisa las opciones del modo sin preguntas</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/lint.yml"><code>.github/workflows/lint.yml</code></a></td>
    <td>En cada cambio: PSScriptAnalyzer, revisión de sintaxis y las dos pruebas</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/docs.yml"><code>.github/workflows/docs.yml</code></a></td>
    <td>Estilo del Markdown y enlaces rotos</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/odt-check.yml"><code>.github/workflows/odt-check.yml</code></a></td>
    <td>Cada lunes: comprueba que la descarga de la Office Deployment Tool de Microsoft siga funcionando</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Documentación</th>
  </tr>
  <tr>
    <td><a href="README.md"><code>README.md</code></a></td>
    <td>Esta guía en inglés; también en <a href="README.es.md">español</a>, <a href="README.fr.md">francés</a> y <a href="README.de.md">alemán</a></td>
  </tr>
  <tr>
    <td><a href="docs/architecture.md"><code>docs/architecture.md</code></a></td>
    <td>Cómo están hechos los scripts y dónde quedan los registros (en inglés)</td>
  </tr>
  <tr>
    <td><a href="docs/troubleshooting.md"><code>docs/troubleshooting.md</code></a></td>
    <td>Errores comunes y cómo resolverlos (en inglés)</td>
  </tr>
  <tr>
    <td><a href="docs/adr"><code>docs/adr/</code></a></td>
    <td>Las decisiones de diseño del proyecto (en inglés)</td>
  </tr>
  <tr>
    <td><a href="CHANGELOG.md"><code>CHANGELOG.md</code></a></td>
    <td>Qué cambió en cada versión</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Comunidad</th>
  </tr>
  <tr>
    <td><a href="CONTRIBUTING.md"><code>CONTRIBUTING.md</code></a></td>
    <td>Cómo contribuir</td>
  </tr>
  <tr>
    <td><a href="SECURITY.md"><code>SECURITY.md</code></a></td>
    <td>Cómo reportar una vulnerabilidad</td>
  </tr>
  <tr>
    <td><a href="CODE_OF_CONDUCT.md"><code>CODE_OF_CONDUCT.md</code></a></td>
    <td>Normas de la comunidad</td>
  </tr>
  <tr>
    <td><a href=".github/ISSUE_TEMPLATE"><code>.github/ISSUE_TEMPLATE/</code></a></td>
    <td>Formularios para reportar errores y pedir funciones</td>
  </tr>
  <tr>
    <td><a href="LICENSE"><code>LICENSE</code></a></td>
    <td>Licencia MIT</td>
  </tr>
</table>

<br>

## Contacto

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Versión 2.4.3 &nbsp;·&nbsp; Licencia MIT</sub><br>
  <sub>Iconos de las aplicaciones de <a href="https://icons8.com">Icons8</a>. Microsoft Office y los nombres y logos de sus aplicaciones son marcas registradas de Microsoft.</sub>
</div>
