# SchwarzTask

**Windows macro recording and local automation.**

SchwarzTask is a portable Windows x64 application for recording and replaying mouse actions and optional keyboard shortcuts. Use it only on systems and accounts you are authorized to operate.

## Features
- F1 — start recording; F2 — play; F3 — stop.
- Named local macros, repeat counts and playback speed.
- Optional Ctrl+C / Ctrl+V recording without reading clipboard contents.
- Visible recording status, explicit keyboard recording consent and Windows DPAPI-protected local library.
- 17 main-interface languages (some messages use English fallback).
- Optional GitHub release checks in the v1.6 preview. Installation remains manual.

## Download
[Official releases](https://github.com/1Mizantrop/SchwarzTask/releases)

The repository is being set up; a production v1.6 release has not yet been published. The preview build requires real Windows testing before distribution.

## Development
See [release procedure](docs/RELEASING.md) and [security guidance](SECURITY.md). The manual Windows build workflow expects `SchwarzTask_Source.zip` in the repository root. Build outputs are unsigned previews, not automatically published.

## Support
SchwarzTask is supported through voluntary contributions: [Patreon](https://www.patreon.com/c/SchwarzTask).

## Privacy
The application stores macros locally. The optional update check contacts GitHub; the Patreon button opens the external page in the default browser. Never record passwords or publish personal macro files.
