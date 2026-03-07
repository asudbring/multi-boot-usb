#!/bin/bash

# Setup script to configure Ventoy USB after installation
# Run this AFTER Ventoy has been installed to /dev/sda

set -e

echo "================================================"
echo "Ventoy USB Configuration Script"
echo "================================================"
echo

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Find the Ventoy partition (should be /dev/sda1)
echo "Looking for Ventoy partition..."
VENTOY_PART="/dev/sda1"

if [ ! -b "$VENTOY_PART" ]; then
    echo -e "${RED}Error: Ventoy partition not found at $VENTOY_PART${NC}"
    echo "Please ensure Ventoy is installed on /dev/sda first"
    exit 1
fi

echo -e "${GREEN}Found Ventoy partition: $VENTOY_PART${NC}"
echo

# Check if already mounted
VENTOY_MOUNT=$(mount | grep "$VENTOY_PART" | awk '{print $3}')

if [ -z "$VENTOY_MOUNT" ]; then
    echo "Mounting Ventoy partition..."
    VENTOY_MOUNT="/tmp/ventoy-usb"
    mkdir -p "$VENTOY_MOUNT"
    sudo mount "$VENTOY_PART" "$VENTOY_MOUNT"
    echo -e "${GREEN}Mounted at: $VENTOY_MOUNT${NC}"
else
    echo -e "${GREEN}Already mounted at: $VENTOY_MOUNT${NC}"
fi

echo

# Create directory structure
echo "Creating directory structure..."
sudo mkdir -p "$VENTOY_MOUNT/ISO/Windows"
sudo mkdir -p "$VENTOY_MOUNT/ISO/Linux"
sudo mkdir -p "$VENTOY_MOUNT/ISO/Tools"
sudo mkdir -p "$VENTOY_MOUNT/ventoy"
echo -e "${GREEN}✓ Created /ISO/{Windows,Linux,Tools}${NC}"
echo

# Copy ventoy.json configuration
echo "Copying ventoy.json configuration..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"

if [ -f "$REPO_DIR/ventoy-config/ventoy.json" ]; then
    sudo cp "$REPO_DIR/ventoy-config/ventoy.json" "$VENTOY_MOUNT/ventoy/ventoy.json"
    echo -e "${GREEN}✓ Copied ventoy.json (Windows 11 TPM bypass enabled)${NC}"
else
    echo -e "${RED}Error: ventoy.json not found at $REPO_DIR/ventoy-config/ventoy.json${NC}"
    exit 1
fi

echo

# Copy ISOs
# Get the actual user's home directory (not root's when using sudo)
if [ -n "$SUDO_USER" ]; then
    ACTUAL_USER_HOME=$(eval echo ~$SUDO_USER)
else
    ACTUAL_USER_HOME="$HOME"
fi
ISO_SOURCE="$ACTUAL_USER_HOME/Downloads/multiboot-isos"

if [ ! -d "$ISO_SOURCE" ]; then
    echo -e "${RED}Error: ISO source directory not found: $ISO_SOURCE${NC}"
    exit 1
fi

echo "Copying ISOs to USB drive..."
echo "This may take a while depending on ISO sizes..."
echo

# Copy Windows ISOs
if [ -d "$ISO_SOURCE/Windows" ] && [ "$(ls -A $ISO_SOURCE/Windows/*.iso 2>/dev/null)" ]; then
    echo -e "${YELLOW}Copying Windows ISOs...${NC}"
    for iso in "$ISO_SOURCE/Windows"/*.iso; do
        if [ -f "$iso" ]; then
            filename=$(basename "$iso")
            echo "  → $filename"
            sudo cp "$iso" "$VENTOY_MOUNT/ISO/Windows/"
        fi
    done
    echo -e "${GREEN}✓ Windows ISOs copied${NC}"
else
    echo -e "${YELLOW}⚠ No Windows ISOs found (this is okay if you'll add them later)${NC}"
fi

echo

# Copy Linux ISOs
if [ -d "$ISO_SOURCE/Linux" ] && [ "$(ls -A $ISO_SOURCE/Linux/*.iso 2>/dev/null)" ]; then
    echo -e "${YELLOW}Copying Linux ISOs...${NC}"
    for iso in "$ISO_SOURCE/Linux"/*.iso; do
        if [ -f "$iso" ]; then
            filename=$(basename "$iso")
            echo "  → $filename"
            sudo cp "$iso" "$VENTOY_MOUNT/ISO/Linux/"
        fi
    done
    echo -e "${GREEN}✓ Linux ISOs copied${NC}"
else
    echo -e "${RED}⚠ No Linux ISOs found in $ISO_SOURCE/Linux${NC}"
fi

echo

# Copy Tool ISOs
if [ -d "$ISO_SOURCE/Tools" ] && [ "$(ls -A $ISO_SOURCE/Tools/*.iso 2>/dev/null)" ]; then
    echo -e "${YELLOW}Copying Tool ISOs...${NC}"
    for iso in "$ISO_SOURCE/Tools"/*.iso; do
        if [ -f "$iso" ]; then
            filename=$(basename "$iso")
            echo "  → $filename"
            sudo cp "$iso" "$VENTOY_MOUNT/ISO/Tools/"
        fi
    done
    echo -e "${GREEN}✓ Tool ISOs copied${NC}"
else
    echo -e "${RED}⚠ No Tool ISOs found in $ISO_SOURCE/Tools${NC}"
fi

echo

# Sync to ensure all data is written
echo "Syncing data to USB drive (this may take a few minutes)..."
sync
echo -e "${GREEN}✓ Data synced${NC}"

echo

# Show summary
echo "================================================"
echo "Summary of USB Contents"
echo "================================================"
echo
echo "Windows ISOs:"
ls -lh "$VENTOY_MOUNT/ISO/Windows/" 2>/dev/null || echo "  (none)"
echo
echo "Linux ISOs:"
ls -lh "$VENTOY_MOUNT/ISO/Linux/" 2>/dev/null || echo "  (none)"
echo
echo "Tool ISOs:"
ls -lh "$VENTOY_MOUNT/ISO/Tools/" 2>/dev/null || echo "  (none)"
echo

# Calculate total size
TOTAL_SIZE=$(du -sh "$VENTOY_MOUNT/ISO" 2>/dev/null | awk '{print $1}')
echo -e "${GREEN}Total ISO size: $TOTAL_SIZE${NC}"
echo

# Show disk usage
echo "USB Drive Usage:"
df -h "$VENTOY_MOUNT" | tail -1
echo

echo "================================================"
echo -e "${GREEN}Setup Complete!${NC}"
echo "================================================"
echo
echo "Your multiboot USB is ready to use."
echo
echo "Next steps:"
echo "1. Safely eject the USB drive"
echo "2. Add Windows Server 2025 ISO when available"
echo "3. Test booting from the USB drive"
echo
echo "See docs/usage-guide.md for instructions on using the USB."
echo
