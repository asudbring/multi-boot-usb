#!/bin/bash

# Ventoy Installation Script for Multiboot USB
# This script automates the download and installation of Ventoy on a USB drive
# Usage: sudo ./install-ventoy.sh /dev/sdX (where sdX is your USB device)

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Ventoy version to download (update this as needed)
VENTOY_VERSION="1.0.99"
VENTOY_URL="https://github.com/ventoy/Ventoy/releases/download/v${VENTOY_VERSION}/ventoy-${VENTOY_VERSION}-linux.tar.gz"
VENTOY_DIR="ventoy-${VENTOY_VERSION}"
DOWNLOAD_DIR="/tmp/ventoy-install"

# Function to print colored messages
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to check if running as root
check_root() {
    if [ "$EUID" -ne 0 ]; then
        print_error "This script must be run as root (use sudo)"
        exit 1
    fi
}

# Function to validate device
validate_device() {
    local device=$1
    
    if [ -z "$device" ]; then
        print_error "No device specified"
        echo "Usage: sudo $0 /dev/sdX"
        exit 1
    fi
    
    if [ ! -b "$device" ]; then
        print_error "Device $device does not exist or is not a block device"
        exit 1
    fi
    
    # Check if device is a partition (ends with a number)
    if [[ "$device" =~ [0-9]$ ]]; then
        print_error "Please specify the device (e.g., /dev/sdb), not a partition (e.g., /dev/sdb1)"
        exit 1
    fi
    
    # Get device size
    local size=$(lsblk -b -d -n -o SIZE "$device" 2>/dev/null)
    local size_gb=$((size / 1024 / 1024 / 1024))
    
    print_info "Device: $device"
    print_info "Size: ${size_gb}GB"
    
    # Check if device is the system drive
    if mount | grep -q "^$device"; then
        print_error "Device $device appears to be your system drive!"
        print_error "Installation aborted for safety"
        exit 1
    fi
}

# Function to confirm with user
confirm_installation() {
    local device=$1
    
    print_warning "=================================="
    print_warning "WARNING: ALL DATA ON $device WILL BE ERASED!"
    print_warning "=================================="
    echo ""
    
    # Show device info
    lsblk "$device"
    echo ""
    
    read -p "Are you sure you want to install Ventoy on $device? (yes/no): " confirmation
    
    if [ "$confirmation" != "yes" ]; then
        print_info "Installation cancelled by user"
        exit 0
    fi
}

# Function to unmount device
unmount_device() {
    local device=$1
    
    print_info "Unmounting any mounted partitions on $device..."
    
    # Unmount all partitions on the device
    for partition in ${device}*; do
        if [ "$partition" != "$device" ]; then
            if mount | grep -q "^$partition"; then
                umount "$partition" 2>/dev/null || true
                print_info "Unmounted $partition"
            fi
        fi
    done
}

# Function to download Ventoy
download_ventoy() {
    print_info "Creating download directory..."
    mkdir -p "$DOWNLOAD_DIR"
    cd "$DOWNLOAD_DIR"
    
    print_info "Downloading Ventoy v${VENTOY_VERSION}..."
    
    if command -v wget &> /dev/null; then
        wget -O "ventoy-${VENTOY_VERSION}-linux.tar.gz" "$VENTOY_URL"
    elif command -v curl &> /dev/null; then
        curl -L -o "ventoy-${VENTOY_VERSION}-linux.tar.gz" "$VENTOY_URL"
    else
        print_error "Neither wget nor curl found. Please install one of them."
        exit 1
    fi
    
    print_success "Downloaded Ventoy successfully"
}

# Function to verify download (optional, requires manual checksum)
verify_download() {
    print_info "Verifying download..."
    print_warning "Note: Automatic checksum verification not implemented"
    print_warning "Please verify the checksum manually from:"
    print_warning "https://github.com/ventoy/Ventoy/releases/tag/v${VENTOY_VERSION}"
    echo ""
    
    local downloaded_hash=$(sha256sum "ventoy-${VENTOY_VERSION}-linux.tar.gz" | awk '{print $1}')
    print_info "SHA256: $downloaded_hash"
    echo ""
    
    read -p "Continue with installation? (yes/no): " continue_install
    if [ "$continue_install" != "yes" ]; then
        print_info "Installation cancelled"
        exit 0
    fi
}

# Function to extract Ventoy
extract_ventoy() {
    print_info "Extracting Ventoy..."
    tar -xzf "ventoy-${VENTOY_VERSION}-linux.tar.gz"
    
    if [ ! -d "$VENTOY_DIR" ]; then
        print_error "Failed to extract Ventoy"
        exit 1
    fi
    
    print_success "Extracted Ventoy successfully"
}

