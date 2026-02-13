# Installation Guide

This guide will walk you through creating your multiboot USB drive using Ventoy on CachyOS.

## Prerequisites

- USB drive with 256GB+ capacity (minimum 64GB)
- CachyOS or any Linux distribution
- Root/sudo access
- Internet connection for downloading Ventoy and ISOs

## Step 1: Backup Your USB Drive

**WARNING**: Installing Ventoy will completely erase all data on your USB drive.

Before proceeding, backup any important data from your USB drive.

## Step 2: Identify Your USB Drive

Insert your USB drive and identify its device name:

```bash
lsblk
```

Look for your USB drive in the output. It will typically be `/dev/sdb`, `/dev/sdc`, etc. (NOT `/dev/sda` which is usually your main system drive).

Example output:
```
NAME   MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
sda      8:0    0   1TB  0 disk 
├─sda1   8:1    0   512M  0 part /boot/efi
└─sda2   8:2    0   999G  0 part /
sdb      8:16   1   256G  0 part          <-- This is your USB drive
```

**IMPORTANT**: Double-check you have the correct device. Using the wrong device will erase that drive!

## Step 3: Install Ventoy

### Option A: Using the Automated Script (Recommended)

```bash
cd scripts
sudo ./install-ventoy.sh /dev/sdX  # Replace sdX with your USB device (e.g., /dev/sdb)
```

The script will:
1. Download the latest Ventoy release
2. Verify the checksum
3. Extract and install Ventoy to your USB drive
4. Configure for UEFI and Legacy BIOS support

### Option B: Manual Installation

1. **Download Ventoy**

```bash
cd ~/Downloads
wget https://github.com/ventoy/Ventoy/releases/download/v1.0.99/ventoy-1.0.99-linux.tar.gz
```

2. **Verify the download** (optional but recommended)

Check the SHA256 hash on the [Ventoy releases page](https://github.com/ventoy/Ventoy/releases).

```bash
sha256sum ventoy-1.0.99-linux.tar.gz
```

3. **Extract Ventoy**

```bash
tar -xzf ventoy-1.0.99-linux.tar.gz
cd ventoy-1.0.99
```

4. **Install Ventoy to USB**

**Standard installation** (creates one partition for ISOs):
```bash
sudo ./Ventoy2Disk.sh -i /dev/sdX  # Replace sdX with your device
```

**With secure boot support**:
```bash
sudo ./Ventoy2Disk.sh -i -s /dev/sdX
```

5. **Confirm the installation**

Type `y` when prompted to confirm you want to install Ventoy.

## Step 4: Verify Ventoy Installation

After installation, your USB drive should have two partitions:

```bash
lsblk /dev/sdX
```

Expected output:
```
NAME   MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
sdX      8:16   1   256G  0 disk
├─sdX1   8:17   1   255G  0 part          <-- Ventoy partition (exFAT)
└─sdX2   8:18   1    32M  0 part          <-- Ventoy boot partition
```

## Step 5: Create Folder Structure

Mount the Ventoy partition (it will usually auto-mount, or mount it manually):

```bash
# If not auto-mounted:
sudo mkdir -p /mnt/ventoy
sudo mount /dev/sdX1 /mnt/ventoy
```

Create the organized folder structure for ISOs:

```bash
cd /mnt/ventoy  # Or wherever your USB is mounted
mkdir -p ISO/Windows ISO/Linux ISO/Tools ventoy
```

## Step 6: Configure Ventoy

Copy the Ventoy configuration file to enable advanced features:

```bash
# From the repository root
cp ventoy-config/ventoy.json /mnt/ventoy/ventoy/
```

This configuration enables:
- Windows 11 TPM/Secure Boot bypass
- Menu categorization
- Custom boot options

## Step 7: Copy ISO Files

Copy your ISO files into the appropriate folders:

### Windows ISOs
```bash
cp /path/to/Win11_Pro.iso /mnt/ventoy/ISO/Windows/
cp /path/to/Win11_Enterprise.iso /mnt/ventoy/ISO/Windows/
cp /path/to/WinServer2025.iso /mnt/ventoy/ISO/Windows/
```

### Linux ISOs
```bash
cp /path/to/ubuntu-*.iso /mnt/ventoy/ISO/Linux/
cp /path/to/cachyos-*.iso /mnt/ventoy/ISO/Linux/
cp /path/to/systemrescue-*.iso /mnt/ventoy/ISO/Linux/
cp /path/to/debian-*.iso /mnt/ventoy/ISO/Linux/
cp /path/to/archlinux-*.iso /mnt/ventoy/ISO/Linux/
```

### Diagnostic Tools
```bash
cp /path/to/memtest86+-*.iso /mnt/ventoy/ISO/Tools/
cp /path/to/gparted-live-*.iso /mnt/ventoy/ISO/Tools/
cp /path/to/clonezilla-*.iso /mnt/ventoy/ISO/Tools/
cp /path/to/hdat2-*.iso /mnt/ventoy/ISO/Tools/
cp /path/to/ubcd-*.iso /mnt/ventoy/ISO/Tools/
```

**Note**: See [ISO Sources](iso-sources.md) for download links and checksum verification.

## Step 8: Safely Unmount

After copying all ISOs, safely unmount the USB drive:

```bash
sync  # Ensure all writes are complete
sudo umount /mnt/ventoy
```

You can also use your file manager to safely eject the drive.

## Step 9: Test Your USB Drive

1. Restart your computer
2. Enter your BIOS/UEFI boot menu (usually F12, F11, F8, or ESC during boot)
3. Select your USB drive as the boot device
4. You should see the Ventoy boot menu with all your ISOs organized by folder

## Updating ISOs

To add or update ISOs in the future:

1. Mount the USB drive
2. Navigate to the appropriate folder (`ISO/Windows`, `ISO/Linux`, or `ISO/Tools`)
3. Copy new ISO files or replace existing ones
4. Unmount the drive

No need to reinstall Ventoy or reconfigure anything!

## Partition Scheme Details

Ventoy creates a partition scheme that works with both UEFI and Legacy BIOS:

- **Partition 1 (Ventoy)**: exFAT format, contains your ISO files
  - Size: Most of your USB drive (e.g., 255GB on a 256GB drive)
  - Mount point: Where you copy ISO files
  
- **Partition 2 (VTOYEFI)**: Contains Ventoy boot files
  - Size: 32MB
  - Format: FAT16
  - Do not modify this partition

## Optional: Creating an Additional Data Partition

If you want to use part of your USB drive for regular file storage:

**Note**: This requires using Ventoy's official method or manual partitioning before Ventoy installation. See [Ventoy documentation](https://www.ventoy.net/) for advanced partitioning options.

## Troubleshooting Installation

### USB drive not detected
- Try a different USB port
- Check if the USB drive is functional on another computer
- Verify the drive isn't write-protected

### Ventoy installation fails
- Ensure you're using `sudo` (root privileges)
- Verify the correct device name (double-check with `lsblk`)
- Unmount any mounted partitions on the USB drive first:
  ```bash
  sudo umount /dev/sdX*
  ```

### Secure Boot issues
- Install Ventoy with secure boot support: `sudo ./Ventoy2Disk.sh -i -s /dev/sdX`
- Or disable Secure Boot in your BIOS/UEFI settings

For more troubleshooting, see [Troubleshooting Guide](troubleshooting.md).

## Next Steps

- [Download ISOs](iso-sources.md) - Get the operating system and tool ISOs
- [Usage Guide](usage-guide.md) - Learn how to use your multiboot USB
- [Troubleshooting](troubleshooting.md) - Fix common issues
