# Contributing

Thanks for helping. Please read this before opening a PR.

## Ground rules

- This project installs Office through Microsoft's official tool. **PRs adding activation, cracks, key generators or unofficial download sources will be closed.**
- Be respectful: see [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
- Security issues go through [SECURITY.md](SECURITY.md), not public issues.

## Setup

Requirements: Windows 10/11, Windows PowerShell 5.1, and optionally [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer).

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
cd Microsoft-Office-Installer
Install-Module PSScriptAnalyzer -Scope CurrentUser   # optional, for linting
Invoke-ScriptAnalyzer -Path . -Recurse
.\tests\config-xml.Tests.ps1        # configuration file both editions write
.\tests\cli-unattended.Tests.ps1    # unattended options of the console edition
```

The tests only build files and check them; they install nothing. CI runs them on every push.

Test in a **virtual machine or disposable Windows install**, since the scripts really install Office.

## Workflow

1. Open an issue for anything bigger than a typo.
2. Fork and create a branch: `feat/short-name`, `fix/short-name` or `docs/short-name`.
3. Make focused changes.
4. Run the checks below.
5. Open a PR using the template.

## Code guidelines

- **CLI and GUI share logic.** If you change the catalog (`$versions`, `$languages`, and the app list: `$appCatalog` in the CLI, `$apps` in the GUI), ODT download, or XML generation, change **both** scripts.
- Keep the `& { ... }` wrapper and use `return`, never `exit`.
- Keep `$ErrorActionPreference = 'Stop'` and clean up temp files in `finally`.
- Do not add dependencies or download anything except the signed ODT from Microsoft.
- Do not weaken the signature check.
- Log useful events with `Write-Log`.
- Keep user-facing text in English; `index.html` carries the translations.

## Checks before a PR

- [ ] `Invoke-ScriptAnalyzer -Path . -Recurse` shows no new errors
- [ ] Ran the CLI and GUI on Windows (VM) with at least one version and language
- [ ] Tested both launch modes: local file and `irm | iex` (use your fork's raw URL)
- [ ] Updated README, docs and `CHANGELOG.md` if behavior changed
- [ ] Made the same README change in `README.es.md`, `README.fr.md` and `README.de.md` (or noted in the PR that a translation is needed)
- [ ] If you changed a version or product ID, verified it against Microsoft's ODT product list

## Commit messages

Use [Conventional Commits](https://www.conventionalcommits.org/): `feat:`, `fix:`, `docs:`, `refactor:`, `chore:`.

## Releases

Maintainers keep `CHANGELOG.md` up to date ([Keep a Changelog](https://keepachangelog.com/), [SemVer](https://semver.org/)). For each release: move the `[Unreleased]` entries under a new version heading, update the version in the footer of the four READMEs, commit, and tag the commit `vX.Y.Z` (for example `v2.0.0`).

Use a major version when a change breaks existing use (for example, removing a command-line option), a minor version for new features, and a patch version for fixes.
