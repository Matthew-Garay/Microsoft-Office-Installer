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

<table>
  <tr>
    <td colspan="2" align="center"><a href="https://matthew-garay.github.io/Microsoft-Office-Installer/"><img src="assets/screenshots/web.png" alt="La page du projet avec la commande d'installation prête à copier" width="780"></a><br><sub><b>Page du projet</b> · copiez la commande, en quatre langues</sub></td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/screenshots/gui-dark.png"><img src="assets/screenshots/gui-light.png" alt="L'édition graphique : version, langue et applications dans une seule fenêtre" width="380"></picture><br><sub><b>Édition graphique</b> · version, langue et applications dans une seule fenêtre</sub></td>
    <td width="50%" align="center" valign="top"><img src="assets/screenshots/cli.png" alt="L'édition console qui demande quelles applications installer" width="380"><br><sub><b>Édition console</b> · pas à pas dans PowerShell</sub></td>
  </tr>
</table>

<br>

## Installation

<table>
  <tr>
    <td width="33%" valign="top"><a href="#option-1--une-seule-commande-recommandée"><b>1 · Une seule commande</b></a><br><sub>Pour la plupart des gens. Collez une ligne dans PowerShell et choisissez tout dans une fenêtre.</sub></td>
    <td width="33%" valign="top"><a href="#option-2--utiliser-une-copie-locale"><b>2 · Copie locale</b></a><br><sub>Lisez le script avant de le lancer.</sub></td>
    <td width="33%" valign="top"><a href="#option-3--sans-questions-pour-les-techniciens"><b>3 · Sans questions</b></a><br><sub>Pour les techniciens : version, langue et applications dans la commande, sans questions.</sub></td>
  </tr>
</table>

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

