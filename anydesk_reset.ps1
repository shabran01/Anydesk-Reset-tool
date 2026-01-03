# AnyDesk Reset Script
# Created for: Shabran Kweyu
# Company: SpeedcomWifi
# Phone: +254718167262
# This script resets AnyDesk configuration, clears cache, and restarts the service

Write-Host "Starting AnyDesk reset process..." -ForegroundColor Yellow

# Check if running as Administrator
if (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "This script requires Administrator privileges. Please run as Administrator." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

try {
    # Stop AnyDesk processes
    Write-Host "Stopping AnyDesk processes..." -ForegroundColor Blue
    Get-Process -Name "anydesk" -ErrorAction SilentlyContinue | Stop-Process -Force
    Get-Process -Name "anydesk.exe" -ErrorAction SilentlyContinue | Stop-Process -Force
    
    # Stop AnyDesk service if it exists
    $service = Get-Service -Name "anydesk" -ErrorAction SilentlyContinue
    if ($service) {
        Write-Host "Stopping AnyDesk service..." -ForegroundColor Blue
        Stop-Service -Name "anydesk" -Force -ErrorAction SilentlyContinue
    }

    # Wait for processes to fully stop
    Start-Sleep -Seconds 3

    # Clear AnyDesk application data
    $appDataPaths = @(
        "$env:APPDATA\AnyDesk",
        "$env:LOCALAPPDATA\AnyDesk",
        "$env:PROGRAMDATA\AnyDesk"
    )

    foreach ($path in $appDataPaths) {
        if (Test-Path $path) {
            Write-Host "Removing $path..." -ForegroundColor Blue
            Remove-Item -Path $path -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    # Clear registry entries
    Write-Host "Clearing registry entries..." -ForegroundColor Blue
    $registryPaths = @(
        "HKCU:\SOFTWARE\AnyDesk",
        "HKLM:\SOFTWARE\AnyDesk",
        "HKCU:\SOFTWARE\Wow6432Node\AnyDesk",
        "HKLM:\SOFTWARE\Wow6432Node\AnyDesk"
    )

    foreach ($regPath in $registryPaths) {
        if (Test-Path $regPath) {
            Write-Host "Removing $regPath..." -ForegroundColor Blue
            Remove-Item -Path $regPath -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    # Clear temporary files
    $tempPaths = @(
        "$env:TEMP\anydesk*",
        "$env:TMP\anydesk*"
    )

    foreach ($tempPath in $tempPaths) {
        Get-ChildItem -Path $tempPath -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    }

    # Clear Windows event logs related to AnyDesk (optional)
    Write-Host "Clearing AnyDesk event logs..." -ForegroundColor Blue
    try {
        Get-EventLog -LogName Application -Source "AnyDesk*" -ErrorAction SilentlyContinue | Clear-EventLog -ErrorAction SilentlyContinue
    } catch {
        Write-Host "Could not clear event logs (this is normal)" -ForegroundColor Gray
    }

    # Restart AnyDesk service if it existed
    if ($service) {
        Write-Host "Restarting AnyDesk service..." -ForegroundColor Blue
        Start-Service -Name "anydesk" -ErrorAction SilentlyContinue
    }

    # Clean up network settings (firewall rules)
    Write-Host "Cleaning up firewall rules..." -ForegroundColor Blue
    try {
        Get-NetFirewallRule -DisplayName "*AnyDesk*" -ErrorAction SilentlyContinue | Remove-NetFirewallRule -ErrorAction SilentlyContinue
    } catch {
        Write-Host "Could not remove firewall rules (this is normal)" -ForegroundColor Gray
    }

    Write-Host "AnyDesk reset completed successfully!" -ForegroundColor Green
    Write-Host "Please restart AnyDesk manually to complete the reset." -ForegroundColor Yellow

} catch {
    Write-Host "An error occurred during the reset process:" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
}

Write-Host "`nReset process finished." -ForegroundColor Cyan
Read-Host "Press Enter to exit"
