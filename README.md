# arm64-pacman

A small personal pacman repo of aarch64 packages I built on Arch Linux ARM /
Omarchy, so they don't have to be compiled from source every time.

## Packages

| Package   | Version | Source |
|-----------|---------|--------|
| mailspring | 2.0.3-1 | Built from the AUR [`mailspring`](https://aur.archlinux.org/packages/mailspring) PKGBUILD (included here for reference) |

## Usage

Add to `/etc/pacman.conf`:

```ini
[arm64-pacman]
SigLevel = Optional TrustAll
Server = https://github.com/darmou/arm64-pacman/releases/download/repo
```

Then:

```bash
sudo pacman -Sy mailspring
```

Packages are unsigned — `SigLevel = Optional TrustAll` tells pacman to accept
them. Install at your own risk; the PKGBUILD is in this repo so you can verify
what was built.
