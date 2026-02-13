# Added Linux Distributions

Based on DistroWatch's Top 10 ranking (last 12 months), the following distributions have been added to the multiboot USB documentation:

## New Additions

### 1. Linux Mint (#2 on DistroWatch - 2,648 HPD)
- **Base**: Debian/Ubuntu LTS
- **Website**: https://linuxmint.com/download.php
- **Size**: ~2.5-3 GB
- **Why**: Most user-friendly Linux distribution, excellent for Windows switchers
- **Desktop**: Cinnamon (default), MATE, Xfce

### 2. MX Linux (#3 on DistroWatch - 1,964 HPD)
- **Base**: Debian Stable + antiX
- **Website**: https://mxlinux.org/download-links/
- **Size**: ~1.5-2 GB
- **Why**: Lightweight, fast, works great on older hardware
- **Desktop**: Xfce (flagship), KDE Plasma, Fluxbox

### 3. EndeavourOS (#5 on DistroWatch - 1,452 HPD)
- **Base**: Arch Linux
- **Website**: https://endeavouros.com/latest-release/
- **Size**: ~2-2.5 GB
- **Why**: User-friendly Arch installer with helpful community
- **Desktop**: Multiple options during installation

### 4. Pop!_OS (#6 on DistroWatch - 1,363 HPD)
- **Base**: Ubuntu LTS
- **Website**: https://pop.system76.com/
- **Size**: ~2.5-3 GB
- **Why**: Excellent for gaming and development, automatic GPU driver support
- **Desktop**: COSMIC (custom GNOME-based)

### 5. Manjaro (#7 on DistroWatch - 1,130 HPD)
- **Base**: Arch Linux
- **Website**: https://manjaro.org/download/
- **Size**: ~3-4 GB
- **Why**: User-friendly Arch with curated packages and easy installation
- **Desktop**: KDE Plasma, GNOME, Xfce

### 6. Zorin OS (#8 on DistroWatch - 1,085 HPD)
- **Base**: Ubuntu LTS
- **Website**: https://zorin.com/os/download/
- **Size**: ~2.5-3 GB
- **Why**: Designed to look like Windows, perfect for newcomers
- **Desktop**: Custom GNOME-based with Windows-like layout

### 7. Fedora (#9 on DistroWatch - 1,063 HPD)
- **Base**: Independent (Red Hat sponsored)
- **Website**: https://fedoraproject.org/workstation/download
- **Size**: ~2-2.5 GB
- **Why**: Cutting-edge technology, latest software, sponsored by Red Hat
- **Desktop**: GNOME (Workstation edition)

## Already Included (from original list)

- **CachyOS** (#1 - 3,922 HPD) - Already in the list ✓
- **Debian** (#4 - 1,579 HPD) - Already in the list ✓
- **Ubuntu/Kubuntu** (#10 - 1,063 HPD) - Already in the list ✓

Plus additional distros:
- SystemRescue - Emergency recovery
- Arch Linux - Rolling-release base system

## Updated Files

1. **docs/iso-sources.md** - Added detailed download instructions for all 7 new distributions
2. **README.md** - Updated to show all distributions with DistroWatch rankings
3. **README.md** - Updated folder structure examples to include new ISOs

## Total Linux Distributions: 12

The multiboot USB now includes a comprehensive selection covering:
- **Beginner-friendly**: Linux Mint, Zorin OS, Pop!_OS, Ubuntu
- **Intermediate**: MX Linux, Manjaro, Fedora, Debian
- **Advanced**: CachyOS, EndeavourOS, Arch Linux
- **Recovery**: SystemRescue

## Storage Requirements

With all distributions included, you'll need:
- **Minimum USB size**: 128GB (with basic selection)
- **Recommended**: 256GB+ (for all distros + Windows + tools)

### Estimated Sizes:
- Windows (3 editions): ~22 GB
- Linux (12 distros): ~30-35 GB
- Tools (5 utilities): ~2-3 GB
- **Total**: ~55-60 GB minimum

## Next Steps

To download the new distributions:

1. Visit the download links in `docs/iso-sources.md`
2. Download ISOs for the distributions you want
3. Verify checksums using `scripts/verify-checksums.sh`
4. Copy to `~/Downloads/multiboot-isos/Linux/`
5. Transfer to USB drive under `/ISO/Linux/`

## DistroWatch Rankings Reference

Rankings as of February 13, 2026 (12-month average):

1. CachyOS - 3,922 HPD
2. Linux Mint - 2,648 HPD
3. MX Linux - 1,964 HPD
4. Debian - 1,579 HPD
5. EndeavourOS - 1,452 HPD
6. Pop!_OS - 1,363 HPD
7. Manjaro - 1,130 HPD
8. Zorin OS - 1,085 HPD
9. Fedora - 1,063 HPD
10. Ubuntu - 1,063 HPD

(HPD = Hits Per Day on DistroWatch.com)
