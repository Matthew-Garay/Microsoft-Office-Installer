# Changelog

All notable changes to this project are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

- README in Chinese (`README.zh.md`), Hindi (`README.hi.md`) and Arabic (`README.ar.md`, right-to-left). All seven READMEs link to each other under the title.
- README: a metadata and SEO section that states the project has one URL and gives the steps to add per-language URLs later.
- Project page in Chinese and Hindi. The language button is now a selector with all six languages, and the page opens in the visitor's language when it is one of them.
- Project page: the language choice is remembered in the browser and used on the next visit.
- Project page: links to read `install-gui.ps1`, `install-cli.ps1` and the changelog before running them.
- Project page: the copy button announces "Copied" to screen readers.

### Changed

- All READMEs and the contributing guide are shorter. Options and requirements are headed sections instead of tables, the project tree is grouped, and the FAQ comes after the tree. Commands and option names are unchanged.
- Project page: the language menu shows a flag for each language. The flags are SVG files in `assets/flags/` (flag-icons, MIT). The Mexican flag is a simpler drawing (under 1 KB).
- Project page: the support end dates are computed from today's date and written in each language, so "Ended" and "Supported" stay correct.

### Fixed

- Project page: the Office 2024 end date is 10 October 2029, as on Microsoft's lifecycle page.

## [2.4.3] - 2026-12-27

### Changed

- README, in all four languages: "How to Install" opens with the three options and who each is for, the steps have their own headings (new console screenshot, `assets/screenshots/cli.png`). System requirements are a table with what each one means and how to check it on your PC. The project structure is a table grouped by purpose (installers, project page, tests and CI, documentation, community), matching the repository today, with every file linked.
- README, in all four languages: the top now shows the project page, the graphical edition and the console edition together (new `assets/screenshots/web.png`).
- Code of conduct, contributing guide and security policy: new layout with tables and callouts. The code of conduct now spells out its standards and the four enforcement levels, and the security policy shows how to pin a tagged release.

## [2.4.2] - 2026-12-26

### Added

- The README in Spanish, French and German (`README.es.md`, `README.fr.md`, `README.de.md`), the same languages as the project page. Each README links to the others under the title. Commands and option names stay as they are; the examples use each language's code.

## [2.4.1] - 2026-12-26

### Added

- Tests for the configuration file sent to the Office Deployment Tool (`tests/config-xml.Tests.ps1`), run in CI: products, channel, language and excluded apps for several choices, Project or Visio alone without the suite, `-Silent`, and the same file from both editions. The graphical edition builds the file in its own function so it can be tested; the file it writes is unchanged.

## [2.4.0] - 2026-12-26

### Added

- Unattended mode for technicians in the console edition: `-Version`, `-Language` and `-Apps` in the command install Office with no questions. `-Force` closes open Office programs and removes an installed Office; without it the installer stops and changes nothing. `-Silent` hides the Office setup window. Values are checked before anything changes (also before the administrator prompt), and `$LASTEXITCODE` is 0 on success and 1 on failure. The normal `irm | iex` command works as before.
- A check of the unattended options (`tests/cli-unattended.Tests.ps1`) runs in CI.

## [2.3.0] - 2026-12-26

### Added

- The graphical edition shows the Office logo in its title bar, in Alt+Tab and on its own taskbar button, instead of the generic window icon grouped under PowerShell. The README screenshots and the share image show it too.

### Changed

- Office LTSC 2024 does not include Publisher. When you choose 2024, the graphical edition greys out the Publisher tile ("Not in 2024") and unticks it, and "Select all" leaves it out. The command line edition marks it as unavailable, leaves it out of `all` and asks again if you type it.
- README: a screenshot of the graphical edition under the title, in light or dark to match GitHub's theme.
- Project page: links shared on social networks and chat apps show a large preview image (`assets/social-card.png`) instead of the small favicon.
- Project page redesign with less decoration. The version cards became a table with Microsoft's support dates, the steps are numbered without cards, the apps show only their logos, and the checks are plain text in two columns. The drawn window was replaced with a real screenshot. "Technology, Version & Purpose" became "How it works", with the configuration file the installer writes. Contact moved into the footer. The texts are plainer in all four languages, and the pill badges and the "Recommended" tag were removed.

