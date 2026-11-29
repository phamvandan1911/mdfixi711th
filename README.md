🌐 **Language:** **English** | [Tiếng Việt](README.vi.md)

# mdfixi711th — Complete Guide & One-Click Fix for Intel 11th Gen (Iris Xe) Freezes on Windows

A comprehensive all-in-one Windows 10/11 (x64) installer (**`mdfixi711th.exe`**) and technical guide to permanently fix **hard freezes, unresponsive mouse/keyboard, black-screen deadlocks, and `igdkmdn64.sys` crashes** on **Intel 11th Gen Tiger Lake (i5-1135G7 / i7-1165G7 with Intel Iris Xe Graphics)** systems.

---

## 👤 Author & Technical Support

- **Author:** **Pham Van Thuong**
- **Phone / Zalo:** `+84925604604`
- **Telegram:** [@pvthuongdng](https://t.me/pvthuongdng) (`@pvthuongdng`)

---

## ☕ Support / Donate (If This Fix Saved Your Laptop)

If this detailed guide and installer resolved your Intel Iris Xe freezing issue, your support keeps this project maintained!

| VietQR / Bank Transfer (Vietnam) | Crypto — USDT (Tron TRC20 Network) |
| :---: | :---: |
| <img src="assets/donate-vietqr-vib.jpg" alt="VietQR VIB - PHAM VAN THUONG - 102658" width="260"/> | <img src="assets/donate-usdt-trc20.png" alt="USDT TRC20 - TPCjDBmo8hsruCaHCqdaSSTKJvVLbGBqRS" width="260"/> |
| **Bank:** VIB (Vietnam International Bank)<br/>**Account Name:** `PHAM VAN THUONG`<br/>**Account Number:** **`102658`** | **Network:** **Tron (`TRC20`)**<br/>**Wallet Address:**<br/>`TPCjDBmo8hsruCaHCqdaSSTKJvVLbGBqRS` |

---

## 1. Affected Systems & Exact Symptoms

This issue is commonly seen on **Intel 11th Gen (Tiger Lake)** laptops and mini-PCs running **Windows 10 / Windows 11 x64** with integrated **Intel Iris Xe Graphics** (such as Lenovo ThinkPad L14 / T14 / X1, Dell Inspiron / Latitude, HP ProBook / EliteBook, Asus, Acer, etc.):

- **Sudden Hard Freeze / Deadlock:** The entire screen freezes completely (or goes black), the mouse cursor and keyboard stop responding, shortcuts like `Ctrl+Alt+Del` or `Win+Ctrl+Shift+B` do nothing, and the **only way out is holding the physical Power button** to force a hard shutdown.
- **Repeated Crashes Right After Boot:** Often occurs 2–3+ times in a row within minutes after logging into Windows, during normal web browsing, scrolling, video playback, or idle-to-active transitions.
- **The "Works After Reinstall, Freezes Again After Shutdown/Restart" Pattern:**
  - Removing the Intel Iris Xe driver (falling back to Basic Display) and reinstalling Intel's driver often makes the machine seem stable during that first session.
  - However, **as soon as you Shut Down or Restart and use the laptop for a few minutes, the exact same freeze returns.**
- **Hardware Is Actually Healthy:** On affected machines tested under Linux (`i915` + Mesa `iris`), graphics stress tests and daily usage run without freezing — confirming the root cause is a **Windows driver + power-state + IOMMU (`VT-d`) + HVCI deadlock**, NOT a dead CPU/GPU.

---

## 2. Root Cause Breakdown (Why It Freezes & Why It Comes Back)

1. **IOMMU (`Intel VT-d`) DMA + HVCI/VBS Contention with `igdkmdn64.sys`:**
   When **`Intel(R) VT-d`** is enabled in BIOS alongside Windows **Memory Integrity (HVCI)**, **VBS**, and **Hypervisor**, Iris Xe (`igdkmdn64.sys`) DMA mappings and display plane transitions can deadlock under Windows DWM scheduling.
2. **Why It Breaks Again Right After Shutdown / Restart:**
   - **Fast Startup (`HiberbootEnabled=1`)** persists corrupted kernel/GPU driver state across shutdowns instead of performing a clean initialization.
   - **Intel Companion & Overlay Services at Boot:** Installing Intel's full package registers background services (`IntelGraphicsSoftwareService`, `igfxCUIService2.0.0.0`, `cplspcon`, `IntelCpHDCPSvc`) and startup/telemetry agents (`ESRV_SVC_QUEENCREEK`, `SystemUsageReportSvc_QUEENCREEK`). On reboot, these services hook D3D/overlay paths (`D3DSCache`, Intel Shader Cache) alongside Edge Startup Boost, triggering early boot deadlocks.
   - **Windows Update Driver Overwrite:** Unless locked, Windows Update silently downgrades or replaces the driver/OEM config in the background.
3. **Aggressive Windows Display Composition & Iris Xe Power Saving:**
   - **MPO (Multi-Plane Overlay)** and **HAGS (Hardware-Accelerated GPU Scheduling)** collide with Iris Xe scanout planes.
   - **PSR / PSR2 (Panel Self Refresh)**, **DRRS**, **FBC (Frame Buffer Compression)**, **DPST (Display Power Saving Technology)**, and **PCIe ASPM** aggressively gate display links and refresh clocks, causing hang/deadlock states when waking the display pipeline.
4. **Why Browser Hardware Acceleration Must Stay ON (Thermal Warning):**
   Some online guides tell users to disable Chrome/Edge Hardware Acceleration. Verified thermal testing on `i7-1165G7` showed that disabling browser GPU acceleration forces 4K video decode onto CPU cores (spiking CPU usage to **58–70%** and temperatures up to **94 °C / thermal throttling**), whereas keeping GPU Video Decode enabled runs the same 4K stream at **~11% CPU / ~45 °C** and **~41 °C GPU**. Therefore, this fix **preserves browser Hardware Acceleration**!

---

## 3. Complete Solution Packaged in `mdfixi711th.exe`

Instead of manually editing dozens of registry keys, services, power plans, and update policies after every driver install, **`mdfixi711th.exe`** automates the entire verified sequence in the correct order:

### Step A — Clean Official Intel Iris Xe Driver `32.0.101.7092`
- Installs Intel's official `gfx_win_101.7092.exe` package silently (`-s --overwrite`), verified during CI build by SHA256 (`9643CC60A899CEADF65DF2EC80C17CDB69DAEB41CDB2C9CCDE0D214A79F968F8`) and Intel Corporation Authenticode signature.
- Executed **first**, before stripping bloat services and patching GPU registry keys (otherwise Intel's installer resets them).

### Step B — Core Anti-Deadlock Patch (`apply_gpu_fix.bat`)
1. **Pure Driver Mode:** Stops and disables `IntelGraphicsSoftwareService`, `igfxCUIService2.0.0.0`, `cplspcon`, `IntelCpHDCPSvc`, and Intel/telemetry services (`ESRV_SVC_QUEENCREEK`, `SystemUsageReportSvc_QUEENCREEK`, `PRI-Driver`), removes Intel Graphics startup autoruns, and cleans `D3DSCache` + Intel Shader Cache — leaving only the lean, stable `igdkmdn64.sys` kernel driver active.
2. **OS & Memory Isolation Fixes:** Disables **HVCI** (`Enabled=0`), **VBS** (`EnableVirtualizationBasedSecurity=0`), and **Hypervisor** (`bcdedit /set hypervisorlaunchtype off`).
3. **Display Pipeline & Power Fixes:**
   - Disables **MPO** (`OverlayTestMode=5`), **HAGS** (`HwSchMode=1`), and **Fast Startup** (`HiberbootEnabled=0`).
   - Disables **PCIe ASPM** (`ASPM=0` on AC & DC) and Edge Startup Boost/Background Mode.
   - **Preserves Browser GPU Video Decode** (removes any old `HardwareAccelerationModeEnabled=0` policy if present).
4. **Intel GPU Registry Anti-Deadlock Patch:** Applies `FeatureTestControl |= 0x810` (disables PSR1 + FBC), `PSR2Disable=1`, `Psr2DrrsEnable=0`, `Disable_OverlayDSQualityEnhancement=1`, and `PowerDpstAggressivenessLevel=0`.

### Step C — Lock Windows, Driver & Store Auto-Updates (`lock_updates.bat`, Optional)
- Disables `wuauserv`, `UsoSvc`, `DoSvc`, `WaaSMedicSvc`, `InstallService`, update policies (`ExcludeWUDriversInQualityUpdate=1`, `SearchOrderConfig=0`), and update scheduled tasks so Windows Update cannot overwrite your working driver.

### Step D — Mandatory BIOS Step: Disable `Intel(R) VT-d`
At the end of installation, **`mdfixi711th.exe`** displays a localized step-by-step **BIOS VT-d Guide** in your selected language.

---

## 4. Download & Step-by-Step Installation Guide

### Download
- Get **`mdfixi711th.exe`** from **[GitHub Releases (Latest)](https://github.com/phamvandan1911/mdfixi711th/releases/latest)**.

### Installation Steps
1. **Run as Administrator:** Double-click `mdfixi711th.exe` and accept the UAC prompt.
2. **Choose Language:** Select any of the **13 supported languages** (`English`, `Tiếng Việt`, `简体中文`, `繁體中文`, `日本語`, `한국어`, `Français`, `Deutsch`, `Español`, `Português`, `Русский`, `ไทย`, `Bahasa Indonesia`).
3. **Select Components:** Keep all 3 defaults checked (**Core Anti-Deadlock Fix + Official Intel Driver 32.0.101.7092 + Lock Updates**) unless you already installed `32.0.101.7092`.
4. **Wait for Completion:** Your screen may flicker briefly during driver installation — wait until the installer reaches the **BIOS VT-d Guide** screen.
5. **Disable `Intel(R) VT-d Feature` in BIOS:**
   - Click **Next** → choose **Yes, restart the computer now**.
   - Repeatedly press your BIOS key at the boot logo:
     - **Lenovo ThinkPad:** `F1` (or `Enter` then `F1`)
     - **Dell / Asus / Acer:** `F2`
     - **HP:** `F10` (or `Esc` then `F10`)
     - **Desktop / Other:** `Del` or `F2`
   - Go to **`Security -> Virtualization`** (or **`Advanced -> System Agent / CPU Configuration`**).
   - Change **`Intel(R) VT-d Feature`** (or **`VT-d`**) to **`Disabled`**.
     > *(You may leave **`Intel(R) Virtualization Technology (VT-x)`** Enabled for VMs/emulators.)*
   - Press **`F10`** → **Save & Exit** → **Yes**.

---

## 5. Rollback / Restore Windows Defaults Anytime

Two one-click restore scripts are automatically saved inside `C:\Program Files\mdfixi711th\` (and Start Menu → **MD Fix Intel i7 11th Gen**):
- **`Enable-WindowsUpdate.bat`** *(Run as administrator)* — Re-enables Windows Update, Microsoft Store downloads, and Windows Driver searching.
- **`Restore-Defaults.bat`** *(Run as administrator)* — Restores HVCI, VBS, Hypervisor, MPO, HAGS, Fast Startup, PCIe ASPM, and Intel services to stock Windows defaults.

---

## 6. Frequently Asked Questions (FAQ)

- **Why is the installer ~745 MB?**
  It embeds the complete, unmodified official Intel Iris Xe driver `gfx_win_101.7092.exe` (~745 MB) so you can fix machines offline without relying on Windows Update.
- **Do I lose VMware / Docker / Android Emulator if I turn off VT-d?**
  In almost all consumer laptops, disabling **VT-d** (I/O MMU passthrough) while keeping **VT-x** Enabled allows VirtualBox/Android Studio/normal VMs to run. Note that disabling Windows `Hypervisor` / `VBS` / `HVCI` stops Hyper-V / WSL2; if you specifically need Hyper-V/WSL2 later, run `Restore-Defaults.bat` to test whether disabling `VT-d` + GPU registry patches alone suffices on your BIOS version.
- **What if I already installed `32.0.101.7092` earlier?**
  You can uncheck the Driver component during setup and run only **Core Anti-Deadlock Fix** + **Lock Updates**.

---

## 🏷️ Tags & Hashtags

`#mdfixi711th` `#Intel11thGen` `#TigerLake` `#IntelIrisXe` `#IrisXe` `#i71165G7` `#i51135G7` `#igdkmdn64` `#igdkmdn64sys` `#Windows11` `#Windows10` `#WindowsFreezeFix` `#LaptopFreezeFix` `#HardFreeze` `#BlackScreenFix` `#AntiDeadlock` `#IntelGraphics` `#DisableVTd` `#DisableHVCI` `#DisableMPO` `#DisablePSR` `#DisableHAGS` `#ThinkPad` `#ThinkPadL14` `#TechSupport` `#PhamVanThuong`
