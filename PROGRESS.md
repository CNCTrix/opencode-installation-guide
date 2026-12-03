# Progress — OpenCode Installation Guide

Published state: existing `main` before these agent files.

Agent rule: keep `PROGRESS.md` under 80 lines.

## Tech stack

- Beginner Markdown guide for OpenCode desktop on Windows 10/11 and the mobile app.
- Optional helpers: `install.ps1`, `verify.ps1`, `SETUP-EXTRAS.bat`.
- `docs/` holds provider/API-key and manual setup pages; MIT licence.

Agent rule: keep `PROGRESS.md` under 80 lines.

## What works

- `README.md` and `START-HERE.md` explain app installs, sign-in, and optional NVIDIA/Gemini keys without requiring a terminal.
- Windows minimums, REA/Ghidra Windows limits, and direct download URL are documented.
- `LINKS-AND-MANUAL-SETUP.md`, `SHARE-THIS.txt`, and `docs/` provide supporting instructions.
- Scripts exist for optional install/verify flows.

Agent rule: keep `PROGRESS.md` under 80 lines.

## Bugs / known gaps

- This pass did not run `install.ps1`, `verify.ps1`, or the `.bat` helper; no claim is made that they work on a clean machine.
- External links and version numbers can become stale; no automated link check exists.
- The guide covers free/provider sign-in; own API keys are optional and must be handled by the user.

Agent rule: keep `PROGRESS.md` under 80 lines.

## Exact next step

Run `verify.ps1` on a clean Windows 10/11 machine, then update `README.md` and `docs/` with any version or link corrections found.