### Fixed

- Choosing Office LTSC 2024 with only Publisher selected started an install with every app excluded.

## [2.2.4] - 2026-12-23

### Changed

- README: the links under the title and the "About the Project" section were removed; the app logos sit under the title. System requirements are a row of five items with icons (Windows, PowerShell, administrator, disk space, internet). The FAQ uses collapsible questions, so each answer no longer runs into its question, and gains an entry on where to look when something fails. The notes about administrator rights and activation use GitHub's note boxes. Contact shows only the Gmail, GitHub and LinkedIn icons, now stored in the repository.

### Fixed

- Project page on phones: the execution policy command broke after a hyphen, so `-ExecutionPolicy` looked split in two; it now wraps only between words. The apps sit in two columns of rows instead of leaving Visio alone on the last row, the window preview shows its apps in one row of five, and the author's name in the footer no longer splits across lines.

## [2.2.3] - 2026-12-18

### Fixed

- Graphical edition: the language flags lost part of their left border, which showed on the white Japanese flag in the light theme.

## [2.2.2] - 2026-12-18

### Changed

- Project page: contact shows the Gmail, GitHub and LinkedIn logos (stored in `assets/contact/`) instead of text buttons. The footer keeps only the project name, year and author; the source, troubleshooting, license and icon credit links were removed from the page (the README still has them).

## [2.2.1] - 2026-12-18

### Changed

- Project page, below the command: sections alternate grey and white bands across the full width, with Technology on a navy band; each section has a one-line introduction; versions are cards with Office LTSC 2024 marked as recommended; the installation steps sit side by side joined by a line; each app logo sits on a square tinted with the app's colour; every check has its own icon; the open question is marked in orange; contact is centred.

## [2.2.0] - 2026-12-18

### Added

- Check before installing: Windows version, at least 4 GB free on the system drive, pending restart, Office installed with the MSI installer (blocks, with instructions), Office programs open, and a disabled Click-to-Run service.
- With your confirmation, the installer closes open Office programs, removes an existing Click-to-Run Office with the Office Deployment Tool before installing, and sets the Click-to-Run service to manual start. Nothing is removed without asking.

### Fixed

- The installer refused to run with "Windows is waiting for a restart" right after Office updated itself in the background. Only Windows' own restart signals (servicing and Windows Update) stop the installation now; files that programs queued for the next restart show a notice instead.
- The check before installing stopped both editions with "La conversión especificada no es válida" (`InvalidCastException`) when any program had left a malformed entry under the Windows uninstall keys. Each entry is now read on its own and broken ones are skipped.
- The Click-to-Run service is now changed only after you confirm the installation, so cancelling earlier really leaves the PC unchanged.
- The graphical edition no longer says that installing next to the existing Office "may fail" after you agreed to remove it; it says it will be removed when you click Install Office.
- Project page: the window preview showed `es-MX`, which the installer does not offer (it uses `es-ES`); its title bar now looks like a Windows window, and the Outlook, Access and Skype accent colours match their logos.
- Preparation failed on every edition with "No existe ningún objeto en la ruta de acceso especificada" when `%TEMP%` pointed to a profile folder that does not exist (typical in elevated sessions). The installers now use the first temp folder that exists and is writable (`TEMP`, `TMP`, `Windows\Temp`, then `ProgramData`).

### Changed

