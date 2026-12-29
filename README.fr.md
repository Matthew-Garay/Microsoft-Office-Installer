<div align="center">

<img src="assets/logos/office.png" alt="Logo Office" width="88" height="88">

# Microsoft Office Installer

**Installez Office 2024, 2021, 2019 ou 2016 sur Windows directement depuis les serveurs de Microsoft, avec une seule commande PowerShell, dans une fenêtre ou dans la console.
**

<br>

[English](README.md) &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; **Français** &nbsp;·&nbsp; [Deutsch](README.de.md) &nbsp;·&nbsp; [中文](README.zh.md) &nbsp;·&nbsp; [العربية](README.ar.md) &nbsp;·&nbsp; [हिन्दी](README.hi.md)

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
  <a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="Page du projet" width="900"></a><br>
  <sub><b>Page du projet</b> · copiez la commande d'installation</sub>
</p>

<table>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="Édition graphique" width="480"></picture><br><sub><b>Édition graphique</b> · version, langue et applications dans une fenêtre</sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="Édition console" width="480"><br><sub><b>Édition console</b> · étape par étape dans PowerShell</sub></td>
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

<table>
  <tr>
    <td width="33%" valign="top"><a href="#option-1--une-seule-commande-recommandée
"><b>1 · Une seule commande</b></a><br><sub>Pour la plupart des gens. Collez une ligne dans PowerShell et choisissez tout dans une fenêtre.</sub></td>
    <td width="33%" valign="top"><a href="#option-2--utiliser-une-copie-locale
"><b>2 · Copie locale</b></a><br><sub>Lisez le script avant de le lancer.</sub></td>
    <td width="33%" valign="top"><a href="#option-3--sans-questions-pour-les-techniciens
"><b>3 · Sans questions</b></a><br><sub>Pour les techniciens : version, langue et applications dans la commande, sans invite.</sub></td>
  </tr>
</table>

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

L'édition console peut recevoir la version, la langue et les applications dans la commande et installer sans rien demander.

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language fr-FR -Apps Word,Excel,PowerPoint
```

Pour les outils de déploiement qui lisent le code de sortie (0 = installé, 1 = échec ou arrêt), terminez la commande par `; exit $LASTEXITCODE` :

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language fr-FR -Apps All -Force -Silent; exit $LASTEXITCODE"
```

## Configuration requise

<table>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/windows.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Windows 10 ou 11</b><br><sub>32 ou 64 bits.</sub><br><sub>Vérifiez avec <code>winver</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/powershell.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>PowerShell 5.1 ou ultérieur</b><br><sub>Inclus dans Windows 10 et 11.</sub><br><sub>Vérifiez avec <code>$PSVersionTable.PSVersion</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/admin.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Droits administrateur</b><br><sub>Le titre de la fenêtre PowerShell commence par <i>Administrateur :</i>.</sub><br><sub>Office est installé pour tous les utilisateurs du PC.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/disk.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>4 Go libres sur le lecteur système</b><br><sub>Généralement <code>C:</code>. Vérifié avant tout téléchargement.</sub><br><sub>Vérifiez avec <code>Get-PSDrive C</code>.</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="56"><img src="assets/requirements/network.svg" alt="" width="40" height="40"></td>
    <td valign="top"><b>Connexion Internet</b><br><sub>Office est téléchargé depuis les serveurs de Microsoft.</sub></td>
  </tr>
</table>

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

<details>
<summary><b>Est-ce que cela active Office ?</b></summary>

Non. Activez-le ensuite avec votre propre clé de produit ou licence.

</details>

<details>
<summary><b>Pourquoi les droits administrateur sont-ils nécessaires ?</b></summary>

Windows n'installe Office pour tous les utilisateurs que si l'installateur s'exécute avec les droits administrateur.

</details>

<details>
<summary><b>Office est déjà installé. Que se passe-t-il ?</b></summary>

L'installateur demande d'abord. Si vous acceptez, il ferme Office et supprime la version actuelle. Rien n'est supprimé sans votre confirmation.

</details>

<details>
<summary><b>Pourquoi Publisher manque-t-il pour 2024 ?</b></summary>

Microsoft a retiré Publisher d'Office LTSC 2024. Il reste disponible pour 2021, 2019 et 2016.

</details>

<details>
<summary><b>Quelles versions sont encore prises en charge ?</b></summary>

La [page de fin de support de Microsoft](https://learn.microsoft.com/en-us/microsoft-365-apps/end-of-support/resources) indique Office LTSC 2021 jusqu'au 13 octobre 2026, et Office 2019 et 2016 jusqu'au 14 octobre 2025. Office LTSC 2024 a une date de fin du support principal au 10/10/2029 06:59:59 PT, selon sa [page du cycle de vie](https://learn.microsoft.com/en-us/lifecycle/products/office-ltsc-2024).

**Rappel :** relisez les informations sur Office 2024 de ce document avant octobre 2029.

</details>

<details>
<summary><b>Où est le hash de vérification ?</b></summary>

**EN ATTENTE.** Le SHA-256 des scripts n'est pas encore publié. D'ici là, lisez le script avant de l'exécuter (Option 2).

</details>

<details>
<summary><b>Un problème est survenu ?</b></summary>

Chaque étape est journalisée dans le dossier temporaire. Consultez le [guide de dépannage](docs/troubleshooting.md).

</details>

## Contact

<div align="center">

<a href="https://matthew-garay.github.io/Microsoft-Office-Installer/" title="Page du projet"><img src="assets/contact/web.svg" alt="Page du projet" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>

<br>

---

<sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.3 &nbsp;·&nbsp; Licence MIT</sub><br>
<sub>Icônes par <a href="https://icons8.com">Icons8</a>. Microsoft Office et ses noms d'application sont des marques de Microsoft.</sub>

</div>
