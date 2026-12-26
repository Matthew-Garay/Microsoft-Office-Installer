<div align="center">

<img src="assets/logos/office.png" alt="Logo Office" width="88" height="88">

# Microsoft Office Installer

**Téléchargez et installez Microsoft Office sur Windows avec une seule commande PowerShell.**

Office LTSC 2024, 2021, 2019 et 2016 &nbsp;·&nbsp; Éditions graphique et console &nbsp;·&nbsp; Aucune dépendance externe

[English](README.md) &nbsp;·&nbsp; [Español](README.es.md) &nbsp;·&nbsp; **Français** &nbsp;·&nbsp; [Deutsch](README.de.md)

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
<img src="assets/screenshots/gui-light.png" alt="L'édition graphique : version, langue et applications dans une seule fenêtre" width="760">
</picture>
</p>

<br>

## Installation

> [!IMPORTANT]
> Lancez PowerShell **en tant qu'administrateur**. Les scripts s'arrêtent sans droits d'administrateur.

### Option 1 · Une seule commande (recommandée)

**1.** Ouvrez le **menu Démarrer**, cherchez **PowerShell**, faites un clic droit et choisissez **Exécuter en tant qu'administrateur**.

**2.** La première fois seulement, et seulement si Windows bloque les scripts :

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

**3.** Lancez l'édition de votre choix.

**Édition graphique** · recommandée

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

L'édition console peut recevoir la version, la langue et les applications dans la commande et installer sans rien demander :

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language fr-FR -Apps Word,Excel,PowerPoint
```

| Option | Valeurs |
| --- | --- |
| `-Version` | `2024`, `2021`, `2019` ou `2016` |
| `-Language` | `en-US`, `es-ES`, `fr-FR`, `de-DE`, `pt-BR`, `it-IT`, `nl-NL`, `pl-PL`, `ru-RU` ou `ja-JP` |
| `-Apps` | `All`, ou au choix `Word`, `Excel`, `PowerPoint`, `Outlook`, `Access`, `Publisher`, `OneNote`, `SkypeForBusiness`, `Project`, `Visio` (Publisher n'est pas disponible avec 2024) |
| `-Force` | Ferme les programmes Office ouverts et supprime l'Office installé. Sans cette option, l'installateur s'arrête et ne change rien. |
| `-Silent` | Masque la fenêtre d'installation d'Office. |

`-Version`, `-Language` et `-Apps` sont toutes les trois obligatoires. Tout est vérifié avant le moindre changement, et une valeur incorrecte arrête l'installation avec un message qui indique les valeurs valides. Avec une copie locale, utilisez `.\install-cli.ps1 -Version 2024 ...`.

Pour les outils de déploiement qui lisent le code de sortie (0 = installé, 1 = échec ou arrêt), terminez la commande par `; exit $LASTEXITCODE` :

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language fr-FR -Apps All -Force -Silent; exit $LASTEXITCODE"
```

> [!NOTE]
> L'outil installe seulement Office. Il ne l'active pas. Activez ensuite Office avec votre propre clé de produit ou licence.

<br>

## Configuration requise

<table>
  <tr>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/windows.svg" alt="" width="48" height="48"><br><b>Windows 10 ou 11</b><br><sub>32 ou 64 bits</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/powershell.svg" alt="" width="48" height="48"><br><b>PowerShell 5.1+</b><br><sub>Inclus dans Windows</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/admin.svg" alt="" width="48" height="48"><br><b>Administrateur</b><br><sub>Office s'installe pour tous les utilisateurs</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/disk.svg" alt="" width="48" height="48"><br><b>4 Go libres</b><br><sub>Sur le lecteur système</sub></td>
    <td align="center" valign="top" width="20%"><img src="assets/requirements/network.svg" alt="" width="48" height="48"><br><b>Internet</b><br><sub>Vers les serveurs de Microsoft</sub></td>
  </tr>
</table>

<br>

## Questions fréquentes

<details>
<summary><b>Est-ce que l'outil active Office ?</b></summary>
<br>
Non. L'installateur installe seulement Office. Activez-le ensuite avec votre propre clé de produit ou licence.
</details>

<details>
<summary><b>Pourquoi faut-il les droits d'administrateur ?</b></summary>
<br>
Office s'installe pour tous les utilisateurs du PC, ce que Windows n'autorise qu'avec les droits d'administrateur. Les scripts s'arrêtent si PowerShell n'est pas lancé en administrateur.
</details>

<details>
<summary><b>Que vérifie-t-il avant d'installer ?</b></summary>
<br>
Windows 10 ou 11, au moins 4 Go libres sur le lecteur système, un redémarrage de Windows en attente, un ancien Office installé avec l'installateur MSI, des programmes Office ouverts et le service Click-to-Run. Rien n'est téléchargé ni modifié tant que la vérification n'est pas réussie.
</details>

<details>
<summary><b>Office est déjà installé. Que se passe-t-il ?</b></summary>
<br>
L'installateur vous prévient et demande avant de faire quoi que ce soit. Si vous acceptez, il ferme les programmes Office ouverts et supprime l'Office Click-to-Run actuel avant d'installer la nouvelle version. Rien n'est supprimé sans votre accord.
</details>

<details>
<summary><b>Pourquoi ne puis-je pas choisir Publisher avec Office LTSC 2024 ?</b></summary>
<br>
Microsoft a retiré Publisher et l'a exclu d'Office LTSC 2024. Quand vous choisissez 2024, l'édition graphique grise la vignette Publisher et l'édition console l'indique comme indisponible. Il reste disponible pour 2021, 2019 et 2016.
</details>

<details>
<summary><b>Pourquoi Office 2013 n'est-il pas proposé ?</b></summary>
<br>
Il nécessite une version retirée de l'Office Deployment Tool et n'est plus pris en charge.
</details>

<details>
<summary><b>Quelque chose n'a pas marché. Où regarder ?</b></summary>
<br>
Chaque étape est enregistrée dans un fichier journal dans votre dossier temporaire. Le <a href="docs/troubleshooting.md">guide de dépannage</a> (en anglais) décrit les erreurs courantes et comment les corriger.
</details>

<br>

## Structure du projet

```text
Microsoft-Office-Installer/
├── install-gui.ps1          Installateur graphique (WinForms)
├── install-cli.ps1          Installateur console (étape par étape, ou sans questions)
├── index.html               Page du projet en plusieurs langues (GitHub Pages)
├── assets/                  Logos d'Office et des applications, icônes de contact et de configuration, captures, image de partage, favicon
├── tests/                   Tests du fichier de configuration et du mode sans questions, lancés par la CI
├── docs/                    Architecture, décisions d'architecture (ADR), dépannage
├── .github/                 Modèles d'issues et de pull requests, workflows de CI
├── CHANGELOG.md             Historique des versions
├── CONTRIBUTING.md          Comment contribuer
├── SECURITY.md              Comment signaler une vulnérabilité
├── CODE_OF_CONDUCT.md       Règles de la communauté
├── LICENSE                  Licence MIT
└── README.md                Ce fichier en anglais (README.es.md, README.fr.md et README.de.md en espagnol, français et allemand)
```

<br>

## Contact

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.1 &nbsp;·&nbsp; Licence MIT</sub><br>
  <sub>Icônes des applications par <a href="https://icons8.com">Icons8</a>. Microsoft Office ainsi que les noms et logos de ses applications sont des marques de Microsoft.</sub>
</div>
