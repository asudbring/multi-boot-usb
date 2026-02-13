#!/bin/bash

# ISO Checksum Verification Script
# Verify the integrity of downloaded ISO files using SHA256 checksums

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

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

# Function to verify a single file
verify_file() {
    local file=$1
    local expected_hash=$2
    
    if [ ! -f "$file" ]; then
        print_error "File not found: $file"
        return 1
    fi
    
    print_info "Calculating SHA256 hash for: $(basename "$file")"
    print_info "This may take a few minutes for large ISOs..."
    
    local calculated_hash=$(sha256sum "$file" | awk '{print $1}')
    
    echo ""
    print_info "Calculated: $calculated_hash"
    
    if [ -n "$expected_hash" ]; then
        print_info "Expected:   $expected_hash"
        echo ""
        
        # Compare hashes (case-insensitive)
        if [ "${calculated_hash,,}" == "${expected_hash,,}" ]; then
            print_success "Checksum verification PASSED"
            return 0
        else
            print_error "Checksum verification FAILED"
            print_error "The file may be corrupted or modified"
            return 1
        fi
    else
        echo ""
        print_warning "No expected hash provided - cannot verify"
        print_info "Please compare this hash with the official source"
        return 2
    fi
}

# Function to verify multiple files from a directory
verify_directory() {
    local dir=$1
    
    if [ ! -d "$dir" ]; then
        print_error "Directory not found: $dir"
        return 1
    fi
    
    print_info "Scanning directory: $dir"
    
    local iso_count=0
    local verified_count=0
    
    for iso in "$dir"/*.iso; do
        if [ -f "$iso" ]; then
            ((iso_count++))
            echo ""
            print_info "=== Verifying: $(basename "$iso") ==="
            
            local hash=$(sha256sum "$iso" | awk '{print $1}')
            print_info "SHA256: $hash"
            
            print_warning "Please verify this hash manually from the official source"
            ((verified_count++))
        fi
    done
    
    echo ""
    print_info "=== Summary ==="
    print_info "Total ISOs found: $iso_count"
    print_info "Hashes calculated: $verified_count"
}

# Function to check ISO from checksum file
verify_with_checksum_file() {
    local iso_file=$1
    local checksum_file=$2
    
    if [ ! -f "$iso_file" ]; then
        print_error "ISO file not found: $iso_file"
        return 1
    fi
    
    if [ ! -f "$checksum_file" ]; then
        print_error "Checksum file not found: $checksum_file"
        return 1
    fi
    
    print_info "Verifying with checksum file..."
    
    # Extract just the filename from the path
    local iso_basename=$(basename "$iso_file")
    
    # Try to verify using sha256sum -c
    if sha256sum -c "$checksum_file" 2>&1 | grep -q "$iso_basename: OK"; then
        print_success "Checksum verification PASSED (from checksum file)"
        return 0
    elif sha256sum -c "$checksum_file" 2>&1 | grep -q "$iso_basename: FAILED"; then
        print_error "Checksum verification FAILED (from checksum file)"
        return 1
    else
        print_warning "ISO not found in checksum file, trying manual extraction..."
        
        # Try to extract the hash for this specific file
        local expected_hash=$(grep "$iso_basename" "$checksum_file" | awk '{print $1}')
        
        if [ -n "$expected_hash" ]; then
            verify_file "$iso_file" "$expected_hash"
        else
            print_error "Could not find hash for $iso_basename in checksum file"
            return 1
        fi
    fi
}

# Show usage
show_usage() {
    echo "Usage:"
    echo "  $0 <iso_file> [expected_hash]"
    echo "  $0 <iso_file> -f <checksum_file>"
    echo "  $0 -d <directory>"
    echo ""
    echo "Options:"
    echo "  <iso_file>           Path to ISO file to verify"
    echo "  [expected_hash]      Expected SHA256 hash (optional)"
    echo "  -f <checksum_file>   Use a checksum file (SHA256SUMS format)"
    echo "  -d <directory>       Verify all ISOs in directory"
    echo ""
    echo "Examples:"
    echo "  # Calculate hash only"
    echo "  $0 ubuntu-24.04-desktop-amd64.iso"
    echo ""
    echo "  # Verify against known hash"
    echo "  $0 ubuntu-24.04-desktop-amd64.iso abc123def456..."
    echo ""
    echo "  # Verify using checksum file"
    echo "  $0 ubuntu-24.04-desktop-amd64.iso -f SHA256SUMS"
    echo ""
    echo "  # Verify all ISOs in a directory"
    echo "  $0 -d ~/Downloads/multiboot-isos/Linux"
}

# Main function
main() {
    echo ""
    print_info "========================================"
    print_info "ISO Checksum Verification Tool"
    print_info "========================================"
    echo ""
    
    # Check for required tools
    if ! command -v sha256sum &> /dev/null; then
        print_error "sha256sum command not found"
        print_error "Please install coreutils package"
        exit 1
    fi
    
    # Parse arguments
    if [ $# -eq 0 ]; then
        show_usage
        exit 1
    fi
    
    # Directory mode
    if [ "$1" == "-d" ]; then
        if [ -z "$2" ]; then
            print_error "Directory path required"
            show_usage
            exit 1
        fi
        verify_directory "$2"
        exit $?
    fi
    
    # File verification modes
    local iso_file=$1
    
    if [ ! -f "$iso_file" ]; then
        print_error "File not found: $iso_file"
        exit 1
    fi
    
    # Checksum file mode
    if [ "$2" == "-f" ]; then
        if [ -z "$3" ]; then
            print_error "Checksum file path required"
            show_usage
            exit 1
        fi
        verify_with_checksum_file "$iso_file" "$3"
        exit $?
    fi
    
    # Direct hash verification or hash calculation only
    local expected_hash=$2
    verify_file "$iso_file" "$expected_hash"
    exit $?
}

# Run main
main "$@"
