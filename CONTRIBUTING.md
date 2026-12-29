<div align="center">

<img src="assets/logos/office.png" alt="Office logo" width="64" height="64">

# Contributing

</div>

<br>

> [!CAUTION]
> Pull requests that add activation, cracks, key generators or unofficial download sources will be closed.

## Rules

- Follow the [Code of Conduct](CODE_OF_CONDUCT.md).
- Report security problems privately, as in [SECURITY.md](SECURITY.md).
- Open an [issue](https://github.com/Matthew-Garay/Microsoft-Office-Installer/issues/new/choose) first for anything bigger than a typo.

## Setup

```powershell
git clone https://github.com/Matthew-Garay/Microsoft-Office-Installer.git
cd Microsoft-Office-Installer
Install-Module PSScriptAnalyzer -Scope CurrentUser   # once
Invoke-ScriptAnalyzer -Path . -Recurse
.\tests\config-xml.Tests.ps1
.\tests\cli-unattended.Tests.ps1
```

> [!WARNING]
> Test in a **virtual machine**. The scripts really install Office.

## Code

- The two editions share logic. Change `install-cli.ps1` and `install-gui.ps1` together.
- Keep the `& { ... }` wrapper, use `return` instead of `exit`, and keep `$ErrorActionPreference = 'Stop'`.
- No new dependencies. Only download the signed ODT from Microsoft, and keep the signature check.

## Checks

- [ ] `Invoke-ScriptAnalyzer` shows no new errors
- [ ] Tested in a VM: both editions, local file and `irm | iex`
- [ ] README in all seven languages, docs and `CHANGELOG.md` updated when behavior changes

## Commits

[Conventional Commits](https://www.conventionalcommits.org/): `feat:` · `fix:` · `docs:` · `refactor:` · `chore:`

## Releases

Move `[Unreleased]` in `CHANGELOG.md` under the new version, update the version in the footer of all seven READMEs and in the pinned command of `SECURITY.md`, then tag `vX.Y.Z`.
