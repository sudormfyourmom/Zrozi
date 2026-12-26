# Zrozi

[![Jellyfin](https://img.shields.io/badge/Jellyfin-12.0%2B-00A4DC?logo=jellyfin&logoColor=white)](https://jellyfin.org/)
[![Stars](https://img.shields.io/github/stars/sudormfyourmom/Zrozi?logo=github&color=yellow)](https://github.com/sudormfyourmom/Zrozi/stargazers)
[![Release](https://img.shields.io/github/v/release/sudormfyourmom/Zrozi?color=green)](https://github.com/sudormfyourmom/Zrozi/releases)
[![Downloads](https://img.shields.io/github/downloads/sudormfyourmom/Zrozi/total?color=blue)](https://github.com/sudormfyourmom/Zrozi/releases)
[![Themes](https://img.shields.io/badge/Themes-16-purple)](https://github.com/sudormfyourmom/Zrozi#themes)
[![Linux](https://img.shields.io/badge/Linux-Supported-success?logo=linux&logoColor=white)](https://www.linux.org/)

Install and switch between 16 community themes for Jellyfin Web from a Linux terminal

[Preview themes](https://awesome-jellyfin.github.io/themes/) · [View installer](install.sh) · [Browse catalog data](themes.json) · [Changelog](CHANGELOG.md)

## Quick start

You need a Jellyfin administrator account, Linux, curl and jq. Run the following in a writable directory.

```sh
curl -fsSL https://raw.githubusercontent.com/sudormfyourmom/Zrozi/main/install.sh | sudo bash
```

Review the linked installer before running it. This command runs the downloaded script as root. You can omit `sudo` if you have write access to the backup directory.

1. Choose **1** and enter a theme number from the table below.
2. Enter your trusted server URL. Press Enter for local Jellyfin on port 8096. Remote servers require HTTPS.
3. Enter your administrator username and password in the terminal. Refresh Jellyfin Web after the installer verifies the change.

**This changes the appearance for all users on clients that support server CSS.** Native clients such as Android TV do not use Jellyfin Web styles.

## Themes

Zrozi checks the main stylesheet and saves an `@import` pointing to the author's distribution URL. Clients need internet access and may receive upstream changes automatically. Zrozi selects a version-specific build for ElegantFin and infinitv. See the linked projects for other variants and optional plugins.

No. | Theme | Author | Features and requirements
---:|---|---|---
1 | [Abyss](https://github.com/AumGupta/abyss-jellyfin) | [AumGupta](https://github.com/AumGupta) | Dark frosted glass, smooth transitions and an optional home spotlight.
2 | [Better Jellyfin UI](https://github.com/tromoSM/better-jellyfin-ui) | [tromoSM](https://github.com/tromoSM) | An iOS-inspired layout with animated navigation.
3 | [Catppuccin](https://github.com/catppuccin/jellyfin) | [catppuccin](https://github.com/catppuccin) | Four pastel palettes from Latte to Mocha.
4 | [ElegantFin](https://github.com/lscambo13/ElegantFin) | [lscambo13](https://github.com/lscambo13) | A Jellyseerr-inspired interface. Jellyfin 12 uses the mihaif7 edition. [Jellyfin 12 edition](https://github.com/mihaif7/elegantfin-jf12)
5 | [Evergarden](https://github.com/evergardentheme/jellyfin) | [evergardentheme](https://github.com/evergardentheme) | Seasonal colors. Zrozi selects Winter.
6 | [ijelly](https://github.com/safiyu/ijelly) | [safiyu](https://github.com/safiyu) | Six designs including Gallery and Blueprint. Zrozi selects Apple TV.
7 | [infinitv](https://github.com/buesche87/infinitv) | [buesche87](https://github.com/buesche87) | Includes an experimental build for Jellyfin 12.
8 | [Jellyfish](https://github.com/n00bcodr/Jellyfish) | [n00bcodr](https://github.com/n00bcodr) | Custom colors inspired by Flow, Zesty and Ultrachromic.
9 | [JellyThemes](https://github.com/kingchenc/JellyThemes) | [kingchenc](https://github.com/kingchenc) | Six dark themes with a floating glass toolbar. Zrozi selects Solaris for Jellyfin 12.
10 | [Nebula](https://github.com/nemesbak/jellyfin-nebula) | [nemesbak](https://github.com/nemesbak) | Rounded cards and violet-to-cyan accents for Jellyfin 12.
11 | [Netflin](https://github.com/ahza-code/Netflin) | [ahza-code](https://github.com/ahza-code) | Red accents and cinematic banners. Use the Modern layout and Auto display mode on Jellyfin 12.
12 | [NeutralFin](https://github.com/KartoffelChipss/NeutralFin) | [KartoffelChipss](https://github.com/KartoffelChipss) | A black and gray variation of ElegantFin.
13 | [Scyfin](https://github.com/loof2736/scyfin) | [loof2736](https://github.com/loof2736) | Custom backdrops and optional color schemes.
14 | [SleekFin](https://github.com/varunaditya-plus/SleekFin) | [varunaditya-plus](https://github.com/varunaditya-plus) | A server plugin with a live UI builder. Requires Jellyfin 12 and File Transformation.
15 | [Ultrachromic](https://github.com/CTalvio/Ultrachromic) | [CTalvio](https://github.com/CTalvio) | Modular styles. Zrozi selects the Monochromic preset.
16 | [Zombie](https://github.com/MakD/zombie-release) | [MakD](https://github.com/MakD) | AMOLED black for Jellyfin 12. The featured banner requires Jellyfin Media Bar.

## Switching and removal

Choose **1** again to replace the current managed CSS theme. Choose **2** to remove it. Zrozi preserves unrelated CSS, which may affect the result. Before each CSS change it saves the previous stylesheet to `Zrozi-backup-*.css` in the working directory. To restore it, paste its contents into the Custom CSS field and save.

**SleekFin** runs code on the server. Enable File Transformation first. Entering **YES** authorizes Zrozi to add the SleekFin repository if needed and request plugin installation. Check the Plugins dashboard and restart Jellyfin after installation. Existing CSS stays active. Manage or remove the plugin and its repository separately in the dashboard.

## Credits

Catalog based on [Awesome Jellyfin](https://github.com/awesome-jellyfin/awesome-jellyfin/blob/main/THEMES.md). Each theme retains its own license.
