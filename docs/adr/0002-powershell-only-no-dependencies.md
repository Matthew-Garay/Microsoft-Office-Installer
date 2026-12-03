# ADR 0002: PowerShell only, no external dependencies

- **Status:** Accepted
- **Date:** 2026-12-03

## Context

Users should run the installer on a fresh Windows machine with nothing preinstalled.

## Decision

Write both editions in Windows PowerShell 5.1 using only built-in components (.NET, WinForms, `Invoke-WebRequest`, `Get-AuthenticodeSignature`). Support launch by `irm <url> | iex`.

## Consequences

- Works out of the box on Windows 10/11.
- GUI is WinForms (looks dated, but needs nothing extra).
- Not portable to Linux/macOS, which is fine since Office ODT is Windows-only.
- Scripts are wrapped in `& { ... }` and use `return` instead of `exit` to be safe under `iex`.
