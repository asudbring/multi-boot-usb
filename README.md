# Multiboot USB with Ventoy

A comprehensive multiboot USB drive solution using Ventoy that allows you to install Windows versions, Linux distributions, and run diagnostic tools from a single USB drive.

## Features

- **Multiple Operating Systems**: Boot and install Windows 11 Pro/Enterprise, Windows Server 2025, and various Linux distributions
- **Diagnostic Tools**: Integrated diagnostic and recovery tools for system maintenance
- **UEFI & Legacy BIOS Support**: Works on both modern and older hardware
- **Easy Maintenance**: Simply copy ISO files to the USB drive - no complex configuration needed
- **Large Capacity Support**: Optimized for 256GB+ USB drives with organized folder structure
- **Windows 11 TPM Bypass**: Automatic workaround for TPM/Secure Boot requirements

## Included Operating Systems

### Windows
- Windows 11 Pro
- Windows 11 Enterprise
- Windows Server 2025

### Linux Distributions (Top DistroWatch Picks)
- **CachyOS** (#1 on DistroWatch) - Performance-optimized Arch-based
- **Linux Mint** (#2) - User-friendly, Ubuntu/Debian-based
- **MX Linux** (#3) - Lightweight, Debian-based
- **Debian** (#4) - Universal OS, rock-solid stability
- **EndeavourOS** (#5) - User-friendly Arch installer
- **Pop!_OS** (#6) - System76's Ubuntu-based powerhouse
- **Manjaro** (#7) - User-friendly Arch derivative
- **Zorin OS** (#8) - Windows-like experience on Linux
- **Fedora** (#9) - Cutting-edge, sponsored by Red Hat
- **Ubuntu/Kubuntu** (#10) - Most popular Linux distribution
- **SystemRescue** - Emergency recovery system
- **Arch Linux** - Rolling-release, DIY base system

### Diagnostic Tools
- MemTest86+ (RAM testing)
- GParted Live (partition management)
- Clonezilla (disk cloning/imaging)
- HDAT2 (hard drive diagnostics)
- Ultimate Boot CD (diagnostic tools collection)

## Quick Start

1. **Install Ventoy to your USB drive**
   ```bash
   cd scripts
   sudo ./install-ventoy.sh /dev/sdX  # Replace sdX with your USB device
   ```

2. **Copy ISO files to the USB drive**
   - Mount the Ventoy partition
   - Copy ISOs into the organized folder structure:
     - `/ISO/Windows/` - Windows installation ISOs
     - `/ISO/Linux/` - Linux distribution ISOs
     - `/ISO/Tools/` - Diagnostic tool ISOs

3. **Configure Ventoy** (optional)
   ```bash
   cp ventoy-config/ventoy.json /path/to/usb/ventoy/
   ```

4. **Boot from the USB drive**
   - Select the USB drive in your BIOS/UEFI boot menu
   - Choose your desired OS or tool from the Ventoy menu

## Documentation

- [Installation Guide](docs/installation-guide.md) - Step-by-step USB creation instructions
- [ISO Sources](docs/iso-sources.md) - Where to download ISOs and verify checksums
- [Usage Guide](docs/usage-guide.md) - How to use the multiboot USB
- [Troubleshooting](docs/troubleshooting.md) - Common issues and solutions

## Project Structure

```
multi-boot-usb/
├── README.md                          # This file
├── docs/
│   ├── installation-guide.md          # USB creation guide
│   ├── usage-guide.md                 # Usage instructions
│   ├── iso-sources.md                 # ISO download sources
│   └── troubleshooting.md             # Troubleshooting guide
├── ventoy-config/
│   ├── ventoy.json                    # Ventoy configuration
│   └── README.md                      # Config documentation
└── scripts/
    ├── install-ventoy.sh              # Ventoy installation script
    ├── download-isos.sh               # ISO download helper
    └── verify-checksums.sh            # ISO verification script
```

## USB Drive Folder Structure

```
USB Drive (Ventoy Partition)/
├── ISO/
│   ├── Windows/
│   │   ├── Win11_Pro_*.iso
│   │   ├── Win11_Enterprise_*.iso
│   │   └── WinServer2025_*.iso
│   ├── Linux/
│   │   ├── linuxmint-*.iso
│   │   ├── MX-*.iso
│   │   ├── EndeavourOS-*.iso
│   │   ├── pop-os_*.iso
│   │   ├── manjaro-*.iso
│   │   ├── Zorin-OS-*.iso
│   │   ├── Fedora-*.iso
│   │   ├── ubuntu-*.iso
│   │   ├── cachyos-*.iso
│   │   ├── systemrescue-*.iso
│   │   ├── debian-*.iso
│   │   └── archlinux-*.iso
│   └── Tools/
│       ├── memtest86+-*.iso
│       ├── gparted-live-*.iso
│       ├── clonezilla-*.iso
│       ├── hdat2-*.iso
│       └── ubcd-*.iso
└── ventoy/
    └── ventoy.json                    # Ventoy configuration
```

## Requirements

- USB drive: 256GB+ recommended (minimum 64GB)
- CachyOS or any Linux distribution for creating the USB
- ISO files for desired operating systems and tools
- Target computer with UEFI or Legacy BIOS support

## System Requirements for Target Machines

- **Windows 11**: 64-bit processor, 4GB+ RAM, 64GB+ storage (TPM bypass enabled)
- **Windows Server 2025**: Similar to Windows 11 requirements
- **Linux Distributions**: Varies by distro (generally 2GB+ RAM, 20GB+ storage)
- **Diagnostic Tools**: Minimal requirements (most run from RAM)

## Security Considerations

- Always verify ISO checksums before use (see [ISO Sources](docs/iso-sources.md))
- Download ISOs only from official sources
- Keep your USB drive updated with latest security patches
- The Windows 11 TPM bypass is for compatibility, not to circumvent security on production systems

## License

This project contains configuration files and documentation. The actual operating systems and tools are subject to their respective licenses.

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests for:
- Additional OS/tool recommendations
- Configuration improvements
- Documentation updates
- Bug fixes

## Acknowledgments

- [Ventoy](https://www.ventoy.net/) - The excellent multiboot USB solution
- All the open-source projects included in this multiboot USB
