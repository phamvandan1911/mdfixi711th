# mdfixi711th — Intel 11th Gen Iris Xe Anti-Deadlock & Driver Installer

Universal Windows x64 installer (`mdfixi711th.exe`) for **Intel 11th Gen (Tiger Lake) Iris Xe Graphics** systems experiencing `igdkmdn64.sys` hard freezes / black-screen deadlocks on Windows 10/11.

## Author & Support
- **Author:** Pham Van Thuong
- **Phone / Zalo:** `+84925604604`
- **Telegram:** `@pvthuongdng`

## What Is Included (Package 2)
1. **Core Anti-Deadlock System & GPU Patch (`apply_gpu_fix.bat`)** *(Required)*
   - Disables HVCI (Memory Integrity), VBS, and Hypervisor launch overhead (`bcdedit /set hypervisorlaunchtype off`)
   - Disables MPO (`OverlayTestMode=5`), HAGS (`HwSchMode=1`), Fast Startup (`HiberbootEnabled=0`), and PCIe ASPM (`ASPM=0`)
   - Keeps browser GPU Hardware Acceleration enabled (so 4K video stays on GPU Video Decode instead of spiking CPU temperatures)
   - Cleans `D3DSCache` / Intel shader caches and disables Intel companion/overlay/telemetry services (`IntelGraphicsSoftwareService`, `igfxCUIService2.0.0.0`, `cplspcon`, `IntelCpHDCPSvc`, `ESRV_SVC_QUEENCREEK`, `SystemUsageReportSvc_QUEENCREEK`) while keeping the core `igdkmdn64.sys` driver active
   - Patches Intel GPU registry keys (`FeatureTestControl |= 0x810`, `PSR2Disable=1`, `Psr2DrrsEnable=0`, `Disable_OverlayDSQualityEnhancement=1`, `PowerDpstAggressivenessLevel=0`)
2. **Official Intel Iris Xe Driver `32.0.101.7092` (`gfx_win_101.7092.exe`)** *(Optional, checked by default)*
   - Downloaded directly during CI build from Intel's official mirror and verified against SHA256 `9643CC60A899CEADF65DF2EC80C17CDB69DAEB41CDB2C9CCDE0D214A79F968F8`
   - Installed silently before applying the Pure Driver Mode strip and GPU registry patch
3. **Lock Windows, Driver & Store Auto-Updates (`lock_updates.bat`)** *(Optional, checked by default)*
   - Prevents Windows Update from overwriting the patched Intel Iris Xe driver and settings
4. **Restore Utilities** *(Always copied to install folder)*
   - `Enable-WindowsUpdate.bat`
   - `Restore-Defaults.bat`

## Required BIOS Step After Installation
At the end of installation, the wizard displays localized instructions to:
1. Restart into BIOS (`F1` ThinkPad, `F2` Dell/Asus/Acer, `F10` HP, `Del` Desktop)
2. Go to **Security / Advanced / Virtualization**
3. Set **`Intel(R) VT-d Feature`** to **`Disabled`**
4. Press **`F10`** to Save & Exit

## Supported Installer Languages
English, Tiếng Việt, 简体中文, 繁體中文, 日本語, 한국어, Français, Deutsch, Español, Português, Русский, ไทย, Bahasa Indonesia.

## Automated Build
GitHub Actions workflow [`.github/workflows/build.yml`](.github/workflows/build.yml) downloads the official Intel driver package, verifies its SHA256 checksum and Authenticode signature, compiles `mdfixi711th.iss` using Inno Setup 6, and publishes `mdfixi711th.exe` to GitHub Releases.
