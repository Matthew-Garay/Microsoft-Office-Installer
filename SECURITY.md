# Security Policy

## Supported versions

Only the latest release and the `main` branch receive fixes.

## Reporting a vulnerability

Please **do not open a public issue**. Use GitHub's private reporting:
**Security → Report a vulnerability** on this repository.

If that is unavailable, email the maintainer at the address shown on the [GitHub profile](https://github.com/Matthew-Garay).

Include: affected file and line, steps to reproduce, impact, and a suggested fix if you have one.

Expected response: acknowledgement within 7 days and a fix or plan within 30 days.

## Scope

In scope:

- Bypass of the Microsoft signature check
- Download from a non-Microsoft source
- Command injection through user input or configuration
- Elevation or temp-file handling flaws (race conditions, leftover files)
- Weaknesses in the `irm | iex` launch flow

Out of scope:

- Vulnerabilities in Office or the ODT themselves (report to Microsoft)
- Activation or licensing questions

## For users

Running `irm ... | iex` executes remote code with your privileges. Read the script first, or clone the repo and run it locally. Pin to a tagged release instead of `main` if you need stability.
