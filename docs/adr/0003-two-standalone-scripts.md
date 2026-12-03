# ADR 0003: Two standalone scripts instead of a shared module

- **Status:** Accepted (revisit if the catalog grows)
- **Date:** 2026-12-03

## Context

The CLI and GUI share the catalog, ODT download and XML generation. A shared module would remove duplication.

## Decision

Keep each script fully self-contained.

## Consequences

- One-line `irm | iex` works with a single file; no second download or module path.
- Catalog or logic changes must be applied in **both** scripts. The PR template includes a reminder.
- If duplication becomes a burden, consider a build step that concatenates a shared core into each script.
