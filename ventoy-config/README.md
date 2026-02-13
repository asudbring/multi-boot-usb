# Ventoy Configuration

This directory contains the Ventoy configuration file (`ventoy.json`) that enables advanced features for your multiboot USB.

## What's Configured

### 1. Windows 11 TPM/Secure Boot Bypass

```json
"VTOY_WIN11_BYPASS_CHECK": "1"
```

This automatically bypasses Windows 11's TPM, Secure Boot, and RAM requirements, allowing installation on any compatible x64 system.

### 2. Default Search Root

```json
"VTOY_DEFAULT_SEARCH_ROOT": "/ISO"
```

Ventoy will search for ISOs only in the `/ISO` folder and its subfolders, making the boot menu cleaner and faster.

### 3. Menu Aliases

Friendly names for your ISOs instead of long filenames. For example:
- `Win11_22H2_Pro_x64_2024-02.iso` appears as "Windows 11 Pro"
- `ubuntu-24.04-desktop-amd64.iso` appears as "Ubuntu Linux"

### 4. Menu Tips

Helpful descriptions that appear at the bottom of the screen when you highlight an ISO in the Ventoy menu.

### 5. Theme

Basic CLI theme configuration for consistent appearance.

## Installation

Copy the `ventoy.json` file to your USB drive's ventoy folder:

```bash
# After installing Ventoy and mounting the USB drive
cp ventoy-config/ventoy.json /path/to/usb/ventoy/
```

Or use the installation script which does this automatically:

```bash
cd scripts
sudo ./install-ventoy.sh /dev/sdX
```

## File Location on USB

The file must be placed at:
```
USB_DRIVE/
└── ventoy/
    └── ventoy.json
```

## Customization

### Adding New Menu Aliases

To add aliases for additional ISOs, add entries to the `menu_alias` array:

```json
{
  "image": "/ISO/Linux/your-distro-*.iso",
  "alias": "Your Distro Name"
}
```

### Adding Menu Tips

Add helpful descriptions for new ISOs:

```json
{
  "image": "/ISO/Linux/your-distro*.iso",
  "tip": "Your Distro - Description here"
}
```

### Wildcards

The `*` wildcard matches any characters, allowing version-agnostic matching:
- `Win11_*.iso` matches any Windows 11 ISO regardless of version
- `ubuntu-*.iso` matches all Ubuntu ISOs

## Advanced Features

### Auto-Installation (Optional)

The config includes a placeholder for Windows auto-installation:

```json
"auto_install": [
  {
    "image": "/ISO/Windows/Win11_*.iso",
    "template": "/ventoy/auto_install/win11_bypass.xml"
  }
]
```

To use this feature:
1. Create an `auto_install` folder in the ventoy directory
2. Add your `autounattend.xml` or answer file
3. Update the template path in `ventoy.json`

**Note**: Auto-installation requires creating answer files, which is beyond basic setup.

### Menu Class (Not Used)

You can categorize ISOs using menu classes for even better organization:

```json
"menu_class": [
  {
    "key": "windows",
    "class": "Windows"
  },
  {
    "key": "linux",
    "class": "Linux"
  }
]
```

Then assign ISOs to classes using the `VTOY_MENU_CLASS` parameter.

## Troubleshooting

### Config Not Loading

1. **Check file location**: Must be at `/ventoy/ventoy.json` on the USB drive
2. **Check JSON syntax**: Use a JSON validator to ensure no syntax errors
3. **File permissions**: Ensure the file is readable (should be by default)
4. **Reboot**: Some changes require re-booting from the USB

### Invalid JSON

If you edit the file and Ventoy doesn't work:
1. Validate JSON at https://jsonlint.com/
2. Common errors:
   - Missing commas between array elements
   - Trailing commas (not allowed in JSON)
   - Mismatched brackets `{}` or `[]`
   - Unescaped backslashes in paths (use `/` not `\`)

### Menu Aliases Not Showing

- Verify the wildcard pattern matches your ISO filenames exactly
- Check case sensitivity (Linux is case-sensitive)
- Ensure ISO is in the correct folder (`/ISO/Windows/`, etc.)

## Testing Changes

After modifying `ventoy.json`:

1. Save the file
2. Safely eject the USB drive
3. Re-insert and boot from it
4. Press F5 in Ventoy menu to refresh
5. Check if changes are applied

## Configuration Reference

For full Ventoy configuration options, see:
- Official docs: https://www.ventoy.net/en/plugin.html
- Configuration examples: https://www.ventoy.net/en/plugin_json.html

## Current Configuration Summary

| Feature | Status | Description |
|---------|--------|-------------|
| Windows 11 Bypass | Enabled | Auto-bypass TPM/Secure Boot checks |
| Search Root | `/ISO` | Only scan ISO folder |
| Menu Aliases | Enabled | Friendly names for ISOs |
| Menu Tips | Enabled | Helpful descriptions |
| Theme | CLI | Basic CLI theme |
| Auto-install | Configured | Template path set (file not included) |

## Updating the Configuration

To update the configuration on an existing USB:

1. Mount the USB drive
2. Edit `/path/to/usb/ventoy/ventoy.json`
3. Save changes
4. Safely eject

Or copy the updated file from this repository:

```bash
cp ventoy-config/ventoy.json /path/to/usb/ventoy/
```

## Notes

- The configuration is applied automatically by Ventoy on boot
- No need to "rebuild" or "reinstall" Ventoy when changing config
- Invalid configuration will be ignored (Ventoy will use defaults)
- Keep a backup copy of your working configuration

## Related Documentation

- [Installation Guide](../docs/installation-guide.md)
- [Usage Guide](../docs/usage-guide.md)
- [Troubleshooting](../docs/troubleshooting.md)
