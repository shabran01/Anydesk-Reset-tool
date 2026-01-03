@echo off
setlocal enabledelayedexpansion
:: AnyDesk Reset Script (Batch Version)
:: Created for: Shabran Kweyu
:: Company: SpeedcomWifi
:: Phone: +254718167262
:: This script resets AnyDesk configuration, clears cache, and restarts the service

title AnyDesk Reset Script
color 0A

echo Starting AnyDesk reset process...
echo.

:: Check for administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo This script requires Administrator privileges.
    echo Please right-click and select "Run as administrator".
    pause
    exit /b 1
)

echo Stopping AnyDesk processes...
taskkill /f /im anydesk.exe >nul 2>&1
taskkill /f /im anydesk >nul 2>&1

:: Stop AnyDesk service if it exists
sc query anydesk >nul 2>&1
if !errorLevel! equ 0 (
    echo Stopping AnyDesk service...
    sc stop anydesk >nul 2>&1
)

echo Waiting for processes to stop...
timeout /t 3 /nobreak >nul
    
    :: Clear AnyDesk application data
echo Removing AnyDesk application data...
if exist "%APPDATA%\AnyDesk" (
    echo Removing %APPDATA%\AnyDesk
    rmdir /s /q "%APPDATA%\AnyDesk" >nul 2>&1
)

if exist "%LOCALAPPDATA%\AnyDesk" (
    echo Removing %LOCALAPPDATA%\AnyDesk
    rmdir /s /q "%LOCALAPPDATA%\AnyDesk" >nul 2>&1
)

if exist "%PROGRAMDATA%\AnyDesk" (
    echo Removing %PROGRAMDATA%\AnyDesk
    rmdir /s /q "%PROGRAMDATA%\AnyDesk" >nul 2>&1
)

:: Clear registry entries
echo Clearing registry entries...
reg delete "HKCU\SOFTWARE\AnyDesk" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\AnyDesk" /f >nul 2>&1
reg delete "HKCU\SOFTWARE\Wow6432Node\AnyDesk" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Wow6432Node\AnyDesk" /f >nul 2>&1

:: Clear temporary files
echo Cleaning temporary files...
del /q /f /s "%TEMP%\anydesk*" >nul 2>&1
del /q /f /s "%TMP%\anydesk*" >nul 2>&1

:: Restart AnyDesk service if it existed
sc query anydesk >nul 2>&1
if !errorLevel! equ 0 (
    echo Restarting AnyDesk service...
    sc start anydesk >nul 2>&1
)

echo.
echo AnyDesk reset completed successfully!
echo Please restart AnyDesk manually to complete the reset.

echo.
echo Reset process finished.
pause
