#!/bin/bash

# ISO Download Helper Script
# This script helps download ISOs for the multiboot USB
# It provides interactive prompts for selecting which ISOs to download

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Download directory
DOWNLOAD_DIR="${HOME}/Downloads/multiboot-isos"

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

# Function to check if command exists
command_exists() {
    command -v "$1" &> /dev/null
}

# Function to download file
download_file() {
    local url=$1
    local output=$2
    
    if command_exists wget; then
        wget -c -O "$output" "$url"
    elif command_exists curl; then
        curl -C - -L -o "$output" "$url"
    else
        print_error "Neither wget nor curl found. Please install one of them."
        return 1
    fi
}

# Setup download directory
setup_download_dir() {
    print_info "Setting up download directory: $DOWNLOAD_DIR"
    mkdir -p "$DOWNLOAD_DIR"/{Windows,Linux,Tools}
    cd "$DOWNLOAD_DIR"
}

# Download Linux ISOs
download_linux() {
    print_info "=== Linux Distributions ==="
    echo ""
    
    # Ubuntu
    read -p "Download Ubuntu 24.04 LTS? (yes/no) [no]: " download_ubuntu
    if [ "$download_ubuntu" == "yes" ]; then
        print_info "Downloading Ubuntu 24.04 LTS..."
        print_warning "Please visit https://ubuntu.com/download/desktop for the latest version"
        print_info "Download URL: https://releases.ubuntu.com/24.04/ubuntu-24.04-desktop-amd64.iso"
        read -p "Press Enter to open browser or Ctrl+C to skip..."
        xdg-open "https://ubuntu.com/download/desktop" 2>/dev/null || true
    fi
    
    # Kubuntu
    read -p "Download Kubuntu 24.04 LTS? (yes/no) [no]: " download_kubuntu
    if [ "$download_kubuntu" == "yes" ]; then
        print_info "Downloading Kubuntu 24.04 LTS..."
        print_warning "Please visit https://kubuntu.org/getkubuntu/ for the latest version"
        print_info "Download URL: https://cdimage.ubuntu.com/kubuntu/releases/24.04/release/kubuntu-24.04-desktop-amd64.iso"
        read -p "Press Enter to open browser or Ctrl+C to skip..."
        xdg-open "https://kubuntu.org/getkubuntu/" 2>/dev/null || true
    fi
    
    # CachyOS
    read -p "Download CachyOS? (yes/no) [no]: " download_cachyos
    if [ "$download_cachyos" == "yes" ]; then
        print_info "Opening CachyOS download page..."
        print_warning "Please select your preferred desktop environment"
        print_info "Download page: https://cachyos.org/download/"
        read -p "Press Enter to open browser or Ctrl+C to skip..."
        xdg-open "https://cachyos.org/download/" 2>/dev/null || true
    fi
    
    # SystemRescue
    read -p "Download SystemRescue? (yes/no) [no]: " download_systemrescue
    if [ "$download_systemrescue" == "yes" ]; then
        print_info "Downloading SystemRescue..."
        print_info "Download page: https://www.system-rescue.org/Download/"
        read -p "Press Enter to open browser or Ctrl+C to skip..."
        xdg-open "https://www.system-rescue.org/Download/" 2>/dev/null || true
    fi
    
    # Debian
    read -p "Download Debian 12? (yes/no) [no]: " download_debian
    if [ "$download_debian" == "yes" ]; then
        print_info "Opening Debian download page..."
        print_warning "Choose between full DVD (~4GB) or netinst (~600MB)"
        print_info "Download page: https://www.debian.org/distrib/"
        read -p "Press Enter to open browser or Ctrl+C to skip..."
        xdg-open "https://www.debian.org/distrib/" 2>/dev/null || true
    fi
    
    # Arch Linux
    read -p "Download Arch Linux? (yes/no) [no]: " download_arch
    if [ "$download_arch" == "yes" ]; then
        print_info "Downloading Arch Linux (latest)..."
        cd "$DOWNLOAD_DIR/Linux"
        download_file "https://geo.mirror.pkgbuild.com/iso/latest/archlinux-x86_64.iso" "archlinux-x86_64.iso"
        print_success "Downloaded Arch Linux"
        cd "$DOWNLOAD_DIR"
    fi
}

