# aarch64-apple

A small personal pacman repo of aarch64 packages I built on Arch Linux ARM /
Omarchy, so they don't have to be compiled from source every time.

## Packages

| Package   | Version | Source |
|-----------|---------|--------|
| mailspring | 2.0.3-1 | Built from the AUR [`mailspring`](https://aur.archlinux.org/packages/mailspring) PKGBUILD (in `pkgbuilds/mailspring/`) |
| hexen2 | 1.5.9-1 | uHexen2 "Hammer of Thyrion" OpenGL client built locally, repackaged with bundled SDL 1.2 (in `pkgbuilds/hexen2/`). Game data (pak files) not included — put them in `~/.local/share/uhexen2` or set `HEXEN2_BASEDIR` |
| psst-git | r658.47c81ac-1 | Native Rust Spotify client (Premium). AUR [`psst-git`](https://aur.archlinux.org/packages/psst-git) PKGBUILD with `aarch64` added to `arch` (in `pkgbuilds/psst-git/`) |
| tiny-dfr-with-sliders | 0.3.10.r5.gcc835fd-1 | Fork of the Touch Bar daemon with macOS-style volume/brightness sliders, from [darmou/tiny-dfr](https://github.com/darmou/tiny-dfr) (in `pkgbuilds/tiny-dfr-with-sliders/`). Depends on stock `tiny-dfr`; overrides its unit via drop-in |
| vesktop-bin | 1.7.3-1 | [Vesktop](https://github.com/Vencord/Vesktop) Discord client — upstream aarch64 build repackaged (in `pkgbuilds/vesktop-bin/`). Vencord mods + screenshare with audio |
| pdfcraft | 0.23.2-1 | [PdfCraft](https://github.com/storytold/pdfcraft) PDF workbench — upstream's own aarch64 pacman package, mirrored. Read, organize, merge/split, secure, compress; ships `pdfcraft-cli` (MCP-capable) |

## Usage

Add to `/etc/pacman.conf`:

```ini
[arm64-pacman]
SigLevel = Optional TrustAll
Server = https://github.com/darmou/aarch64-apple/releases/download/repo
```

Then:

```bash
sudo pacman -Sy mailspring hexen2
```

Packages are unsigned — `SigLevel = Optional TrustAll` tells pacman to accept
them. Install at your own risk; the PKGBUILDs are in this repo so you can
verify what was built.

## Repo layout

The pacman database and package files live as assets on the `repo` release
(GitHub's 100 MB git limit rules out storing them in the repo itself). The
`pkgbuilds/` directory holds the build recipes for provenance.
