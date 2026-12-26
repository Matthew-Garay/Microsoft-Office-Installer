# Architecture

_Last reviewed: 2026-12-26. Describes the scripts in version 2.4.0._

## Context and goals

Installing Office through the Office Deployment Tool (ODT) normally means downloading the tool, hand-writing an XML file and running `setup.exe` from a terminal. This project wraps that flow in two scripts so a user can do it with a few choices.

**Goals**

- Zero dependencies: only what ships with Windows.
- Official sources only, verified before running.
- One-line launch with `irm ... | iex`, and the same scripts usable locally.
- Never activate or crack Office.

**Non-goals**

- Activation or licensing.
- Office 2013 or Microsoft 365 subscription channels.
- Unattended or silent enterprise deployment (the setup window is shown on purpose).

## Components

| File | Role |
| ---- | ---- |
| `install-cli.ps1` | Console UI: Office mark and title, a step track, numbered prompts (two columns for languages and apps), summary box. Unattended mode with `-Version`, `-Language`, `-Apps`, `-Force` and `-Silent`, checked by `tests/cli-unattended.Tests.ps1` in CI |
| `install-gui.ps1` | WinForms UI in a wizard layout: a sidebar with the steps that shows each choice, version cards, language buttons with flags, app tiles with the embedded logos, preparation dialog with progress bar; light and dark themes |
| `index.html` | Static landing page, no build step, 4 languages |
| `assets/` | Office and app logos (from Icons8), contact and requirement icons (from skillicons.dev, plus three drawn in the same style), all stored in the repo so every browser shows them, the README screenshots of the graphical edition (`assets/screenshots/`), the 1200x630 image shown when the page is shared (`assets/social-card.png`), and the favicon |

The two scripts duplicate the same core logic (catalog, ODT download, XML generation). See [ADR 0003](adr/0003-two-standalone-scripts.md).

## Flow

```text
Start
  │
  ├─ Not admin? → relaunch elevated (file or `irm | iex`) → exit this window
  │
  ├─ Read HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration
  │     └─ Office present? warn + match architecture (x86 → 32-bit)
  │
  ├─ User selects: version → language → apps → confirm
  │
  ├─ Get-OdtUrls: scrape Microsoft download page, append hard-coded fallback URL
  ├─ Download to %TEMP%\OfficeInstaller_ODT.exe (first URL that works)
  ├─ Get-AuthenticodeSignature: Valid AND subject contains "O=Microsoft Corporation"
  │     └─ otherwise throw and abort
  ├─ ODT.exe /quiet /extract:%TEMP%\OfficeInstaller_ODT
  ├─ New-ConfigurationXml → configuration.xml
  ├─ setup.exe /configure configuration.xml   (Display Level="Full")
  │
  └─ finally: delete temp folder and exe; write log
```

## Key mechanisms

**Script block wrapper.** Each script body is wrapped in `& { ... }` so variables do not leak into the caller's session and `return` (not `exit`) never closes the user's window when run through `iex`.

**Elevation.** If not admin, the script starts `powershell.exe -Verb RunAs`. For a local file it passes `-File $PSCommandPath`; when run via `iex` there is no file, so it re-runs `irm <ScriptUrl> | iex` in the new window.

**Catalog.** `$versions`, `$languages` and `$appCatalog` are the single source of truth for what is offered. Each version maps to a channel and to product IDs for Office, Visio and Project.

**Configuration XML.** Generated from the user's choices:

- `<Add OfficeClientEdition="32|64" Channel="...">`
- A base `<Product>` with one `<ExcludeApp>` per unselected app, plus `Groove`, `OneDrive`, `Teams` always excluded.
- Separate `<Product>` entries for Project and Visio when selected.
- `<Display Level="Full" AcceptEULA="TRUE" />`

**Skype for Business** is selected as `SkypeForBusiness` but excluded with the official ODT ID `Lync`.

## Files, logs and exit codes

| Item | Location |
| ---- | -------- |
| CLI log | `%TEMP%\OfficeInstallerCLI_Install.log` |
| GUI log | `%TEMP%\OfficeInstallerGUI_Install.log` |
| ODT working dir | `%TEMP%\OfficeInstaller_ODT\` (deleted at the end) |
| ODT installer | `%TEMP%\OfficeInstaller_ODT.exe` (deleted at the end) |
| Office setup logs | `%TEMP%\<PC name>-<date>.log` |

`setup.exe` exit code `0` means success; anything else is reported as a failure and logged.

## Trust boundaries

1. **GitHub → user.** Whoever runs `irm | iex` trusts this repository's `main` branch.
2. **User → Microsoft.** The ODT comes from Microsoft and is signature-checked before execution.
3. **Scraping.** The download page is parsed with a regex; only URLs on `download.microsoft.com` containing `officedeploymenttool` are accepted. The signature check is the real safeguard.

## Known limitations

- Office 2016 uses the `Current` channel, which may not deliver Office 2016. Not yet verified on a test machine (see the Known issues section of [CHANGELOG.md](../CHANGELOG.md)).
- The fallback ODT URL is hard-coded and can go stale. Update it when Microsoft publishes a new ODT.
- Logic is duplicated across the CLI and GUI scripts. `tests/config-xml.Tests.ps1` checks that both write the same configuration file.
- The tests cover the configuration file and the unattended options; the installation itself is still checked by hand on Windows.
- Requires Windows PowerShell 5.1 for the GUI (STA).
