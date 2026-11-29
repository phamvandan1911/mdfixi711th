@echo off
title Restore / Enable Windows Update
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo === [1/4] Removing Windows Update Block Policies ===
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\WindowsStore" /v AutoDownload /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v SearchOrderConfig /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator" /v ShutdownFlyoutOptions /t REG_DWORD /d 15 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator" /v EnhancedShutdownEnabled /t REG_DWORD /d 1 /f >nul 2>&1

echo === [2/4] Re-enabling Windows Update Services ===
sc config wuauserv start= demand
sc config UsoSvc start= delayed-auto
sc config DoSvc start= delayed-auto
sc config InstallService start= demand >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\WaaSMedicSvc" /v Start /t REG_DWORD /d 3 /f >nul 2>&1
net start wuauserv >nul 2>&1
net start UsoSvc >nul 2>&1

echo === [3/4] Re-enabling Update Scheduled Tasks ===
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskPath '\Microsoft\Windows\WindowsUpdate\*','\Microsoft\Windows\UpdateOrchestrator\*','\Microsoft\Windows\WaaSMedic\*','\Microsoft\Windows\InstallService\*' -ErrorAction SilentlyContinue | Enable-ScheduledTask -ErrorAction SilentlyContinue | Select-Object TaskPath, TaskName, State | Format-Table -AutoSize"

echo === [4/4] Refreshing Group Policy ===
gpupdate /force >nul 2>&1

echo.
echo [DONE] Windows Update defaults restored.
pause
