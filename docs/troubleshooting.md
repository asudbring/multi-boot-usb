# Troubleshooting Guide

This guide covers common issues you may encounter when creating or using your multiboot USB drive, along with solutions.

## Table of Contents

1. [Ventoy Installation Issues](#ventoy-installation-issues)
2. [Boot Issues](#boot-issues)
3. [Windows Installation Issues](#windows-installation-issues)
4. [Linux Installation Issues](#linux-installation-issues)
5. [Diagnostic Tool Issues](#diagnostic-tool-issues)
6. [USB Drive Issues](#usb-drive-issues)
7. [Performance Issues](#performance-issues)

## Ventoy Installation Issues

### USB Drive Not Detected

**Symptoms**: `lsblk` doesn't show your USB drive

**Solutions**:
1. Try a different USB port (prefer USB 2.0 ports for compatibility)
2. Check if the USB drive works on another computer
3. Verify the drive isn't physically damaged
4. Check dmesg for errors:
   ```bash
   sudo dmesg | tail -50
   ```

### Permission Denied Error

**Symptoms**: "Permission denied" when running Ventoy installation

**Solutions**:
1. Ensure you're using `sudo`:
   ```bash
   sudo ./install-ventoy.sh /dev/sdX
   ```
2. Check that you're not running from a read-only filesystem
3. Verify you have write permissions to the USB device

### Device is Busy

**Symptoms**: "Device is busy" or "Resource busy" error

**Solutions**:
1. Unmount all partitions on the USB drive:
   ```bash
   sudo umount /dev/sdX*
   ```
2. Close any file managers showing USB drive contents
3. Check for processes using the drive:
   ```bash
   sudo lsof | grep /dev/sdX
   sudo fuser -m /dev/sdX
   ```
4. Kill processes if necessary and retry

### Ventoy Installation Fails

**Symptoms**: Installation starts but fails partway through

**Solutions**:
1. Try the secure boot version:
   ```bash
   sudo ./Ventoy2Disk.sh -i -s /dev/sdX
   ```
2. Verify the USB drive isn't write-protected (check physical switch)
3. Test with a different USB drive
4. Download Ventoy again (file may be corrupted)
5. Check available disk space on your system

## Boot Issues

### USB Drive Not Appearing in Boot Menu

**Symptoms**: USB drive doesn't show up when accessing boot menu

**Solutions**:
1. **Try different USB ports**:
   - Prefer USB 2.0 ports for better compatibility
   - Try front and back panel ports
   
2. **Check BIOS/UEFI settings**:
   - Ensure USB boot is enabled
   - Check boot priority order
   - Disable Fast Boot if enabled
   - Disable Secure Boot temporarily

3. **Format and reinstall Ventoy**:
   ```bash
   sudo ./Ventoy2Disk.sh -I /dev/sdX  # Force reinstall
   ```

### Ventoy Menu Doesn't Appear

**Symptoms**: Computer boots but Ventoy menu doesn't show

**Solutions**:
1. Wait 30-60 seconds (some systems are slow to initialize)
2. Try the other boot mode:
   - If you selected UEFI, try Legacy
   - If you selected Legacy, try UEFI
3. Reinstall Ventoy with different options:
   ```bash
   # Try MBR partition scheme
   sudo ./Ventoy2Disk.sh -i -m /dev/sdX
   ```

### Black Screen After Selecting USB

**Symptoms**: Screen goes black after selecting USB in boot menu

**Solutions**:
1. Press any key (some systems wait for input)
2. Wait 2-3 minutes (initialization can be slow)
3. Try pressing F5 to refresh Ventoy menu
4. Check if the ISO is compatible with Ventoy
5. Try booting the ISO in a different mode (grub2 or memdisk)

### "No Bootable Device" Error

**Symptoms**: Error message about no bootable device

**Solutions**:
1. Verify Ventoy is properly installed:
   ```bash
   lsblk /dev/sdX
   # Should show two partitions
   ```
2. Reinstall Ventoy:
   ```bash
   sudo ./Ventoy2Disk.sh -I /dev/sdX
   ```
3. Check BIOS boot mode matches Ventoy installation
4. Disable Secure Boot in BIOS

## Windows Installation Issues

### Windows 11 TPM/Secure Boot Error

**Symptoms**: "This PC can't run Windows 11" or TPM error

**Solutions**:
1. **Verify ventoy.json is configured** (should be automatic with our config)
2. **Manual bypass method**:
   - At the Windows Setup screen, press Shift+F10
   - Type `regedit` and press Enter
   - Navigate to: `HKEY_LOCAL_MACHINE\SYSTEM\Setup`
   - Create a new key called `LabConfig`
   - Inside LabConfig, create these DWORD values:
     - `BypassTPMCheck` = 1
     - `BypassSecureBootCheck` = 1
     - `BypassRAMCheck` = 1
   - Close Registry Editor and continue installation

3. **Alternative**: Use Rufus to create a modified Windows 11 ISO with bypasses built-in

### Windows Setup Can't Find Drivers

**Symptoms**: "No drives were found" during Windows installation

**Solutions**:
1. **Load USB drivers**:
   - Click "Load driver" in Windows Setup
   - Browse to the USB drive
   - Look for drivers in `sources` or `drivers` folder

2. **Change SATA mode in BIOS**:
   - Enter BIOS settings
   - Find SATA configuration (usually in Advanced)
   - Try switching between AHCI, RAID, and IDE modes
   - AHCI is recommended for modern systems

3. **Use different USB port**:
   - Try USB 2.0 instead of USB 3.0
   - Some systems have driver issues with USB 3.0 during installation

### Windows Installation Freezes

**Symptoms**: Installation stops responding at certain percentage

**Solutions**:
1. Wait 30+ minutes (some stages appear frozen)
2. Disconnect unnecessary peripherals (extra monitors, USB devices)
3. Disable Secure Boot and Fast Boot in BIOS
4. Try a fresh download of the Windows ISO (may be corrupted)
5. Test RAM with MemTest86+ (bad RAM can cause freezes)

### Windows Won't Boot After Installation

**Symptoms**: Installed Windows but it won't boot

**Solutions**:
1. **Check boot order** in BIOS:
   - Ensure the hard drive (not USB) is first
   - Remove USB drive and reboot

2. **Repair boot loader**:
   - Boot Windows ISO again
   - Select "Repair your computer"
   - Choose "Troubleshoot" > "Command Prompt"
   - Run:
     ```cmd
     bootrec /fixmbr
     bootrec /fixboot
     bootrec /rebuildbcd
     ```

3. **UEFI boot repair**:
   ```cmd
   diskpart
   list disk
   select disk 0  (your system disk)
   list vol
   select vol X  (EFI partition, usually 100-500MB, FAT32)
   assign letter=Z
   exit
   
   cd /d Z:\EFI\Microsoft\Boot\
   bootrec /fixboot
   ren BCD BCD.bak
   bcdboot C:\Windows /l en-us /s Z: /f ALL
   ```

## Linux Installation Issues

### ISO Won't Boot

**Symptoms**: Selected Linux ISO but nothing happens

**Solutions**:
1. Try different boot modes:
   - Normal mode (default)
   - GRUB2 mode
   - Memdisk mode
2. Verify ISO checksum (may be corrupted)
3. Re-download ISO from official source
4. Try a different Linux distribution to test if it's ISO-specific

### Blank Screen After Booting Linux ISO

**Symptoms**: Screen goes black or blank after selecting Linux

**Solutions**:
1. **Try nomodeset**:
   - When selecting the ISO, press 'e' to edit boot parameters
   - Add `nomodeset` to the kernel line
   - Press F10 or Ctrl+X to boot

2. **Alternative graphics modes**:
   - Try adding `nouveau.modeset=0` (for Nvidia)
   - Or `i915.modeset=0` (for Intel)
   - Or `radeon.modeset=0` (for AMD)

3. Wait longer (some systems take 2-5 minutes to boot live environment)

### Linux Installer Won't Start

**Symptoms**: Live environment loads but installer won't launch

**Solutions**:
1. Look for installer icon on desktop (double-click)
2. Try launching from application menu
3. Open terminal and run:
   ```bash
   # Ubuntu/Debian
   ubiquity
   
   # CachyOS/Arch with Calamares
   sudo calamares
   
   # Fedora
   liveinst
   ```

### Partition Detection Issues

**Symptoms**: Installer can't see hard drives or partitions

**Solutions**:
1. **Check SATA mode** in BIOS (use AHCI)
2. **Manually partition** using GParted first:
   - Boot GParted Live from Tools folder
   - Create necessary partitions
   - Boot Linux ISO and use manual partitioning
3. **For NVMe drives**:
   - Ensure BIOS has NVMe support enabled
   - Update BIOS if available
4. **RAID configurations**:
   - Disable RAID in BIOS or use AHCI mode
   - Or install `dmraid` in the live environment

### GRUB Won't Install

**Symptoms**: Linux installs but GRUB installation fails

**Solutions**:
1. **Ensure EFI partition exists** (for UEFI systems):
   - 512MB FAT32 partition
   - Mounted at `/boot/efi`

2. **Manual GRUB installation**:
   ```bash
   # UEFI systems
   sudo grub-install --target=x86_64-efi --efi-directory=/boot/efi
   sudo update-grub
   
   # Legacy BIOS
   sudo grub-install /dev/sda  # Your disk, not partition
   sudo update-grub
   ```

3. **Boot repair** from live environment:
   ```bash
   sudo add-apt-repository ppa:yannubuntu/boot-repair
   sudo apt update
   sudo apt install boot-repair
   sudo boot-repair
   ```

## Diagnostic Tool Issues

### MemTest86+ Won't Boot on UEFI

**Symptoms**: MemTest86+ doesn't start on UEFI systems

**Solutions**:
1. MemTest86+ is designed for Legacy BIOS
2. Switch to Legacy boot mode in BIOS
3. Or use MemTest86 (proprietary, UEFI-compatible version)

### GParted Can't Modify Partitions

**Symptoms**: GParted shows error when trying to modify partitions

**Solutions**:
1. Ensure partitions are unmounted
2. Swapoff any swap partitions:
   ```bash
   sudo swapoff -a
   ```
3. Close any file managers or processes using the disk
4. For Windows partitions, disable Fast Startup in Windows first

### Clonezilla Can't Find Network Location

**Symptoms**: Can't save image to network share

**Solutions**:
1. **Test network connection**:
   ```bash
   ping 8.8.8.8
   ```
2. **Verify network share settings**:
   - Ensure SMB/NFS share is accessible
   - Check firewall rules
   - Verify credentials
3. **Use local storage** instead (external HDD)

## USB Drive Issues

### USB Drive Becomes Slow

**Symptoms**: Copying files to USB is very slow

**Solutions**:
1. Use USB 3.0 port with USB 3.0 drive
2. Defragment/optimize (for older drives)
3. Check drive health:
   ```bash
   sudo smartctl -a /dev/sdX
   ```
4. Try different USB cable (if removable)
5. May be sign of drive failure - backup and replace

### Can't Copy Large ISOs

**Symptoms**: Error when copying ISOs larger than 4GB

**Solutions**:
1. This shouldn't happen with Ventoy (uses exFAT)
2. Verify partition is exFAT:
   ```bash
   lsblk -f /dev/sdX1
   ```
3. If FAT32, reinstall Ventoy (it should use exFAT automatically)

### USB Drive Not Recognized After Ventoy Install

**Symptoms**: USB doesn't mount or show in file manager

**Solutions**:
1. Unplug and re-plug USB drive
2. Manually mount:
   ```bash
   sudo mount /dev/sdX1 /mnt
   ```
3. Check partition table:
   ```bash
   sudo fdisk -l /dev/sdX
   ```
4. Reinstall Ventoy if partitions are corrupted

## Performance Issues

### Slow Boot Times

**Symptoms**: Ventoy menu takes long to appear

**Solutions**:
1. **Reduce number of ISOs** (Ventoy scans all files)
2. **Use folder organization** (already implemented)
3. **Disable Secure Boot** (adds verification overhead)
4. **Use USB 3.0** port and drive

### Sluggish Live Environment

**Symptoms**: Linux live environment or tools run slowly

**Solutions**:
1. **Insufficient RAM**:
   - Most live environments need 2GB+ RAM
   - Close unnecessary applications
   
2. **Slow USB drive**:
   - Use faster USB 3.0+ drive
   - Some ISOs support loading to RAM (toram option)

3. **Use toram boot option**:
   - Edit boot parameters
   - Add `toram` to kernel line
   - Requires sufficient RAM (ISO size + 2GB)

## General Troubleshooting Steps

### When Nothing Works

1. **Verify basics**:
   ```bash
   # Check USB drive is detected
   lsblk
   
   # Check Ventoy version
   ls /mnt/ventoy/ventoy/
   
   # Verify ISO checksums
   sha256sum /path/to/iso
   ```

2. **Start fresh**:
   ```bash
   # Reinstall Ventoy from scratch
   sudo ./Ventoy2Disk.sh -I /dev/sdX
   
   # Recreate folder structure
   mkdir -p /mnt/ventoy/ISO/{Windows,Linux,Tools}
   
   # Copy ISOs again
   ```

3. **Test incrementally**:
   - Copy one ISO
   - Test if it boots
   - Add more ISOs one by one
   - Identify problematic ISO

4. **Check Ventoy compatibility**:
   - Visit: https://www.ventoy.net/en/isolist.html
   - Verify your ISOs are listed as compatible
   - Some ISOs may need special configuration

### Getting Help

1. **Ventoy Forums**:
   - https://forums.ventoy.net/

2. **Distribution-Specific Forums**:
   - Ubuntu Forums: https://ubuntuforums.org/
   - Arch Linux Forums: https://bbs.archlinux.org/
   - Linux Questions: https://www.linuxquestions.org/

3. **Check Logs**:
   ```bash
   # System boot logs
   sudo journalctl -b
   
   # Kernel messages
   dmesg
   
   # Ventoy logs (if available)
   cat /ventoy/log.txt
   ```

## Common Error Messages

### "Secure Boot Violation"
- **Solution**: Disable Secure Boot in BIOS or use Ventoy secure boot version

### "No DEFAULT or UI configuration directive found"
- **Solution**: ISO may not be Ventoy-compatible. Try grub2 or memdisk boot mode

### "Missing operating system"
- **Solution**: Reinstall Ventoy, ensure boot flag is set on correct partition

### "BOOTMGR is missing"
- **Solution**: Windows boot issue. Use Windows recovery to rebuild BCD

### "Kernel panic"
- **Solution**: Linux boot issue. Try nomodeset or different kernel parameters

## Preventive Measures

1. **Always verify checksums** before adding ISOs
2. **Keep Ventoy updated** to latest version
3. **Backup your USB** folder structure documentation
4. **Test after major changes** (new ISOs, config updates)
5. **Use quality USB drives** from reputable manufacturers
6. **Keep drive under 80% full** for better performance
7. **Safely eject** always before unplugging

## Advanced Debugging

### Enable Ventoy Debug Mode

1. Press 'F6' at Ventoy menu
2. Enable debug mode
3. Boot ISO and check logs
4. Logs saved to `/ventoy/log.txt`

### Create Ventoy Log for Support

```bash
# Mount USB
mount /dev/sdX1 /mnt

# Copy log
cp /mnt/ventoy/log.txt ~/ventoy-debug.txt

# Include system info
lsblk > ~/ventoy-system-info.txt
uname -a >> ~/ventoy-system-info.txt
```

Submit these logs when asking for help on forums.

## Related Resources

- [Ventoy Documentation](https://www.ventoy.net/en/doc_news.html)
- [Installation Guide](installation-guide.md)
- [Usage Guide](usage-guide.md)
- [ISO Sources](iso-sources.md)
