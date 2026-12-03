# ADR 0001: Use the official Office Deployment Tool

- **Status:** Accepted
- **Date:** 2026-12-03

## Context

We need a reliable way to install Office from a script. Options: third-party mirrors or repacks, a custom downloader of Office CDN files, or Microsoft's Office Deployment Tool (ODT).

## Decision

Use the ODT, downloaded from `download.microsoft.com`, and require a valid Authenticode signature from Microsoft Corporation before running it.

## Consequences

- Supported, legitimate installation path; no repacked binaries.
- Installation is limited to what the ODT supports (hence no Office 2013).
- The script never handles activation.
- If Microsoft changes the download page, scraping can fail; a fallback URL covers that until updated.
