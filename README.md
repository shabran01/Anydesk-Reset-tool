# AnyDesk Reset Scripts

**Created for:** Shabran Kweyu  
**Company:** SpeedcomWifi  
**Phone:** +254718167262  

This repository contains scripts to completely reset AnyDesk configuration, clear cache, and restart services.

## Available Scripts

### 1. PowerShell Script (`anydesk_reset.ps1`)
- **Recommended for Windows 10/11**
- More comprehensive error handling
- Better logging and output
- Requires PowerShell 5.0 or later

### 2. Batch Script (`anydesk_reset.bat`)
- **Compatible with older Windows versions**
- Faster execution
- Basic error handling
- Works on Windows 7 and later

## What These Scripts Do

1. **Stop AnyDesk Processes**: Terminates all running AnyDesk instances
2. **Stop AnyDesk Service**: Stops the AnyDesk Windows service (if installed)
3. **Clear Application Data**: Removes all configuration files from:
   - `%APPDATA%\AnyDesk`
   - `%LOCALAPPDATA%\AnyDesk`
   - `%PROGRAMDATA%\AnyDesk`
4. **Clean Registry**: Removes AnyDesk registry entries from:
   - `HKCU\SOFTWARE\AnyDesk`
   - `HKLM\SOFTWARE\AnyDesk`
   - Both 32-bit and 64-bit registry views
5. **Clear Temporary Files**: Removes AnyDesk temporary files
6. **Clean Event Logs**: Clears AnyDesk-related Windows event logs
7. **Restart Service**: Restarts the AnyDesk service (if it existed)
8. **Firewall Rules**: Removes AnyDesk firewall rules

## Usage

### PowerShell Script
```powershell
# Right-click the file and select "Run with PowerShell"
# OR run from PowerShell with Administrator privileges:
.\anydesk_reset.ps1
```

### Batch Script
```batch
# Right-click the file and select "Run as administrator"
# OR run from Command Prompt as Administrator:
anydesk_reset.bat
```

## Requirements

- **Administrator privileges** are required for both scripts
- AnyDesk must be installed (scripts will handle gracefully if not found)

## Important Notes

- ⚠️ **This will completely reset AnyDesk to factory defaults**
- All your AnyDesk settings, connections, and preferences will be deleted
- Your AnyDesk ID will remain the same (it's tied to your account)
- After running the script, you'll need to:
  1. Restart AnyDesk manually
  2. Reconfigure your settings
  3. Re-add any saved connections

## Troubleshooting

If the script fails:
1. Make sure you're running as Administrator
2. Close AnyDesk manually before running the script
3. Check if AnyDesk is installed in a custom location
4. Restart your computer and try again

## Safety

These scripts are safe to use and only affect AnyDesk-related files and settings. They will not:
- Delete other applications
- Modify system files unrelated to AnyDesk
- Affect your personal files

## Support

For issues with AnyDesk itself, visit: https://support.anydesk.com/
