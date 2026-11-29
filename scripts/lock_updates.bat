@echo off
title Lock All Windows, Driver, Store & App Updates
set "SILENT_MODE=0"
if /I "%~1"=="/silent" set "SILENT_MODE=1"
if /I "%~1"=="--silent" set "SILENT_MODE=1"

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '%~1' -Verb RunAs"
    exit /b
)

echo === [1/4] Disabling Update & Telemetry Services ===
for %%s in (wuauserv UsoSvc DoSvc WaaSMedicSvc InstallService edgeupdate edgeupdatem "Intel(R) SUR QC SAM" IntelCollectorService IntelTelemetryAgent ESRV_SVC_QUEENCREEK SystemUsageReportSvc_QUEENCREEK) do (
    sc config %%s start= disabled >nul 2>&1
    sc failure %%s reset= 0 actions= "" >nul 2>&1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "$svcs = @('wuauserv','UsoSvc','DoSvc','WaaSMedicSvc','InstallService','edgeupdate','edgeupdatem','IntelCollectorService','IntelTelemetryAgent','ESRV_SVC_QUEENCREEK','SystemUsageReportSvc_QUEENCREEK'); $svcs += (Get-Service 'GoogleUpdater*','gupdate*' -ErrorAction SilentlyContinue).Name; foreach ($svc in ($svcs | Select-Object -Unique)) { sc.exe config $svc start= disabled | Out-Null; Stop-Service $svc -Force -ErrorAction SilentlyContinue; $s = Get-CimInstance Win32_Service -Filter \"Name='$svc'\" -ErrorAction SilentlyContinue; if ($s -and $s.ProcessId -gt 0) { $shared = @(Get-CimInstance Win32_Service -Filter \"ProcessId=$($s.ProcessId)\" -ErrorAction SilentlyContinue); if ($shared.Count -eq 1) { Stop-Process -Id $s.ProcessId -Force -ErrorAction SilentlyContinue } } }"

echo === [2/4] Applying Windows Update, Driver Search & Store Block Policies ===
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v DoNotConnectToWindowsUpdateInternetLocations /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v DisableWindowsUpdateAccess /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v ExcludeWUDriversInQualityUpdate /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v SetDisableUXWUAccess /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v WUServer /t REG_SZ /d "http://127.0.0.1" /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v WUStatusServer /t REG_SZ /d "http://127.0.0.1" /f >nul 2>&1

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoUpdate /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v AUOptions /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v UseWUServer /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoRebootWithLoggedOnUsers /t REG_DWORD /d 1 /f >nul 2>&1

reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v SearchOrderConfig /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v DontSearchWindowsUpdate /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v DriverUpdateWizardWuSearchEnabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v DODownloadMode /t REG_DWORD /d 100 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\WindowsStore" /v AutoDownload /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v DisableWindowsConsumerFeatures /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator" /v ShutdownFlyoutOptions /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator" /v EnhancedShutdownEnabled /t REG_DWORD /d 0 /f >nul 2>&1

echo === [3/4] Disabling Update Scheduled Tasks ===
powershell -NoProfile -ExecutionPolicy Bypass -Command "$paths = @('\Microsoft\Windows\WindowsUpdate\*','\Microsoft\Windows\UpdateOrchestrator\*','\Microsoft\Windows\WaaSMedic\*','\Microsoft\Windows\InstallService\*'); Get-ScheduledTask -TaskPath $paths -ErrorAction SilentlyContinue | Disable-ScheduledTask -ErrorAction SilentlyContinue | Out-Null; Get-ScheduledTask -ErrorAction SilentlyContinue | Where-Object { $_.TaskName -match 'DirectXDatabaseUpdater|PCR Prediction Framework|OneDrive.*Update|MicrosoftEdgeUpdate|GoogleUpdater' } | Disable-ScheduledTask -ErrorAction SilentlyContinue | Out-Null"

echo === [4/4] Cleaning Update Cache and Refreshing Policy ===
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($p in 'C:\Windows\SoftwareDistribution\Download\*','C:\Windows\SoftwareDistribution\DataStore\*','C:\ProgramData\USOPrivate\UpdateStore\*') { Remove-Item -Path $p -Recurse -Force -ErrorAction SilentlyContinue }"
gpupdate /force >nul 2>&1

echo.
echo [DONE] All automatic Windows, Driver, and Store updates have been locked.
if "%SILENT_MODE%"=="0" pause
exit /b 0
