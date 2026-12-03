# Changelog

All notable changes to this project are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

- Project documentation: architecture, architecture decision records (ADRs), troubleshooting guide, contributing guide, security policy and code of conduct.
- Issue and pull request templates.
- Documentation checks in CI (Markdown lint and link check).
- FAQ in the README.
- Microsoft Office favicon on the project page, and social sharing metadata (Open Graph and Twitter card).
- Weekly check that the fallback Office Deployment Tool download link still responds.
- Dependabot updates for the GitHub Actions used in CI.

### Known issues

- **Office Professional Plus 2016** is installed through the `Current` channel. Microsoft may not deliver Office 2016 through that channel (it may install Microsoft 365 apps instead). This has not been verified on a test machine yet. Do not rely on the 2016 option until it is fixed.

## [2.0.0] - 2026-11-16

### Added

- MIT License.
- Graphical edition redesigned: light and dark themes, language buttons with flags, app cards with logos, a summary panel and a progress dialog.
- Multilingual landing page (`index.html`) with a redesigned layout and English identifiers in the code.
- README rewritten with installation, requirements and structure sections.

### Changed

- Scripts renamed to `install-cli.ps1` and `install-gui.ps1` and simplified.

### Removed

- Unattended (silent) mode from the console edition. Scripts that used it must be updated.

### Fixed

- Install commands that pointed to a GitHub Pages site that did not exist.
- Bugs in the install scripts found during the redesign.

### Known issues

- Office Professional Plus 2016 uses the `Current` channel, which may not install Office 2016 (see Unreleased).

## [1.0.0] - 2026-09-11

### Added

- Graphical (`install-gui.ps1`) and console (`install-cli.ps1`) installers.
- Office LTSC 2024, LTSC 2021, 2019 and 2016 Professional Plus.
- 10 languages; Word, Excel, PowerPoint, Outlook, Access, Publisher, OneNote, Skype for Business, Project and Visio.
- Microsoft Authenticode signature check on the downloaded ODT.
- Automatic elevation, existing-Office detection and temp-file cleanup.
- Multilingual landing page (`index.html`).

[Unreleased]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.0.0...HEAD
[2.0.0]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v1.0.0...v2.0.0
[1.0.0]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/tree/v1.0.0