- Graphical edition: wizard layout. A navy sidebar shows the Office logo and the four steps, each with the current choice, so it doubles as the summary. App tiles show each app's logo and what it is for, tinted in the app's colour when chosen; "Select all" is a link above the tiles; the notice about an installed Office is a banner instead of a line under the header.
- Command line edition: the Office mark in red with the title beside it, a step track (done, current, next), languages and apps in two columns, and the summary in a box.
- Project page: the command wraps instead of being cut off, with the instruction as a PowerShell comment; versions in one strip; installation steps on a numbered line; apps in one panel; the window preview matches the new window; checks as a list; questions in one panel; contact buttons for email, GitHub and LinkedIn.
- Project page: navy top band with the command and a strip in the ten app colours, a matching footer, and the support status of each version (only Office LTSC 2024 is still supported). Colours follow one rule: navy for structure, Office orange for actions, green for supported, blue for links.
- README: the email address is shown as text under the contact icons.
- Project page back to its original look (light grey, blue accent, Office logo and the original app logos), keeping the PowerShell-style command block, the window preview, the checks, the questions, and a new contact section.
- README back to its previous layout, with the original logos, updated questions and a link to the project page.
- Graphical edition: the Office logo in the header and the preparation dialog, the original app logos, version cards with the year in large type, app cards that show what each app is for with a selection badge in the app's colour, and a gradient header.
- The Office and app logos (from Icons8) are now stored in `assets/logos/` and embedded in the graphical edition, so they show in every browser and the window needs no extra download. The Office logo is the favicon again.
- Graphical edition: the version is chosen with four buttons, like the language, instead of a drop-down list that kept the system border and arrow in dark mode. Step numbers use the accent colour in both themes and the summary border follows the theme.
- Project page: a preview of the installer window with the app logos, a "Before it installs" section, questions and answers, and links to troubleshooting and the license. The layout, colours and PowerShell command block are unchanged.
- Project page: each app card has its own accent colour, and the requirement is shown as PowerShell 5.1+ (the minimum the installer needs).

## [2.1.0] - 2026-12-16

### Added

- Project documentation: architecture, architecture decision records (ADRs), troubleshooting guide, contributing guide, security policy and code of conduct.
- Issue and pull request templates.
- Documentation checks in CI (Markdown lint and link check).
- FAQ in the README.
- Microsoft Office favicon on the project page, and social sharing metadata (Open Graph and Twitter card).
- Weekly check that the fallback Office Deployment Tool download link still responds.
- Light and dark themes in the graphical edition: it follows the Windows app theme on start (dark title bar included), and a header button switches theme while keeping the chosen version, language and apps.
- App logos and project mark as local SVG files in `assets/icons/`, plus an animated terminal (`assets/terminal.svg`) in the README.

### Changed

- Project page redesigned: the command now sits in a PowerShell-style window with GUI/CLI tabs, and each app shows its logo and what it is for.
- Graphical edition restyled: PowerShell-blue header, a strip of app colors, numbered steps, and more detailed two-layer app logos with selected cards outlined in the app's color.
- README: badges, app table with logos and a "What you get" summary.

### Fixed

- App logos missing in some browsers: they were loaded from `img.icons8.com`, which Brave, Firefox strict mode and ad blockers block. They now ship with the repository.
- The Copy button on the project page now also works when the page is opened as a local file.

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

[Unreleased]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.4.3...HEAD
[2.4.3]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.4.2...v2.4.3
[2.4.2]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.4.1...v2.4.2
[2.4.1]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.4.0...v2.4.1
[2.4.0]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.3.0...v2.4.0
[2.3.0]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.2.4...v2.3.0
[2.2.4]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.2.3...v2.2.4
[2.2.3]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.2.2...v2.2.3
[2.2.2]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.2.1...v2.2.2
[2.2.1]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.2.0...v2.2.1
[2.2.0]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.1.0...v2.2.0
[2.1.0]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v2.0.0...v2.1.0
[2.0.0]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/compare/v1.0.0...v2.0.0
[1.0.0]: https://github.com/Matthew-Garay/Microsoft-Office-Installer/tree/v1.0.0
