<div align="center">

<img src="assets/logos/office.png" alt="Office logo" width="64" height="64">

# Security Policy

**How to report a vulnerability and what happens next.**

[Supported versions](#supported-versions) &nbsp;·&nbsp; [Reporting](#reporting-a-vulnerability) &nbsp;·&nbsp; [Scope](#scope) &nbsp;·&nbsp; [For users](#for-users)

</div>

<br>

## Supported Versions

| Version | Receives fixes |
|---------|:--------------:|
| Latest release | ✅ |
| `main` branch | ✅ |
| Older releases | ❌ |

## Reporting a Vulnerability

> [!CAUTION]
> Please **do not open a public issue** for a security problem.

1. Go to **Security → Report a vulnerability** on this repository (GitHub's private reporting).
2. If that is unavailable, email the maintainer at the address on the [GitHub profile](https://github.com/Matthew-Garay).
3. Include:
   - the affected file and line
   - steps to reproduce
   - the impact
   - a suggested fix, if you have one

### What to Expect

| Step | Time |
|------|------|
| Acknowledgement of your report | Within **7 days** |
| A fix, or a plan with a date | Within **30 days** |

## Scope

<table>
  <tr>
    <th width="50%">In scope</th>
    <th width="50%">Out of scope</th>
  </tr>
  <tr>
    <td valign="top">
      <ul>
        <li>Bypass of the Microsoft signature check</li>
        <li>Download from a non-Microsoft source</li>
        <li>Command injection through user input or configuration</li>
        <li>Elevation or temp-file handling flaws (race conditions, leftover files)</li>
        <li>Weaknesses in the <code>irm | iex</code> launch flow</li>
      </ul>
    </td>
    <td valign="top">
      <ul>
        <li>Vulnerabilities in Office or the Office Deployment Tool themselves (report them to Microsoft)</li>
        <li>Activation or licensing questions</li>
      </ul>
    </td>
  </tr>
</table>

## For Users

> [!WARNING]
> `irm ... | iex` runs code from the internet with your privileges. Read the script first, or clone the repository and run it locally.

If you need the same script every time, pin a tagged release instead of `main`. Replace `v2.4.3` with the [latest release](https://github.com/Matthew-Garay/Microsoft-Office-Installer/releases/latest):

```powershell
irm https://raw.githubusercontent.com/Matthew-Garay/Microsoft-Office-Installer/v2.4.3/install-gui.ps1 | iex
```
