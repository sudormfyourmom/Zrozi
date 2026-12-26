# Changelog

## [1.0.2](https://github.com/sudormfyourmom/Zrozi/releases/tag/v1.0.2) — 2026-12-26

- Fixed false save failures on Jellyfin 12.4 by reading the same lowercase `branding` configuration key that Jellyfin updates. Rerunning the installer detects an already saved theme.

## [1.0.1](https://github.com/sudormfyourmom/Zrozi/releases/tag/v1.0.1) — 2026-12-26

### Fixed

- First-time installation now works when Jellyfin returns an empty string or `null` for Custom CSS. Earlier versions could report “Check the Zrozi markers in Custom CSS” even when the field was empty.
- Removing a theme from an empty field leaves the original value unchanged.
- When the installer runs through a Bash pipeline, prompts read from the terminal.

### Changed

- The installer now explains when CSS markers are incomplete, reversed or duplicated and stops before saving.
- Added the MIT license and project badges to the repository.

## [1.0.0](https://github.com/sudormfyourmom/Zrozi/releases/tag/v1.0.0) — 2026-12-25

- Introduced a Linux installer with 16 community themes for Jellyfin Web.
- Added administrator sign-in, CSS backup, theme switching and removal.
- Added a separate installation flow for the SleekFin server plugin.