# Download diagnostic tools
download_tools() {
    print_info "=== Diagnostic Tools ==="
    echo ""
    
    # MemTest86+
    read -p "Download MemTest86+? (yes/no) [no]: " download_memtest
    if [ "$download_memtest" == "yes" ]; then
        print_info "Opening MemTest86+ download page..."
        print_warning "Download the ISO version (not UEFI)"
        print_info "Download page: https://www.memtest.org/"
        read -p "Press Enter to open browser or Ctrl+C to skip..."
        xdg-open "https://www.memtest.org/" 2>/dev/null || true
    fi
    
    # GParted
    read -p "Download GParted Live? (yes/no) [no]: " download_gparted
    if [ "$download_gparted" == "yes" ]; then
        print_info "Opening GParted download page..."
        print_info "Download page: https://gparted.org/download.php"
        read -p "Press Enter to open browser or Ctrl+C to skip..."
        xdg-open "https://gparted.org/download.php" 2>/dev/null || true
    fi
    
    # Clonezilla
    read -p "Download Clonezilla? (yes/no) [no]: " download_clonezilla
    if [ "$download_clonezilla" == "yes" ]; then
        print_info "Opening Clonezilla download page..."
        print_warning "Select: amd64 architecture, iso file type"
        print_info "Download page: https://clonezilla.org/downloads.php"
        read -p "Press Enter to open browser or Ctrl+C to skip..."
        xdg-open "https://clonezilla.org/downloads.php" 2>/dev/null || true
    fi
    
    # HDAT2
    read -p "Download HDAT2? (yes/no) [no]: " download_hdat2
    if [ "$download_hdat2" == "yes" ]; then
        print_info "Opening HDAT2 download page..."
        print_warning "Choose the ISO version"
        print_info "Download page: https://www.hdat2.com/download.html"
        read -p "Press Enter to open browser or Ctrl+C to skip..."
        xdg-open "https://www.hdat2.com/download.html" 2>/dev/null || true
    fi
    
    # Ultimate Boot CD
    read -p "Download Ultimate Boot CD? (yes/no) [no]: " download_ubcd
    if [ "$download_ubcd" == "yes" ]; then
        print_info "Opening Ultimate Boot CD download page..."
        print_info "Download page: https://www.ultimatebootcd.com/download.html"
        read -p "Press Enter to open browser or Ctrl+C to skip..."
        xdg-open "https://www.ultimatebootcd.com/download.html" 2>/dev/null || true
    fi
}

# Windows download instructions
download_windows() {
    print_info "=== Windows ISOs ==="
    echo ""
    
    print_warning "Windows ISOs require manual download from official Microsoft sources"
    echo ""
    
    read -p "Show Windows 11 download instructions? (yes/no) [no]: " show_win11
    if [ "$show_win11" == "yes" ]; then
        print_info "Windows 11 Download Options:"
        echo ""
        echo "  1. Microsoft Software Download (for Windows 11):"
        echo "     https://www.microsoft.com/software-download/windows11"
        echo ""
        echo "  2. Visual Studio Subscriptions (MSDN):"
        echo "     https://my.visualstudio.com/downloads"
        echo "     (Requires subscription)"
        echo ""
        echo "  3. Volume Licensing Service Center:"
        echo "     https://www.microsoft.com/licensing/servicecenter"
        echo "     (Requires volume license)"
        echo ""
        
        read -p "Open Microsoft download page? (yes/no) [no]: " open_ms
        if [ "$open_ms" == "yes" ]; then
            xdg-open "https://www.microsoft.com/software-download/windows11" 2>/dev/null || true
        fi
    fi
    
    read -p "Show Windows Server 2025 download instructions? (yes/no) [no]: " show_server
    if [ "$show_server" == "yes" ]; then
        print_info "Windows Server 2025 Download Options:"
        echo ""
        echo "  1. Microsoft Evaluation Center (180-day trial):"
        echo "     https://www.microsoft.com/en-us/evalcenter/evaluate-windows-server-2025"
        echo ""
        echo "  2. Volume Licensing Service Center (full version):"
        echo "     https://www.microsoft.com/licensing/servicecenter"
        echo ""
        
        read -p "Open evaluation center? (yes/no) [no]: " open_eval
        if [ "$open_eval" == "yes" ]; then
            xdg-open "https://www.microsoft.com/en-us/evalcenter/evaluate-windows-server-2025" 2>/dev/null || true
        fi
    fi
    
    print_info "After downloading Windows ISOs:"
    print_info "  - Save them to: $DOWNLOAD_DIR/Windows/"
    print_info "  - Verify checksums using the verify-checksums.sh script"
}

# Show download summary
show_summary() {
    echo ""
    print_success "========================================"
    print_success "Download Helper Complete"
    print_success "========================================"
    echo ""
    print_info "Your downloads are organized in:"
    print_info "  $DOWNLOAD_DIR/"
    print_info "    ├── Windows/    (Windows ISOs)"
    print_info "    ├── Linux/      (Linux distribution ISOs)"
    print_info "    └── Tools/      (Diagnostic tool ISOs)"
    echo ""
    print_info "Next steps:"
    print_info "  1. Wait for all downloads to complete"
    print_info "  2. Verify checksums: ./verify-checksums.sh /path/to/file.iso"
    print_info "  3. Copy ISOs to your Ventoy USB drive in the matching folders"
    echo ""
    print_info "For direct download commands, see: docs/iso-sources.md"
    echo ""
}

# Main function
main() {
    echo ""
    print_info "========================================"
    print_info "Multiboot USB - ISO Download Helper"
    print_info "========================================"
    echo ""
    
    print_warning "NOTE: Due to licensing and download restrictions, most ISOs"
    print_warning "will open in your browser for manual download."
    echo ""
    
    # Setup directory
    setup_download_dir
    
    # Download categories
    read -p "Download Linux distributions? (yes/no) [yes]: " do_linux
    do_linux=${do_linux:-yes}
    if [ "$do_linux" == "yes" ]; then
        download_linux
    fi
    
    echo ""
    read -p "Download diagnostic tools? (yes/no) [yes]: " do_tools
    do_tools=${do_tools:-yes}
    if [ "$do_tools" == "yes" ]; then
        download_tools
    fi
    
    echo ""
    read -p "Show Windows download instructions? (yes/no) [yes]: " do_windows
    do_windows=${do_windows:-yes}
    if [ "$do_windows" == "yes" ]; then
        download_windows
    fi
    
    # Show summary
    show_summary
}

# Run main
main