L'édition console peut recevoir la version, la langue et les applications dans la commande et installer sans rien demander :

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/main/install-cli.ps1))) -Version 2024 -Language fr-FR -Apps Word,Excel,PowerPoint
```

<table>
  <tr>
    <th align="left" width="130">Option</th>
    <th align="left">Valeurs</th>
  </tr>
  <tr>
    <td><code>-Version</code></td>
    <td><code>2024</code>, <code>2021</code>, <code>2019</code> ou <code>2016</code></td>
  </tr>
  <tr>
    <td><code>-Language</code></td>
    <td><code>en-US</code>, <code>es-ES</code>, <code>fr-FR</code>, <code>de-DE</code>, <code>pt-BR</code>, <code>it-IT</code>, <code>nl-NL</code>, <code>pl-PL</code>, <code>ru-RU</code> ou <code>ja-JP</code></td>
  </tr>
  <tr>
    <td><code>-Apps</code></td>
    <td><code>All</code>, ou au choix <code>Word</code>, <code>Excel</code>, <code>PowerPoint</code>, <code>Outlook</code>, <code>Access</code>, <code>Publisher</code>, <code>OneNote</code>, <code>SkypeForBusiness</code>, <code>Project</code>, <code>Visio</code> (Publisher n'est pas disponible avec 2024)</td>
  </tr>
  <tr>
    <td><code>-Force</code></td>
    <td>Ferme les programmes Office ouverts et supprime l'Office installé. Sans cette option, l'installateur s'arrête et ne change rien.</td>
  </tr>
  <tr>
    <td><code>-Silent</code></td>
    <td>Masque la fenêtre d'installation d'Office.</td>
  </tr>
</table>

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
    <th></th>
    <th align="left">Prérequis</th>
    <th align="left">Détails</th>
    <th align="left">Comment vérifier</th>
  </tr>
  <tr>
    <td align="center" width="56"><img src="assets/requirements/windows.svg" alt="" width="32" height="32"></td>
    <td><b>Windows 10 ou 11</b></td>
    <td>En 32 ou 64 bits. Si un Office 32 bits est déjà installé, le nouveau sera aussi en 32 bits.</td>
    <td><code>winver</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/powershell.svg" alt="" width="32" height="32"></td>
    <td><b>PowerShell 5.1 ou plus récent</b></td>
    <td>Inclus dans Windows 10 et 11.</td>
    <td><code>$PSVersionTable.PSVersion</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/admin.svg" alt="" width="32" height="32"></td>
    <td><b>Droits d'administrateur</b></td>
    <td>Office est installé pour tous les utilisateurs du PC.</td>
    <td>Le titre de PowerShell commence par <i>Administrateur :</i></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/disk.svg" alt="" width="32" height="32"></td>
    <td><b>4 Go libres</b></td>
    <td>Sur le lecteur système, en général C:. Vérifié avant tout téléchargement.</td>
    <td><code>Get-PSDrive C</code></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/requirements/network.svg" alt="" width="32" height="32"></td>
    <td><b>Connexion Internet</b></td>
    <td>Office est téléchargé directement depuis les serveurs de Microsoft.</td>
    <td>Ouvrez microsoft.com dans un navigateur</td>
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

<table>
  <tr>
    <th colspan="2" align="left">Installateurs</th>
  </tr>
  <tr>
    <td width="300"><a href="install-gui.ps1"><code>install-gui.ps1</code></a></td>
    <td>Édition graphique : une fenêtre avec la version, la langue et les applications</td>
  </tr>
  <tr>
    <td><a href="install-cli.ps1"><code>install-cli.ps1</code></a></td>
    <td>Édition console : étape par étape, ou sans questions</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Page du projet</th>
  </tr>
  <tr>
    <td><a href="index.html"><code>index.html</code></a></td>
    <td>La <a href="https://matthew-garay.github.io/Microsoft-Office-Installer/">page du projet</a> sur GitHub Pages, en anglais, espagnol, français et allemand</td>
  </tr>
  <tr>
    <td><a href="assets"><code>assets/</code></a></td>
    <td>Logos d'Office et des applications, captures, icônes de contact et de configuration, image de partage, favicon</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Tests et CI</th>
  </tr>
  <tr>
    <td><a href="tests/config-xml.Tests.ps1"><code>tests/config-xml.Tests.ps1</code></a></td>
    <td>Vérifie le fichier de configuration que les deux éditions envoient à l'installation d'Office</td>
  </tr>
  <tr>
    <td><a href="tests/cli-unattended.Tests.ps1"><code>tests/cli-unattended.Tests.ps1</code></a></td>
    <td>Vérifie les options du mode sans questions</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/lint.yml"><code>.github/workflows/lint.yml</code></a></td>
    <td>À chaque modification : PSScriptAnalyzer, vérification de la syntaxe et les deux tests</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/docs.yml"><code>.github/workflows/docs.yml</code></a></td>
    <td>Style du Markdown et liens cassés</td>
  </tr>
  <tr>
    <td><a href=".github/workflows/odt-check.yml"><code>.github/workflows/odt-check.yml</code></a></td>
    <td>Chaque lundi : vérifie que le téléchargement de l'Office Deployment Tool de Microsoft fonctionne toujours</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Documentation</th>
  </tr>
  <tr>
    <td><a href="README.md"><code>README.md</code></a></td>
    <td>Ce guide en anglais ; aussi en <a href="README.es.md">espagnol</a>, <a href="README.fr.md">français</a> et <a href="README.de.md">allemand</a></td>
  </tr>
  <tr>
    <td><a href="docs/architecture.md"><code>docs/architecture.md</code></a></td>
    <td>Comment les scripts sont construits et où se trouvent les journaux (en anglais)</td>
  </tr>
  <tr>
    <td><a href="docs/troubleshooting.md"><code>docs/troubleshooting.md</code></a></td>
    <td>Erreurs courantes et comment les corriger (en anglais)</td>
  </tr>
  <tr>
    <td><a href="docs/adr"><code>docs/adr/</code></a></td>
    <td>Les décisions de conception du projet (en anglais)</td>
  </tr>
  <tr>
    <td><a href="CHANGELOG.md"><code>CHANGELOG.md</code></a></td>
    <td>Ce qui a changé dans chaque version</td>
  </tr>
  <tr>
    <th colspan="2" align="left">Communauté</th>
  </tr>
  <tr>
    <td><a href="CONTRIBUTING.md"><code>CONTRIBUTING.md</code></a></td>
    <td>Comment contribuer</td>
  </tr>
  <tr>
    <td><a href="SECURITY.md"><code>SECURITY.md</code></a></td>
    <td>Comment signaler une vulnérabilité</td>
  </tr>
  <tr>
    <td><a href="CODE_OF_CONDUCT.md"><code>CODE_OF_CONDUCT.md</code></a></td>
    <td>Règles de la communauté</td>
  </tr>
  <tr>
    <td><a href=".github/ISSUE_TEMPLATE"><code>.github/ISSUE_TEMPLATE/</code></a></td>
    <td>Formulaires pour signaler un bug ou proposer une fonction</td>
  </tr>
  <tr>
    <td><a href="LICENSE"><code>LICENSE</code></a></td>
    <td>Licence MIT</td>
  </tr>
</table>

<br>

## Contact

<div align="center">

<a href="mailto:1911.garay.perez@gmail.com" title="Gmail"><img src="assets/contact/gmail.svg" alt="Gmail" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://github.com/Matthew-Garay" title="GitHub"><img src="assets/contact/github.svg" alt="GitHub" width="52" height="52"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://www.linkedin.com/in/matthewgarayperez/" title="LinkedIn"><img src="assets/contact/linkedin.svg" alt="LinkedIn" width="52" height="52"></a>

</div>

<br>

---

<div align="center">
  <sub><b>Microsoft Office Installer</b> &nbsp;·&nbsp; Version 2.4.3 &nbsp;·&nbsp; Licence MIT</sub><br>
  <sub>Icônes des applications par <a href="https://icons8.com">Icons8</a>. Microsoft Office ainsi que les noms et logos de ses applications sont des marques de Microsoft.</sub>
</div>