# Function to install Ventoy
install_ventoy() {
    local device=$1
    local secure_boot=$2
    
    cd "$VENTOY_DIR"
    
    print_info "Installing Ventoy to $device..."
    
    # Build Ventoy command
    local ventoy_cmd="./Ventoy2Disk.sh -i"
    
    if [ "$secure_boot" == "yes" ]; then
        print_info "Installing with Secure Boot support..."
        ventoy_cmd="$ventoy_cmd -s"
    fi
    
    ventoy_cmd="$ventoy_cmd $device"
    
    # Run Ventoy installation
    echo ""
    print_info "Running: $ventoy_cmd"
    echo ""
    
    # Ventoy will ask for confirmation, so we pipe 'y' to it
    echo "y" | $ventoy_cmd
    
    if [ $? -eq 0 ]; then
        print_success "Ventoy installed successfully!"
    else
        print_error "Ventoy installation failed"
        exit 1
    fi
}

# Function to create folder structure
create_folder_structure() {
    local device=$1
    
    print_info "Creating folder structure..."
    
    # Wait for device to be ready
    sleep 2
    sync
    
    # Find the Ventoy data partition (usually partition 1)
    local ventoy_partition="${device}1"
    
    # Create mount point
    local mount_point="/tmp/ventoy-mount-$$"
    mkdir -p "$mount_point"
    
    # Try to mount
    if mount "$ventoy_partition" "$mount_point" 2>/dev/null; then
        print_info "Mounted $ventoy_partition to $mount_point"
        
        # Create folder structure
        mkdir -p "$mount_point/ISO/Windows"
        mkdir -p "$mount_point/ISO/Linux"
        mkdir -p "$mount_point/ISO/Tools"
        mkdir -p "$mount_point/ventoy"
        
        print_success "Created folder structure:"
        print_info "  - ISO/Windows/"
        print_info "  - ISO/Linux/"
        print_info "  - ISO/Tools/"
        print_info "  - ventoy/"
        
        # Unmount
        umount "$mount_point"
        rmdir "$mount_point"
    else
        print_warning "Could not automatically create folder structure"
        print_info "Please create the following folders manually after mounting:"
        print_info "  - ISO/Windows/"
        print_info "  - ISO/Linux/"
        print_info "  - ISO/Tools/"
        print_info "  - ventoy/"
    fi
}

# Function to cleanup
cleanup() {
    print_info "Cleaning up..."
    rm -rf "$DOWNLOAD_DIR"
    print_success "Cleanup complete"
}

# Main script
main() {
    echo ""
    print_info "========================================"
    print_info "Ventoy Multiboot USB Installation Script"
    print_info "========================================"
    echo ""
    
    # Check if running as root
    check_root
    
    # Get device from command line
    DEVICE=$1
    
    # Validate device
    validate_device "$DEVICE"
    
    # Confirm installation
    confirm_installation "$DEVICE"
    
    # Ask about Secure Boot
    echo ""
    read -p "Install with Secure Boot support? (yes/no) [no]: " SECURE_BOOT
    SECURE_BOOT=${SECURE_BOOT:-no}
    
    # Unmount device
    unmount_device "$DEVICE"
    
    # Download Ventoy
    download_ventoy
    
    # Verify download (optional)
    verify_download
    
    # Extract Ventoy
    extract_ventoy
    
    # Install Ventoy
    install_ventoy "$DEVICE" "$SECURE_BOOT"
    
    # Create folder structure
    create_folder_structure "$DEVICE"
    
    # Cleanup
    cleanup
    
    echo ""
    print_success "========================================"
    print_success "Installation Complete!"
    print_success "========================================"
    echo ""
    print_info "Your USB drive is now ready to use with Ventoy"
    print_info "Next steps:"
    print_info "  1. Mount the USB drive (it should auto-mount)"
    print_info "  2. Copy the ventoy.json config from ventoy-config/ to the ventoy/ folder on the USB"
    print_info "  3. Copy your ISO files to the appropriate folders:"
    print_info "     - Windows ISOs → ISO/Windows/"
    print_info "     - Linux ISOs → ISO/Linux/"
    print_info "     - Diagnostic tools → ISO/Tools/"
    print_info "  4. Safely eject the USB drive"
    print_info "  5. Boot from the USB drive to test"
    echo ""
    
    # Show partition info
    print_info "USB Drive Partitions:"
    lsblk "$DEVICE"
    echo ""
}

# Run main function
main "$@"
