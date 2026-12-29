<div align="center">

<img src="assets/logos/office.png" alt="Logo Office" width="88" height="88">

# Microsoft Office Installer

**Installez Microsoft Office sur Windows avec une seule commande PowerShell.**

![Windows 10 | 11](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4?logo=windows&logoColor=white)
![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)
![Licence MIT](https://img.shields.io/badge/License-MIT-green)

<br>

[English](README.md) &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; [हिन्दी](README.hi.md) &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; **Français** &nbsp;·&nbsp; [Deutsch](README.de.md)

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
    <td colspan="2" align="center"><a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="Page du projet" width="780"></a></td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="Version graphique" width="380"></picture><br><sub><b>Graphique</b></sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="Version console" width="380"><br><sub><b>Console</b></sub></td>
  </tr>
</table>

</div>

<br>

## Démarrage rapide

> [!IMPORTANT]
> Ouvrez PowerShell **en tant qu'administrateur** (Démarrer → PowerShell → *Exécuter en tant qu'administrateur*).

### Graphique · recommandé

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

### Console

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### Sans questions · pour techniciens

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language en-US -Apps Word,Excel,PowerPoint
```

### Copie locale

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
cd Microsoft-Office-Installer
.\install-gui.ps1
```

> [!TIP]
> Si Windows bloque les scripts, exécutez une fois : `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass`

## Options

| Option | Valeurs |
|:--|:--|
| `-Version` | `2024` · `2021` · `2019` · `2016` |
| `-Language` | `en-US` · `es-ES` · `fr-FR` · `de-DE` · `pt-BR` · `it-IT` · `nl-NL` · `pl-PL` · `ru-RU` · `ja-JP` |
| `-Apps` | `All`, ou `Word` · `Excel` · `PowerPoint` · `Outlook` · `Access` · `Publisher` · `OneNote` · `SkypeForBusiness` · `Project` · `Visio` |
| `-Force` | Ferme Office et supprime l'Office installé. Sans lui, rien ne change. |
| `-Silent` | Masque la fenêtre d'installation d'Office. |

> [!NOTE]
> `-Version`, `-Language` et `-Apps` sont obligatoires. Tout est vérifié avant toute modification. Publisher n'est pas disponible pour 2024. Pour les outils de déploiement, ajoutez `; exit $LASTEXITCODE` à la fin de la commande (0 = installé, 1 = échec ou arrêt).

## Configuration requise

| | Exigence | Détails |
|:-:|:--|:--|
| <img src="assets/requirements/windows.svg" alt="" width="28" height="28"> | **Windows 10 ou 11** | 32 ou 64 bits |
| <img src="assets/requirements/powershell.svg" alt="" width="28" height="28"> | **PowerShell 5.1+** | Inclus dans Windows |
| <img src="assets/requirements/admin.svg" alt="" width="28" height="28"> | **Administrateur** | Office est installé pour tous les utilisateurs du PC |
| <img src="assets/requirements/disk.svg" alt="" width="28" height="28"> | **4 Go libres** | Sur le lecteur système (en général C:) |
| <img src="assets/requirements/network.svg" alt="" width="28" height="28"> | **Internet** | Office est téléchargé depuis les serveurs de Microsoft |

## Questions fréquentes

<details>
<summary><b>Est-ce que cela active Office ?</b></summary>

Non. Activez-le ensuite avec votre clé de produit ou votre licence.

</details>

<details>
<summary><b>Pourquoi les droits administrateur sont-ils nécessaires ?</b></summary>

Windows n'installe Office pour tous les utilisateurs que si la commande est exécutée avec les droits administrateur.

</details>

<details>
<summary><b>Office est déjà installé. Que se passe-t-il ?</b></summary>

L'installateur demande d'abord. Si vous acceptez, il ferme Office et supprime la version actuelle. Rien n'est supprimé sans votre confirmation.

</details>

<details>
<summary><b>Pourquoi Publisher manque-t-il pour 2024 ?</b></summary>

Microsoft l'a retiré d'Office LTSC 2024. Il reste disponible pour 2021, 2019 et 2016.

</details>

<details>
<summary><b>Un problème ?</b></summary>

Chaque étape est journalisée dans le dossier temporaire. Consultez le [guide de dépannage](docs/troubleshooting.md).

</details>

## Structure du projet

```text
Microsoft-Office-Installer/
├── install-gui.ps1                  # version graphique
├── install-cli.ps1                  # version console
├── index.html                       # page du projet (GitHub Pages)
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

## Contact

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.3 &nbsp;·&nbsp; Licence MIT</sub><br>
  <sub>Icônes par <a href="https://icons8.com">Icons8</a>. Microsoft Office et ses noms d'application sont des marques de Microsoft.</sub>
</div>
