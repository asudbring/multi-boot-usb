# ISO Sources and Download Links

This document provides official download sources for all operating systems and tools included in the multiboot USB, along with checksum verification instructions.

## Important Notes

- **Always download from official sources** to ensure security and authenticity
- **Verify checksums** before adding ISOs to your USB drive
- **Keep ISOs updated** regularly for security patches
- ISO file sizes are approximate and may change with updates

## Windows ISOs

### Windows 11 Pro and Enterprise

**Official Sources**:
1. **Microsoft Software Download** (Windows 11)
   - URL: https://www.microsoft.com/software-download/windows11
   - Direct ISO download available
   - Size: ~5-6 GB per edition

2. **Microsoft Volume Licensing Service Center (VLSC)**
   - URL: https://www.microsoft.com/licensing/servicecenter
   - For Enterprise editions with volume licensing
   - Requires account access

3. **Visual Studio Subscriptions** (formerly MSDN)
   - URL: https://my.visualstudio.com/downloads
   - Multiple editions available
   - Requires subscription

4. **Windows Media Creation Tool**
   - Alternative method to create ISO
   - Can be run in Windows 11 VM
   - Download from Microsoft's official page

**Verification**:
```bash
# After download, verify with SHA256
sha256sum Win11_*.iso

# Compare with hash from Microsoft's download page
```

### Windows Server 2025

**Official Sources**:
1. **Microsoft Evaluation Center**
   - URL: https://www.microsoft.com/en-us/evalcenter/evaluate-windows-server-2025
   - 180-day evaluation version
   - Size: ~5-6 GB

2. **Volume Licensing Service Center**
   - For full licensed versions
   - Requires volume licensing agreement

**Verification**:
```bash
sha256sum WinServer2025_*.iso
# Compare with Microsoft's published hash
```

## Linux Distributions

### Ubuntu / Kubuntu

**Official Source**:
- URL: https://ubuntu.com/download/desktop
- Kubuntu URL: https://kubuntu.org/getkubuntu/
- Recommended: Latest LTS (Long Term Support) version
- Size: ~3-4 GB

**Direct Download Examples**:
```bash
# Ubuntu 24.04 LTS (example)
wget https://releases.ubuntu.com/24.04/ubuntu-24.04-desktop-amd64.iso

# Kubuntu 24.04 LTS
wget https://cdimage.ubuntu.com/kubuntu/releases/24.04/release/kubuntu-24.04-desktop-amd64.iso
```

**Verification**:
```bash
# Download checksum file
wget https://releases.ubuntu.com/24.04/SHA256SUMS
wget https://releases.ubuntu.com/24.04/SHA256SUMS.gpg

# Verify signature
gpg --keyserver hkp://keyserver.ubuntu.com --recv-keys 0x843938DF228D22F7B3742BC0D94AA3F0EFE21092
gpg --verify SHA256SUMS.gpg SHA256SUMS

# Check ISO hash
sha256sum -c SHA256SUMS 2>&1 | grep ubuntu-24.04-desktop-amd64.iso
```

### CachyOS

**Official Source**:
- URL: https://cachyos.org/download/
- Multiple desktop environments available
- Size: ~2-3 GB

**Download**:
```bash
# Check the website for latest version
wget https://mirror.cachyos.org/ISO/cachyos-*.iso
```

**Verification**:
```bash
# Download checksum from CachyOS download page
sha256sum cachyos-*.iso
# Compare with published checksum
```

### SystemRescue

**Official Source**:
- URL: https://www.system-rescue.org/Download/
- Size: ~800 MB - 1 GB

**Download**:
```bash
wget https://sourceforge.net/projects/systemrescuecd/files/sysresccd-x86/*/systemrescue-*.iso
```

**Verification**:
```bash
# Download checksum file from SystemRescue download page
sha256sum systemrescue-*.iso
```

### Debian

**Official Source**:
- URL: https://www.debian.org/distrib/
- Recommended: Latest stable release
- Size: ~3-4 GB (full DVD) or ~400-600 MB (netinst)

**Download**:
```bash
# Debian 12 (Bookworm) - example
wget https://cdimage.debian.org/debian-cd/current/amd64/iso-dvd/debian-12.*-amd64-DVD-1.iso
```

**Verification**:
```bash
# Download checksums
wget https://cdimage.debian.org/debian-cd/current/amd64/iso-dvd/SHA256SUMS
wget https://cdimage.debian.org/debian-cd/current/amd64/iso-dvd/SHA256SUMS.sign

# Verify
sha256sum -c SHA256SUMS 2>&1 | grep debian-12.*-amd64-DVD-1.iso
```

### Arch Linux

