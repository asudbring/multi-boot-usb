# Scripts Directory

This directory contains helper scripts for setting up and maintaining your multiboot USB drive.

## Available Scripts

### 1. install-ventoy.sh

Automates the Ventoy installation process on your USB drive.

**Usage:**
```bash
sudo ./install-ventoy.sh /dev/sdX
```

**What it does:**
- Downloads latest Ventoy release
- Verifies the download
- Installs Ventoy to your USB drive
- Creates the folder structure for ISOs
- Provides clear prompts and warnings

**Requirements:**
- Root/sudo access
- USB drive connected
- wget or curl installed

**Warning:** This will erase all data on the target USB drive!

---

### 2. download-isos.sh

Interactive helper for downloading ISOs from official sources.

**Usage:**
```bash
./download-isos.sh
```

**What it does:**
- Prompts for which ISOs you want to download
- Opens official download pages in your browser
- Downloads ISOs where possible (e.g., Arch Linux)
- Organizes downloads into appropriate folders
- Provides download instructions for Windows ISOs

**Requirements:**
- Internet connection
- wget or curl (for automatic downloads)
- Web browser (for manual downloads)

**Note:** Many ISOs require manual download due to licensing or download restrictions.

---

### 3. verify-checksums.sh

Verifies ISO file integrity using SHA256 checksums.

**Usage:**

Calculate hash only:
```bash
./verify-checksums.sh /path/to/file.iso
```

Verify against known hash:
```bash
./verify-checksums.sh /path/to/file.iso abc123def456...
```

Verify using checksum file:
```bash
./verify-checksums.sh /path/to/file.iso -f SHA256SUMS
```

Verify all ISOs in a directory:
```bash
./verify-checksums.sh -d ~/Downloads/multiboot-isos/Linux
```

**What it does:**
- Calculates SHA256 hash of ISO files
- Compares against provided hash
- Verifies against checksum files
- Batch verifies all ISOs in a directory

**Requirements:**
- sha256sum command (part of coreutils)

---

## Quick Start Workflow

### Creating a New Multiboot USB

1. **Install Ventoy:**
   ```bash
   sudo ./install-ventoy.sh /dev/sdX
   ```

2. **Download ISOs:**
   ```bash
   ./download-isos.sh
   ```

3. **Verify ISOs:**
   ```bash
   ./verify-checksums.sh ~/Downloads/multiboot-isos/Linux/ubuntu-24.04-desktop-amd64.iso
   ```

4. **Copy ISOs to USB:**
   ```bash
   # Mount USB drive (usually auto-mounts)
   cp ~/Downloads/multiboot-isos/Linux/*.iso /path/to/usb/ISO/Linux/
   cp ~/Downloads/multiboot-isos/Tools/*.iso /path/to/usb/ISO/Tools/
   cp ~/Downloads/multiboot-isos/Windows/*.iso /path/to/usb/ISO/Windows/
   ```

5. **Copy Ventoy config:**
   ```bash
   cp ../ventoy-config/ventoy.json /path/to/usb/ventoy/
   ```

6. **Safely eject and test!**

---

## Script Permissions

All scripts should be executable. If not, make them executable:

```bash
chmod +x install-ventoy.sh
chmod +x download-isos.sh
chmod +x verify-checksums.sh
```

## Troubleshooting

### "Permission denied" when running scripts

Make the script executable:
```bash
chmod +x script-name.sh
```

### "Command not found" errors

Install required dependencies:
```bash
# For CachyOS/Arch
sudo pacman -S wget curl coreutils

# For Ubuntu/Debian
sudo apt install wget curl coreutils

# For Fedora
sudo dnf install wget curl coreutils
```

### Scripts won't run

Ensure you're in the scripts directory:
```bash
cd /path/to/multi-boot-usb/scripts
```

Or use full path:
```bash
/path/to/multi-boot-usb/scripts/install-ventoy.sh
```

## Safety Features

### install-ventoy.sh Safety Features:
- Requires explicit confirmation before erasing USB
- Validates device path
- Prevents installation on system drive
- Shows device information before installation
- Color-coded warnings and errors

### verify-checksums.sh Safety Features:
- Supports multiple verification methods
- Clear pass/fail indicators
- Warns when checksum not provided
- Batch verification support

### download-isos.sh Safety Features:
- Organized download structure
- Opens official sources only
- Warns about manual downloads
- Provides checksum verification reminders

## Advanced Usage

### Custom Ventoy Version

Edit `install-ventoy.sh` and change the version:
```bash
VENTOY_VERSION="1.0.99"  # Change to desired version
```

### Custom Download Directory

Edit `download-isos.sh` and change:
```bash
DOWNLOAD_DIR="${HOME}/Downloads/multiboot-isos"  # Change path
```

### Automated Workflows

Chain scripts together:
```bash
# Download and verify all Arch Linux ISOs
./download-isos.sh  # Select Arch Linux
./verify-checksums.sh -d ~/Downloads/multiboot-isos/Linux/
```

## Contributing

If you improve these scripts or create new ones, please contribute:
1. Test thoroughly
2. Add comments and documentation
3. Follow the existing style
4. Submit a pull request

## Related Documentation

- [Installation Guide](../docs/installation-guide.md) - Detailed USB creation guide
- [ISO Sources](../docs/iso-sources.md) - Official ISO download links
- [Troubleshooting](../docs/troubleshooting.md) - Common issues and solutions

## License

These scripts are provided as-is for personal and educational use.
