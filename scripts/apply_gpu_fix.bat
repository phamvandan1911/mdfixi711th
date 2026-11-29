@echo off
title MD Fix Intel i7 11th Gen (Iris Xe) - Anti-Deadlock Fix
set "SILENT_MODE=0"
if /I "%~1"=="/silent" set "SILENT_MODE=1"
if /I "%~1"=="--silent" set "SILENT_MODE=1"

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '%~1' -Verb RunAs"
    exit /b
)

echo === [1/6] Waiting for any active Intel Driver Installer to finish ===
powershell -NoProfile -ExecutionPolicy Bypass -Command "$sw = [Diagnostics.Stopwatch]::StartNew(); while ($sw.Elapsed.TotalSeconds -lt 180) { $p = Get-Process -Name 'Installer','drvinst' -ErrorAction SilentlyContinue; if (-not $p) { break }; Start-Sleep -Seconds 2 }"

echo === [2/6] Cleaning D3DSCache and Intel Shader/Overlay Cache ===
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($p in \"$env:LOCALAPPDATA\D3DSCache\*\",\"$env:LOCALAPPDATA\Intel\IntelGraphicsSoftware\*\",\"$env:LOCALAPPDATA\Intel\ShaderCache\*\") { Remove-Item -Path $p -Recurse -Force -ErrorAction SilentlyContinue }"

echo === [3/6] Disabling HVCI (Memory Integrity), VBS, Hypervisor, MPO, HAGS, Fast Startup ===
reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v Enabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v EnableVirtualizationBasedSecurity /t REG_DWORD /d 0 /f >nul 2>&1
bcdedit /set hypervisorlaunchtype off >nul 2>&1

reg add "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v OverlayTestMode /t REG_DWORD /d 5 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 0 /f >nul 2>&1

:: Keep Browser Hardware Acceleration enabled so 4K video decode stays on GPU Video Decode (prevents CPU overheating)
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($rp in 'HKLM:\SOFTWARE\Policies\Google\Chrome','HKLM:\SOFTWARE\Policies\Microsoft\Edge') { $v = (Get-ItemProperty -Path $rp -Name 'HardwareAccelerationModeEnabled' -ErrorAction SilentlyContinue).HardwareAccelerationModeEnabled; if ($v -eq 0) { Remove-ItemProperty -Path $rp -Name 'HardwareAccelerationModeEnabled' -Force -ErrorAction SilentlyContinue } }"

:: Disable Edge background boost that injects early GPU hooks at startup
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v BackgroundModeEnabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v StartupBoostEnabled /t REG_DWORD /d 0 /f >nul 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -Command "$rk = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'; $p = Get-ItemProperty $rk -ErrorAction SilentlyContinue; if ($p) { $p.PSObject.Properties | Where-Object { $_.Name -like 'MicrosoftEdgeAutoLaunch*' } | ForEach-Object { Remove-ItemProperty -Path $rk -Name $_.Name -Force -ErrorAction SilentlyContinue } }"

echo === [4/6] Disabling PCIe ASPM Link State Power Management ===
powercfg /setacvalueindex SCHEME_CURRENT SUB_PCIEXPRESS ASPM 0 >nul 2>&1
powercfg /setdcvalueindex SCHEME_CURRENT SUB_PCIEXPRESS ASPM 0 >nul 2>&1
powercfg /setactive SCHEME_CURRENT >nul 2>&1

echo === [5/6] Stripping Intel Companion/Overlay/Telemetry Services (Pure Driver Mode) ===
for %%s in (IntelGraphicsSoftwareService igfxCUIService2.0.0.0 cplspcon IntelCpHDCPSvc ESRV_SVC_QUEENCREEK SystemUsageReportSvc_QUEENCREEK PRI-Driver) do (
    net stop %%s /y >nul 2>&1
    sc config %%s start= disabled >nul 2>&1
)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Process -Name 'IntelGraphicsSoftware*' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue; foreach ($rk in 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run') { $p = Get-ItemProperty $rk -ErrorAction SilentlyContinue; if ($p) { $p.PSObject.Properties | Where-Object { $_.Name -match 'Intel.*Graphics' } | ForEach-Object { Remove-ItemProperty -Path $rk -Name $_.Name -Force -ErrorAction SilentlyContinue } } }"

echo === [6/6] Applying Intel Iris Xe Registry Anti-Deadlock (PSR1/PSR2/DRRS/FBC/DPST) ===
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' -ErrorAction SilentlyContinue | Where-Object { $_.PSChildName -match '^\d{4}$' } | ForEach-Object { $p = Get-ItemProperty $_.PSPath; if ($p.MatchingDeviceId -match 'VEN_8086' -or $p.DriverDesc -match 'Intel') { $ftc = if ($null -ne $p.FeatureTestControl) { [int]$p.FeatureTestControl } else { 4608 }; $newFtc = $ftc -bor 0x810; Set-ItemProperty -Path $_.PSPath -Name 'FeatureTestControl' -Value $newFtc -Type DWord; Set-ItemProperty -Path $_.PSPath -Name 'PSR2Disable' -Value 1 -Type DWord; Set-ItemProperty -Path $_.PSPath -Name 'Psr2DrrsEnable' -Value 0 -Type DWord; Set-ItemProperty -Path $_.PSPath -Name 'Disable_OverlayDSQualityEnhancement' -Value 1 -Type DWord; Set-ItemProperty -Path $_.PSPath -Name 'PowerDpstAggressivenessLevel' -Value ([byte[]](0,0,0,0)) -Type Binary; Write-Output ('Patched GPU: ' + $p.DriverDesc + ' (' + $p.DriverVersion + ') FeatureTestControl=' + $newFtc) } }"

echo.
echo [DONE] Core anti-deadlock configuration applied.
echo IMPORTANT: Reboot and enter BIOS, then set "Intel(R) VT-d Feature" = Disabled!
if "%SILENT_MODE%"=="0" pause
exit /b 0
