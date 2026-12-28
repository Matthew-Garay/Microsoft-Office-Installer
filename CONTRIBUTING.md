<div align="center">

<img src="assets/logos/office.png" alt="Office logo" width="64" height="64">

# Contributing

**Thanks for helping. Please read this before opening a pull request.**

[Ground rules](#ground-rules) &nbsp;·&nbsp; [Setup](#setup) &nbsp;·&nbsp; [Workflow](#workflow) &nbsp;·&nbsp; [Code guidelines](#code-guidelines) &nbsp;·&nbsp; [Checks](#checks-before-a-pr) &nbsp;·&nbsp; [Releases](#releases)

</div>

<br>

## Ground Rules

> [!CAUTION]
> This project installs Office through Microsoft's official tool. **Pull requests that add activation, cracks, key generators or unofficial download sources will be closed.**

| Topic | Where it goes |
|-------|---------------|
| Behavior | Follow the [Code of Conduct](CODE_OF_CONDUCT.md) |
| Security problems | Report them privately as described in [SECURITY.md](SECURITY.md), not in a public issue |
| Bugs and ideas | Open an [issue](https://github.com/Matthew-Garay/Microsoft-Office-Installer/issues/new/choose) with the template |

## Setup

You need Windows 10 or 11 and Windows PowerShell 5.1. [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) is optional, for linting.

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
cd Microsoft-Office-Installer
Install-Module PSScriptAnalyzer -Scope CurrentUser   # optional, for linting
Invoke-ScriptAnalyzer -Path . -Recurse
.\tests\config-xml.Tests.ps1        # configuration file both editions write
.\tests\cli-unattended.Tests.ps1    # unattended options of the console edition
```

The tests only build files and check them; they install nothing. CI runs them on every push.

> [!WARNING]
> Test in a **virtual machine or a disposable Windows install**. The scripts really install Office.

## Workflow

| Step | What to do |
|:----:|------------|
| **1** | Open an issue for anything bigger than a typo |
| **2** | Fork and create a branch: `feat/short-name`, `fix/short-name` or `docs/short-name` |
| **3** | Make focused changes |
| **4** | Run the [checks](#checks-before-a-pr) |
| **5** | Open a pull request using the template |

## Code Guidelines

- **The console and graphical editions share logic.** If you change the catalog (`$versions`, `$languages`, and the app list: `$appCatalog` in the console edition, `$apps` in the graphical one), the ODT download or the XML generation, change **both** scripts.
- Keep the `& { ... }` wrapper and use `return`, never `exit`.
- Keep `$ErrorActionPreference = 'Stop'` and clean up temp files in `finally`.
- Do not add dependencies or download anything except the signed ODT from Microsoft.
- Do not weaken the signature check.
- Log useful events with `Write-Log`.
- Keep user-facing text in English; `index.html` carries the translations.

## Checks Before a PR

- [ ] `Invoke-ScriptAnalyzer -Path . -Recurse` shows no new errors
- [ ] Ran the console and graphical editions on Windows (VM) with at least one version and language
- [ ] Tested both launch modes: local file and `irm | iex` (use your fork's raw URL)
- [ ] Updated README, docs and `CHANGELOG.md` if behavior changed
- [ ] Made the same README change in `README.es.md`, `README.fr.md` and `README.de.md` (or noted in the PR that a translation is needed)
- [ ] If you changed a version or product ID, verified it against Microsoft's ODT product list

## Commit Messages

Use [Conventional Commits](https://www.conventionalcommits.org/):

| Prefix | Use it for |
|--------|------------|
| `feat:` | A new feature |
| `fix:` | A bug fix |
| `docs:` | Documentation only |
| `refactor:` | Code changes that keep the same behavior |
| `chore:` | Maintenance: CI, tooling, housekeeping |

## Releases

Maintainers keep `CHANGELOG.md` up to date ([Keep a Changelog](https://keepachangelog.com/), [SemVer](https://semver.org/)). For each release: move the `[Unreleased]` entries under a new version heading, update the version in the footer of the four READMEs and in the pinned command of `SECURITY.md`, commit, and tag the commit `vX.Y.Z` (for example `v2.0.0`).

| Change | Version | Example |
|--------|---------|---------|
| Breaks existing use | **Major** | Removing a command-line option |
| New feature | **Minor** | A new option or app |
| Fix | **Patch** | Correcting a product ID |