**Official Source**:
- URL: https://archlinux.org/download/
- Size: ~800 MB - 1 GB

**Download**:
```bash
# Use a mirror from the official mirror list
wget https://geo.mirror.pkgbuild.com/iso/latest/archlinux-x86_64.iso
```

**Verification**:
```bash
# Download checksums and signature
wget https://geo.mirror.pkgbuild.com/iso/latest/sha256sums.txt
wget https://geo.mirror.pkgbuild.com/iso/latest/sha256sums.txt.sig

# Verify
sha256sum -c sha256sums.txt 2>&1 | grep archlinux-x86_64.iso
```

### Linux Mint

**Official Source**:
- URL: https://linuxmint.com/download.php
- Recommended: Cinnamon Edition (most popular)
- Size: ~2.5-3 GB

**Download**:
```bash
# Linux Mint 22.1 Cinnamon (example - check website for latest)
wget https://mirrors.layeronline.com/linuxmint/stable/22.1/linuxmint-22.1-cinnamon-64bit.iso
```

**Verification**:
```bash
# Download checksum from Linux Mint download page
sha256sum linuxmint-22.1-cinnamon-64bit.iso
# Compare with hash on official download page
```

### MX Linux

**Official Source**:
- URL: https://mxlinux.org/download-links/
- Desktop options: Xfce (flagship), KDE, Fluxbox
- Size: ~1.5-2 GB

**Download**:
```bash
# MX Linux (check website for latest version)
wget https://sourceforge.net/projects/mx-linux/files/Final/Xfce/MX-*_x64.iso
```

**Verification**:
```bash
# Download md5sum from MX Linux download page
md5sum MX-*_x64.iso
```

### EndeavourOS

**Official Source**:
- URL: https://endeavouros.com/latest-release/
- Arch-based with easy installer
- Size: ~2-2.5 GB

**Download**:
```bash
# EndeavourOS (check for latest version)
wget https://github.com/endeavouros-team/ISO/releases/download/*/EndeavourOS_*.iso
```

**Verification**:
```bash
# Download checksum from GitHub releases page
sha256sum EndeavourOS_*.iso
```

### Pop!_OS

**Official Source**:
- URL: https://pop.system76.com/
- Choose: Intel/AMD or NVIDIA version
- Size: ~2.5-3 GB

**Download**:
```bash
# Pop!_OS Intel/AMD version (check for latest)
wget https://iso.pop-os.org/*/amd64/intel/*/pop-os_*_amd64_intel_*.iso

# Pop!_OS NVIDIA version
wget https://iso.pop-os.org/*/amd64/nvidia/*/pop-os_*_amd64_nvidia_*.iso
```

**Verification**:
```bash
# Download SHA256 checksum from Pop!_OS download page
sha256sum pop-os_*.iso
```

### Manjaro

**Official Source**:
- URL: https://manjaro.org/download/
- Desktop options: KDE Plasma, GNOME, Xfce
- Size: ~3-4 GB

**Download**:
```bash
# Manjaro KDE (example - check website for latest)
wget https://download.manjaro.org/kde/*/manjaro-kde-*-minimal-x86_64.iso
```

**Verification**:
```bash
# Download checksums from Manjaro download page
sha256sum manjaro-kde-*-minimal-x86_64.iso
```

### Zorin OS

**Official Source**:
- URL: https://zorin.com/os/download/
- Free editions: Core and Lite
- Size: ~2.5-3 GB

**Download**:
- Manual download from website (requires form submission)
- Choose between Core (modern) and Lite (lightweight)

**Verification**:
```bash
# Checksum provided on download page
sha256sum Zorin-OS-*.iso
```

### Fedora

**Official Source**:
- URL: https://fedoraproject.org/workstation/download
- Desktop: Workstation edition
- Size: ~2-2.5 GB

**Download**:
```bash
# Fedora Workstation (check for latest version)
wget https://download.fedoraproject.org/pub/fedora/linux/releases/*/Workstation/x86_64/iso/Fedora-Workstation-Live-x86_64-*.iso
```

**Verification**:
```bash
# Download CHECKSUM file
wget https://download.fedoraproject.org/pub/fedora/linux/releases/*/Workstation/x86_64/iso/Fedora-Workstation-*-CHECKSUM

# Verify
sha256sum -c Fedora-Workstation-*-CHECKSUM 2>&1 | grep Fedora-Workstation-Live
```

## Diagnostic Tools

### MemTest86+

**Official Source**:
- URL: https://www.memtest.org/
- Size: ~10-50 MB

**Download**:
```bash
# Download the ISO version (not UEFI)
wget https://www.memtest.org/download/*/memtest86+-*.iso.gz
gunzip memtest86+-*.iso.gz
```

