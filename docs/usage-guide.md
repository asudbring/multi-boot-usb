# Usage Guide

This guide covers how to use your multiboot USB drive to boot, install operating systems, and run diagnostic tools.

## Table of Contents

1. [Booting from the USB Drive](#booting-from-the-usb-drive)
2. [Navigating the Ventoy Menu](#navigating-the-ventoy-menu)
3. [Installing Windows](#installing-windows)
4. [Installing Linux Distributions](#installing-linux-distributions)
5. [Running Diagnostic Tools](#running-diagnostic-tools)
6. [Tips and Best Practices](#tips-and-best-practices)

## Booting from the USB Drive

### Step 1: Insert the USB Drive

Insert your multiboot USB drive into the target computer before powering on or restarting.

### Step 2: Access Boot Menu

Different manufacturers use different keys to access the boot menu:

| Manufacturer | Common Boot Menu Key | BIOS/UEFI Setup Key |
|--------------|---------------------|---------------------|
| Dell         | F12                 | F2                  |
| HP           | F9 or ESC           | F10                 |
| Lenovo       | F12                 | F1 or F2            |
| Acer         | F12                 | F2                  |
| ASUS         | F8 or ESC           | F2 or DEL           |
| MSI          | F11                 | DEL                 |
| Gigabyte     | F12                 | DEL                 |
| Generic/Custom| F12, F11, or ESC   | DEL or F2           |

**Tip**: The key is usually displayed briefly during the POST screen when the computer starts.

### Step 3: Select Your USB Drive

In the boot menu, look for your USB drive. It may be listed as:
- "USB Drive"
- "Removable Device"
- The manufacturer name (e.g., "SanDisk", "Kingston")
- "Ventoy"

**UEFI vs Legacy**:
- If you see two entries for the same USB drive, one may be UEFI and one Legacy
- For modern systems (2012+), choose UEFI
- For older systems, choose Legacy or the non-UEFI option

### Step 4: Ventoy Boot Screen

After selecting the USB drive, you'll see the Ventoy boot menu with your ISOs organized by folder.

## Navigating the Ventoy Menu

### Basic Navigation

- **Arrow Keys**: Navigate up/down through menu items
- **Enter**: Select and boot the highlighted ISO
- **ESC**: Go back to previous menu/folder
- **F1**: View help information
- **F2**: Browse all files on the USB drive
- **F5**: Refresh the menu

### Menu Structure

Your ISOs will be organized in folders:

```
ISO/
├── Linux/
├── Tools/
└── Windows/
```

Navigate into each folder to see the available ISOs.

### Booting an ISO

1. Use arrow keys to highlight the desired ISO
2. Press Enter
3. Ventoy will present boot options:
   - **Boot in normal mode** (recommended)
   - **Boot in grub2 mode**
   - **Boot in memdisk mode**
   
   For most ISOs, select "Boot in normal mode"

## Installing Windows

### Windows 11 / Windows 10

1. **Boot the Windows ISO**
   - Navigate to `ISO/Windows/`
   - Select your Windows 11 or 10 ISO
   - Press Enter and select "Boot in normal mode"

2. **Windows Setup**
   - Select language and keyboard layout
   - Click "Install now"
   - Enter product key (or select "I don't have a product key" to enter later)
   - Select edition (Home, Pro, Enterprise, etc.)
   - Accept license terms

3. **Installation Type**
   - **Upgrade**: Keep files and settings (if upgrading)
   - **Custom**: Clean installation (recommended for new installations)

4. **Disk Partitioning**
   - Select the drive where you want to install Windows
   - **WARNING**: This will erase all data on that drive
   - Click "Next" to begin installation

5. **Installation Process**
   - Windows will copy files, install features, and restart several times
   - The USB drive will remain inserted but won't interfere
   - Installation typically takes 20-45 minutes

6. **Out-of-Box Experience (OOBE)**
   - Select region and keyboard
   - Connect to network (or skip for local account)
   - Create user account
   - Configure privacy settings

**Note**: The Ventoy configuration includes automatic TPM/Secure Boot bypass for Windows 11, so it will install on systems that don't meet the official requirements.

### Windows Server 2025

The installation process is similar to Windows 11:

1. Boot the Windows Server ISO
2. Select "Windows Server 2025 Standard" or "Datacenter" edition
3. Choose "Desktop Experience" or "Server Core"
4. Follow the same partitioning and installation steps
5. Set administrator password during OOBE

## Installing Linux Distributions

### General Linux Installation Process

Most Linux distributions follow a similar installation workflow:

1. **Boot the Linux ISO**
   - Navigate to `ISO/Linux/`
   - Select your desired distribution
   - Boot in normal mode

2. **Live Environment**
   - Most distributions boot into a live desktop environment
   - You can test the distribution before installing
   - Launch the installer (usually an icon on the desktop)

3. **Installation Steps**
   - Select language
   - Configure keyboard layout
   - Connect to Wi-Fi (optional)
   - Choose installation type:
     - **Erase disk and install**: Clean installation
     - **Something else/Manual**: Custom partitioning
   - Create user account
   - Begin installation

4. **Post-Installation**
   - Remove USB drive when prompted
   - Reboot into your new system
   - Install updates

### Distribution-Specific Notes

#### Ubuntu / Kubuntu
- Installer: "Install Ubuntu" icon on desktop
- Duration: 15-30 minutes
- Offers option to install third-party drivers during installation

#### Arch Linux
- Text-based installation (no GUI installer)
- Follow the Arch Wiki installation guide
- Recommended for advanced users
- Use the installation guide at: https://wiki.archlinux.org/title/Installation_guide

#### CachyOS
- GUI installer (Calamares)
- Similar to Ubuntu installation process
- Choose desktop environment during installation
- Duration: 15-25 minutes

#### Debian
- Choose between graphical or text-based installer
- More detailed partitioning options
- Minimal software selection by default
- Duration: 20-40 minutes

#### SystemRescue
- **Not an installable distribution**
- Boots into a rescue environment
- Use for system recovery and maintenance
- Tools available: partitioning, backup, data recovery, etc.

## Running Diagnostic Tools

### MemTest86+

**Purpose**: Test RAM for errors

1. Boot MemTest86+ ISO from `ISO/Tools/`
2. Testing begins automatically
3. Let it run for at least one full pass (several hours)
4. Press ESC to exit
5. **Errors found**: RAM stick may be faulty

**Note**: For UEFI systems, use MemTest86 (proprietary) instead.

### GParted Live

**Purpose**: Partition management, resizing, formatting

1. Boot GParted Live ISO
2. Select default keymap and language
3. Choose graphical mode (default)
4. GParted GUI will launch
5. Select the disk from the top-right dropdown
6. Perform partitioning operations:
   - Resize partitions
   - Create new partitions
   - Format drives
   - Copy partitions
7. Click "Apply" to execute operations
8. Exit and reboot when done

### Clonezilla

**Purpose**: Disk cloning and imaging

1. Boot Clonezilla ISO
2. Select "Clonezilla live (Default settings)"
3. Choose language and keymap
4. Select mode:
   - **device-device**: Clone one disk to another
   - **device-image**: Create/restore disk image
5. Follow the wizard:
   - Select source disk/partition
   - Select destination or image location
   - Confirm and start cloning
6. Duration depends on disk size and speed

**Warning**: Double-check source and destination to avoid data loss!

### HDAT2

**Purpose**: Hard drive diagnostics and testing

1. Boot HDAT2 ISO (Legacy BIOS only)
2. Select the drive to test
3. Available tests:
   - Drive detection and information
   - S.M.A.R.T. status check
   - Surface test (read/write test)
   - Sector repair
4. Follow on-screen prompts

### Ultimate Boot CD (UBCD)

**Purpose**: Collection of diagnostic utilities

1. Boot UBCD ISO
2. Navigate the menu system:
   - BIOS
   - CPU
   - Memory
   - Hard Disk
   - Peripherals
   - System
3. Select the specific tool you need
4. Each tool has its own interface and instructions

## Tips and Best Practices

### Before Installation

- **Backup important data**: Always backup before installing an OS
- **Check system requirements**: Ensure target system meets minimum requirements
- **Have product keys ready**: For Windows installations
- **Know your partitioning scheme**: Decide on disk layout beforehand
- **Disable Secure Boot**: If having boot issues (can re-enable after installation)
- **Disable Fast Startup**: In Windows, for dual-boot scenarios

### During Installation

- **Stay connected to power**: For laptops, plug in the power adapter
- **Don't interrupt**: Let the installation complete without interruption
- **Note partition selections**: Know which disk/partition you're installing to
- **Read carefully**: Pay attention to installation options and warnings

### After Installation

- **Install updates immediately**: Especially for Windows and security patches
- **Install drivers**: Graphics, network, chipset drivers
- **Create recovery media**: For Windows, create a recovery drive
- **Configure backup solution**: Set up regular backups
- **Test functionality**: Ensure everything works correctly

### Dual Boot Considerations

If installing multiple operating systems on one machine:

1. **Install Windows first**, then Linux
   - Linux can detect Windows and add it to GRUB
   - Windows won't detect Linux

2. **Use separate partitions** or separate drives
   - Avoid sharing partitions between OS installations

3. **Keep the USB drive handy**
   - Useful for boot repair if needed

4. **UEFI/GPT recommended** for modern systems
   - Better support for multiple OSes
   - Required for drives >2TB

### Updating Your Multiboot USB

To add or update ISOs:

1. Plug USB into your computer
2. Navigate to the appropriate folder
3. Copy new ISO or replace old one
4. Safely eject

No reconfiguration needed!

## Common Workflows

### Quick Recovery Scenario
```
Problem: System won't boot
1. Boot SystemRescue from USB
2. Use tools to diagnose (check disk, file system)
3. Repair boot loader or recover files
4. Reboot system
```

### Clean Windows Installation
```
1. Boot Windows 11 ISO from USB
2. Choose "Custom installation"
3. Delete all partitions on target disk
4. Install on unallocated space
5. Complete OOBE setup
6. Install drivers and updates
```

### Dual Boot Setup (Windows + Linux)
```
1. Install Windows first (use half the disk)
2. Boot Linux ISO from USB
3. Choose "Install alongside Windows"
4. Complete Linux installation
5. GRUB bootloader will let you choose OS at boot
```

### RAM Testing
```
1. Boot MemTest86+ from USB
2. Let it run overnight (multiple passes)
3. Check for any errors in the morning
4. Replace RAM if errors found
```

## Troubleshooting

For boot issues, installation problems, or errors, see the [Troubleshooting Guide](troubleshooting.md).

## Next Steps

- [Troubleshooting Guide](troubleshooting.md) - Fix common issues
- [ISO Sources](iso-sources.md) - Update your ISOs
- [Installation Guide](installation-guide.md) - Recreate or update your USB
