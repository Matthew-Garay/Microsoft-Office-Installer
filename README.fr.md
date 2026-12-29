<div align="center">

<img src="assets/logos/office.png" alt="Logo Office" width="88" height="88">

# Microsoft Office Installer

**Installez Microsoft Office sur Windows avec une seule commande PowerShell.**

![Windows 10 | 11](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4?logo=windows&logoColor=white)
![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)
![Licence MIT](https://img.shields.io/badge/License-MIT-green)

<br>

[English](README.md) &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; **Français** &nbsp;·&nbsp; [Deutsch](README.de.md) &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; [العربية](README.ar.md) &nbsp;·&nbsp; [हिन्दी](README.hi.md)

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

## Métadonnées et SEO

- **Titre :** Microsoft Office Installer
- **Description :** Installez Office 2024, 2021, 2019 ou 2016 sur Windows directement depuis les serveurs de Microsoft, avec une seule commande PowerShell, dans une fenêtre ou dans la console.
- **URL canonique :** `https://matthew-garay.github.io/Microsoft-Office-Installer/` (`<link rel="canonical">` dans `index.html`).
- **Limite :** les métadonnées de la page du projet sont uniquement en anglais. Le projet n'a pas d'URL par langue : les moteurs de recherche indexent donc une seule version. Les autres langues sont accessibles via le menu de langue de la page.
- **Pour passer à une vraie i18n :** créer une route par langue (par exemple `/fr/` ou `/ar/`), ajouter `<link rel="alternate" hreflang="…">` sur chaque route vers toutes les autres, et donner à chaque route sa propre URL canonique.

## Description du projet

Microsoft Office Installer télécharge Office avec l'outil officiel de déploiement de Microsoft (Office Deployment Tool) et l'installe sous Windows avec une seule commande PowerShell. Il propose une édition graphique, une édition console et un mode sans questions pour les techniciens. Il installe Office uniquement ; il ne l'active pas.

## Installation

<br>

> [!IMPORTANT]
> Lancez PowerShell **en tant qu'administrateur**. Les scripts s'arrêtent sans droits d'administrateur.

### Option 1 · Une seule commande (recommandée)

#### 1. Ouvrez PowerShell en administrateur

Ouvrez le **menu Démarrer**, cherchez **PowerShell**, faites un clic droit et choisissez **Exécuter en tant qu'administrateur**.

#### 2. Autorisez les scripts (la première fois)

Seulement si Windows bloque les scripts :

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

#### 3. Lancez l'édition de votre choix

**Édition graphique · recommandée**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-gui.ps1 | iex
```

**Édition console**

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1 | iex
```

### Option 2 · Utiliser une copie locale

Choisissez cette option si vous voulez lire le script avant de le lancer.

**1.** Téléchargez le dépôt avec **Code → Download ZIP** et décompressez-le, ou clonez-le :

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
```

**2.** Ouvrez PowerShell en administrateur dans le dossier.

**3.** Lancez l'édition de votre choix :

```powershell
.\install-gui.ps1    # édition graphique
.\install-cli.ps1    # édition console
```

### Option 3 · Sans questions (pour les techniciens)

L'édition console peut recevoir la version, la langue et les applications dans la commande et installer sans rien demander. Les valeurs sont expliquées dans [Options](#options).

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language fr-FR -Apps Word,Excel,PowerPoint
```

Pour les outils de déploiement qui lisent le code de sortie (0 = installé, 1 = échec ou arrêt), terminez la commande par `; exit $LASTEXITCODE` :

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language fr-FR -Apps All -Force -Silent; exit $LASTEXITCODE"
```

> [!NOTE]
> L'outil installe seulement Office. Il ne l'active pas. Activez ensuite Office avec votre propre clé de produit ou licence.

## Options

### `-Version` · obligatoire

- Valeurs : `2024` · `2021` · `2019` · `2016`
- La version d'Office à installer.

### `-Language` · obligatoire

- Valeurs : `en-US` · `es-ES` · `fr-FR` · `de-DE` · `pt-BR` · `it-IT` · `nl-NL` · `pl-PL` · `ru-RU` · `ja-JP`
- La langue de l'installation d'Office.

### `-Apps` · obligatoire

- `All`, ou au choix : `Word` · `Excel` · `PowerPoint` · `Outlook` · `Access` · `Publisher` · `OneNote` · `SkypeForBusiness` · `Project` · `Visio`
- Publisher n'est pas disponible avec 2024.

### `-Force` · facultatif

- Ferme les programmes Office ouverts et supprime l'Office installé.
- Sans cette option, l'installateur s'arrête et ne change rien.

### `-Silent` · facultatif

- Masque la fenêtre d'installation d'Office.

> [!NOTE]
> Les trois options obligatoires sont vérifiées avant tout changement. Une valeur incorrecte arrête l'installateur et affiche les valeurs valides. Avec une copie locale, utilisez `.\install-cli.ps1 -Version 2024 ...`.

## Configuration requise

### Windows 10 ou 11

- 32 ou 64 bits.
- Vérifiez avec `winver`.

### PowerShell 5.1 ou ultérieur

- Inclus dans Windows 10 et 11.
- Vérifiez avec `$PSVersionTable.PSVersion`.

### Droits administrateur

- Le titre de la fenêtre PowerShell commence par *Administrateur :*.
- Office est installé pour tous les utilisateurs du PC.

### 4 Go libres sur le lecteur système

- Généralement `C:`. Vérifié avant tout téléchargement.
- Vérifiez avec `Get-PSDrive C`.

### Connexion Internet

- Office est téléchargé depuis les serveurs de Microsoft.

### Test avec lecteur d'écran (page du projet)

- Un clic sur **Copier** sur la page du projet annonce « Copié » via une zone `aria-live`.
- Statut : **EN ATTENTE**. Le test avec un lecteur d'écran (NVDA ou Narrateur) n'est pas encore enregistré.

## Structure du projet

```text
Microsoft-Office-Installer/
├── install-gui.ps1 · install-cli.ps1   installateurs : graphique et console
├── index.html                          page du projet (GitHub Pages)
├── README*.md                          documentation en 7 langues
├── assets/                             logos, captures, icônes, drapeaux
├── docs/                               architecture, dépannage, décisions (ADR)
├── tests/                              tests de configuration
└── .github/                            modèles et workflows CI
```

Fichiers à la racine : `CHANGELOG.md` · `CONTRIBUTING.md` · `CODE_OF_CONDUCT.md` · `SECURITY.md` · `LICENSE` · `.gitignore` · `.markdownlint.jsonc`

## Questions fréquentes

**Est-ce que cela active Office ?**
Non. Activez-le ensuite avec votre propre clé de produit ou licence.

**Pourquoi les droits administrateur sont-ils nécessaires ?**
Windows n'installe Office pour tous les utilisateurs que si l'installateur s'exécute avec les droits administrateur.

**Office est déjà installé. Que se passe-t-il ?**
L'installateur demande d'abord. Si vous acceptez, il ferme Office et supprime la version actuelle. Rien n'est supprimé sans votre confirmation.

**Pourquoi Publisher manque-t-il pour 2024 ?**
Microsoft a retiré Publisher d'Office LTSC 2024. Il reste disponible pour 2021, 2019 et 2016.

**Quelles versions sont encore prises en charge ?**
La [page de fin de support de Microsoft](https://learn.microsoft.com/en-us/microsoft-365-apps/end-of-support/resources) indique Office LTSC 2021 jusqu'au 13 octobre 2026, et Office 2019 et 2016 jusqu'au 14 octobre 2025. Office LTSC 2024 a une date de fin du support principal au 10/10/2029 06:59:59 PT, selon sa [page du cycle de vie](https://learn.microsoft.com/en-us/lifecycle/products/office-ltsc-2024).

**Rappel :** relisez les informations sur Office 2024 de ce document avant octobre 2029.

**Où est le hash de vérification ?**
**EN ATTENTE.** Le SHA-256 des scripts n'est pas encore publié. D'ici là, lisez le script avant de l'exécuter (Option 2).

**Un problème est survenu ?**
Chaque étape est journalisée dans le dossier temporaire. Consultez le [guide de dépannage](docs/troubleshooting.md).

## Contact

<div align="center">

**[Page du projet](https://matthew-garay.github.io/Microsoft-Office-Installer/)** &nbsp;·&nbsp; [GitHub](https://github.com/Matthew-Garay) &nbsp;·&nbsp; [LinkedIn](https://www.linkedin.com/in/matthewgarayperez/) &nbsp;·&nbsp; [Gmail](mailto:1911.garay.perez@gmail.com)

<br>

---

<sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.3 &nbsp;·&nbsp; Licence MIT</sub><br>
<sub>Icônes par <a href="https://icons8.com">Icons8</a>. Microsoft Office et ses noms d'application sont des marques de Microsoft.</sub>

</div>