**Note**: MemTest86+ is open source. For UEFI systems, consider MemTest86 (proprietary, free version available).

### GParted Live

**Official Source**:
- URL: https://gparted.org/download.php
- Size: ~400-500 MB

**Download**:
```bash
wget https://sourceforge.net/projects/gparted/files/gparted-live-stable/*/gparted-live-*-amd64.iso
```

**Verification**:
```bash
# Download CHECKSUMS from GParted download page
sha256sum gparted-live-*-amd64.iso
```

### Clonezilla

**Official Source**:
- URL: https://clonezilla.org/downloads.php
- Choose: "amd64" architecture, "iso" file type
- Size: ~300-400 MB

**Download**:
```bash
wget https://sourceforge.net/projects/clonezilla/files/clonezilla_live_stable/*/clonezilla-live-*-amd64.iso
```

**Verification**:
```bash
# Check MD5/SHA256 on download page
sha256sum clonezilla-live-*-amd64.iso
```

### HDAT2

**Official Source**:
- URL: https://www.hdat2.com/download.html
- Size: ~10-20 MB

**Download**:
- Manual download from website
- Choose ISO version for bootable USB

**Note**: HDAT2 is primarily DOS-based. Works in Legacy BIOS mode.

### Ultimate Boot CD (UBCD)

**Official Source**:
- URL: https://www.ultimatebootcd.com/download.html
- Size: ~400-500 MB

**Download**:
```bash
wget https://www.ultimatebootcd.com/download/ubcd*.iso
```

**Verification**:
- Check MD5 hash provided on download page

## Checksum Verification Script

You can use the included script to verify checksums:

```bash
cd scripts
./verify-checksums.sh /path/to/iso/file.iso <expected_sha256_hash>
```

## Download Helper Script

To streamline downloading multiple ISOs:

```bash
cd scripts
./download-isos.sh
```

This script will:
1. Prompt you for which ISOs to download
2. Download from official mirrors
3. Verify checksums automatically
4. Organize files into the correct folder structure

## Keeping ISOs Updated

### Recommended Update Schedule:

- **Windows**: Check monthly for security updates
- **Linux distributions**: 
  - Rolling release (Arch, CachyOS): Monthly
  - Point release (Ubuntu LTS, Debian): Every 6 months or when new point release available
- **Diagnostic tools**: Every 6-12 months

### Quick Update Process:

1. Check for new versions on official websites
2. Download new ISO
3. Verify checksum
4. Replace old ISO on USB drive with new one
5. Delete old ISO to save space

## File Naming Conventions

For easy organization and version tracking, consider naming your ISOs:

```
Windows/
  ├── Win11_23H2_Pro_x64_2024-02.iso
  ├── Win11_23H2_Enterprise_x64_2024-02.iso
  └── WinServer2025_Standard_x64.iso

Linux/
  ├── ubuntu-24.04-desktop-amd64.iso
  ├── kubuntu-24.04-desktop-amd64.iso
  ├── linuxmint-22.1-cinnamon-64bit.iso
  ├── MX-23-amd64.iso
  ├── EndeavourOS-x86_64.iso
  ├── pop-os_22.04_amd64_intel.iso
  ├── manjaro-kde-24.0-minimal-x86_64.iso
  ├── Zorin-OS-17-Core-64-bit.iso
  ├── Fedora-Workstation-Live-x86_64-41.iso
  ├── cachyos-desktop-2024.02.01-x86_64.iso
  ├── systemrescue-11.00-amd64.iso
  ├── debian-12.5.0-amd64-DVD-1.iso
  └── archlinux-2024.02.01-x86_64.iso

Tools/
  ├── memtest86+-6.20.iso
  ├── gparted-live-1.5.0-6-amd64.iso
  ├── clonezilla-live-3.1.2-22-amd64.iso
  ├── hdat2_7.1.iso
  └── ubcd539.iso
```

## Legal and Licensing Notes

- **Windows**: Requires valid license for installation and use
- **Windows Evaluation**: Free to download, 180-day trial period
- **Linux distributions**: Free and open source (check individual licenses)
- **Diagnostic tools**: Mostly open source or freeware (check individual licenses)

Always comply with software license agreements and terms of service.

## Additional Resources

- [Ventoy Documentation](https://www.ventoy.net/en/doc_news.html)
- [DistroWatch](https://distrowatch.com/) - Track Linux distribution releases
- [Microsoft Download Center](https://www.microsoft.com/en-us/download)

## Next Steps

After downloading ISOs:
1. Verify all checksums
2. Copy to USB drive following [Installation Guide](installation-guide.md)
3. Test boot with [Usage Guide](usage-guide.md)
