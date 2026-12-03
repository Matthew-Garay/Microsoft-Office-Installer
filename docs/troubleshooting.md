# Troubleshooting

## "Running scripts is disabled on this system"

Allow scripts for your user, then retry:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Bypass
```

## The window opens and closes, or nothing happens

- Run from an elevated PowerShell and accept the Windows prompt (UAC).
- If you cancelled UAC, the script says "Elevation was cancelled. Nothing was changed."

## "Could not download the Office Deployment Tool"

- Check access to `microsoft.com` and `download.microsoft.com` (proxy, firewall, VPN).
- The script tries the live download page first, then a fallback URL. If both fail, download the ODT manually from <https://www.microsoft.com/en-us/download/details.aspx?id=49117> and open an issue so the fallback can be updated.

## "The downloaded file is not signed by Microsoft"

The script aborts on purpose. Do not bypass this check. Retry on a different network, and if it persists, open an issue (do not attach the file).

## "Office is already installed" warning

Installing another version or edition next to an existing one may fail. Uninstall the old Office first (Settings → Apps), then run the installer again.

## Installation failed with exit code N

- Read the Office setup log in `%TEMP%` (files named `<PC name>-<date>.log`).
- Read the installer log: `%TEMP%\OfficeInstallerCLI_Install.log` or `%TEMP%\OfficeInstallerGUI_Install.log`.
- Include both when opening an issue (remove personal data first).

## The GUI does not open

The GUI needs Windows PowerShell 5.1 (`powershell.exe`) in STA mode. Run it with `powershell.exe`, not PowerShell 7 (`pwsh`), or use the CLI edition.

## Office installed but asks for activation

Expected. This project does not activate Office. Use your own licence.
