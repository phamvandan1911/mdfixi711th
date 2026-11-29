🌐 **Ngôn ngữ:** [English](README.md) | **Tiếng Việt**

# mdfixi711th — Hướng dẫn toàn tập & Bộ cài sửa lỗi treo máy Intel Gen 11 (Iris Xe) trên Windows

Bộ cài đặt tất-cả-trong-một (**`mdfixi711th.exe`**) dành cho Windows 10/11 (64-bit) kèm tài liệu phân tích chi tiết tình trạng, nguyên nhân gốc rễ và cách khắc phục triệt để lỗi **treo cứng máy, đơ chuột/phím, đen màn hình do `igdkmdn64.sys`** trên các dòng máy dùng CPU **Intel Core thế hệ 11 (Tiger Lake — `i5-1135G7`, `i7-1165G7` sử dụng card đồ họa tích hợp Intel Iris Xe Graphics)**.

---

## 👤 Thông tin tác giả & Hỗ trợ kỹ thuật

- **Tác giả:** **Pham Van Thuong** (Phạm Văn Thương)
- **Số điện thoại / Zalo:** `+84925604604`
- **Telegram:** [@pvthuongdng](https://t.me/pvthuongdng) (`@pvthuongdng`)

---

## ☕ Ủng hộ / Donate (Nếu bài viết & bộ cài giúp máy bạn hết lỗi)

Nếu giải pháp này giúp chiếc laptop của bạn thoát khỏi cảnh treo máy liên tục phải tắt nóng bằng nút nguồn, bạn có thể mời mình ly cà phê để tiếp tục duy trì các bản fix miễn phí cho cộng đồng:

| Chuyển khoản Ngân hàng (VietQR) | Tiền điện tử — USDT (Mạng Tron TRC20) |
| :---: | :---: |
| <img src="assets/donate-vietqr-vib.jpg" alt="VietQR VIB - PHẠM VĂN THƯƠNG - 102658" width="260"/> | <img src="assets/donate-usdt-trc20.png" alt="USDT TRC20 - TPCjDBmo8hsruCaHCqdaSSTKJvVLbGBqRS" width="260"/> |
| **Ngân hàng:** VIB (Ngân hàng Quốc Tế)<br/>**Chủ tài khoản:** `PHAM VAN THUONG` (`PHẠM VĂN THƯƠNG`)<br/>**Số tài khoản:** **`102658`** | **Mạng lưới:** **Tron (`TRC20`)**<br/>**Địa chỉ ví:**<br/>`TPCjDBmo8hsruCaHCqdaSSTKJvVLbGBqRS` |

---

## 1. Tình trạng máy & Dấu hiệu nhận biết lỗi

Lỗi này xuất hiện rất phổ biến trên các mẫu laptop / mini-PC dùng chip **Intel Core Gen 11 (Tiger Lake)** có iGPU **Intel Iris Xe Graphics** (đặc biệt hay gặp trên Lenovo ThinkPad L14 Gen 2 / T14 / X1, Dell, HP, Asus, Acer...) khi chạy **Windows 10 hoặc Windows 11**:

- **Treo cứng đột ngột (Hard Freeze / Deadlock):** Đang lướt web, mở tab trình duyệt, xem video hoặc vừa chuyển cửa sổ thì màn hình **đứng hình hoàn toàn** (hoặc đen màn hình), chuột và bàn phím mất tác dụng hoàn toàn. Bấm `Ctrl+Alt+Del` hay `Win+Ctrl+Shift+B` đều vô hiệu.
- **Buộc phải tắt nóng bằng nút nguồn:** Cách duy nhất để thoát là **nhấn giữ nút nguồn (Hard Power Off)**. Có nhiều máy bị treo liên tiếp 2–3 lần chỉ trong vài chục phút sau khi bật máy.
- **Hiện tượng "Xóa driver Iris cài lại thì chạy được, nhưng Shutdown / Restart xong lại treo tiếp":**
  - Khi người dùng gỡ driver Intel Iris Xe (hoặc để Windows về driver cơ bản) rồi cài lại gói `gfx_win_...`, máy chạy tạm ổn định trong phiên làm việc đó.
  - Tuy nhiên, **chỉ cần tắt máy (Shutdown) hoặc khởi động lại (Restart), mở lên dùng một chút là lỗi treo quay trở lại y như cũ.**
- **Phần cứng hoàn toàn không hỏng:** Khi kiểm tra thực tế trên Linux (nhân `i915` + `iris`), bài test đồ họa và sử dụng bình thường không bị treo — chứng minh đây 100% là **lỗi xung đột driver `igdkmdn64.sys` với tầng ảo hóa DMA (`VT-d`), bảo mật bộ nhớ (`HVCI`) và quản lý điện năng hiển thị của Windows**, không phải chết chip CPU/GPU.

---

## 2. Tại sao máy lại bị treo & vì sao Restart xong bị lại?

Qua quá trình kiểm tra log hệ thống và thông số phần cứng thực tế, nguyên nhân đến từ **4 mắt xích kết hợp**:

1. **Xung đột `Intel(R) VT-d` (IOMMU DMA) + `HVCI / VBS` với driver `igdkmdn64.sys`:**
   Khi BIOS bật `Intel(R) VT-d` cùng lúc với **Memory Integrity (HVCI)**, **VBS** và **Hypervisor** trên Windows, quá trình cấp phát/ánh xạ DMA của driver `igdkmdn64.sys` (Intel Iris Xe Gen 11) dễ rơi vào trạng thái **kẹt khóa chéo (deadlock)** khi chuyển trạng thái đồ họa, làm đứng cứng toàn bộ hệ thống.
2. **Thủ phạm khiến "cứ Shutdown/Restart lên là bị treo lại":**
   - **Fast Startup (`HiberbootEnabled=1`):** Khi bạn bấm Shutdown trên Windows mặc định, máy không tắt hẳn nhân Windows mà lưu trạng thái kernel/driver cũ vào file hibernation, mang theo cả trạng thái lỗi sang lần bật tiếp theo.
   - **Các dịch vụ phụ trợ & Overlay của Intel tự chạy khi khởi động:** Bộ cài đầy đủ của Intel cài kèm các service nền như `IntelGraphicsSoftwareService`, `igfxCUIService2.0.0.0`, `cplspcon`, `IntelCpHDCPSvc` cùng các service telemetry (`ESRV_SVC_QUEENCREEK`, `SystemUsageReportSvc_QUEENCREEK`), cộng với cache `D3DSCache` / `Intel ShaderCache` và tiến trình nền của Edge (`StartupBoost`). Ngay sau khi Reboot/Shutdown bật lại, các dịch vụ này móc vào luồng D3D/Overlay làm driver đồ họa treo lại sau ít phút sử dụng.
   - **Windows Update tự cài đè:** Nếu không khóa Update, Windows tự động tải lại driver OEM cũ hoặc ghi đè lại cấu hình hệ thống.
3. **Các tính năng tiết kiệm điện & ghép khung hình xung đột trên màn hình:**
   - **MPO (Multi-Plane Overlay)** và **HAGS (Hardware-Accelerated GPU Scheduling)** của Windows DWM xung đột với bộ đệm xuất hình của Iris Xe.
   - **PSR / PSR1 / PSR2 (Panel Self Refresh)**, **DRRS**, **FBC (Frame Buffer Compression)**, **DPST** và **PCIe ASPM** tự động ngắt/giảm xung liên kết hiển thị quá gắt gao gây đơ khung hình đột ngột.
4. **Cảnh báo quan trọng về nhiệt độ khi xem video 4K (Không tắt Hardware Acceleration của trình duyệt):**
   Nhiều mẹo trên mạng khuyên tắt Hardware Acceleration trong Chrome/Edge. Khi đo thực tế trên `i7-1165G7` lúc xem video 4K: nếu tắt GPU Acceleration, CPU phải gánh giải mã phần mềm (~58–70% tải) khiến **CPU nóng tới ~94 °C (bị bóp xung Thermal Throttling)**; trong khi **giữ nguyên GPU Video Decode** thì CPU chỉ chạy quanh **~11% / ~45 °C** và GPU chỉ **~41 °C**. Vì vậy bản fix chuẩn **giữ nguyên Hardware Acceleration trên trình duyệt**.

---

## 3. Cách khắc phục toàn diện đã gói gọn trong `mdfixi711th.exe`

Thay vì phải tự tay gõ hàng loạt lệnh PowerShell, Registry, Powercfg và cấu hình Service dễ sai sót (hoặc bị mất khi cài lại driver), bộ cài **`mdfixi711th.exe`** tự động xử lý trọn bộ theo đúng thứ tự chuẩn:

### Bước 1 trong bộ cài — Cài sạch Driver Intel Iris Xe `32.0.101.7092` (tùy chọn)
- Tích hợp sẵn bộ cài chính hãng `gfx_win_101.7092.exe` (được GitHub Actions tải trực tiếp từ máy chủ Intel, kiểm tra khớp SHA256 `9643CC60A899CEADF65DF2EC80C17CDB69DAEB41CDB2C9CCDE0D214A79F968F8` và chữ ký số hợp lệ của **Intel Corporation**).
- Cài đặt im lặng (`-s --overwrite`) **trước** khi dọn dịch vụ và vá Registry GPU (vì nếu cài driver sau sẽ bị reset cấu hình).

### Bước 2 trong bộ cài — Sửa lỗi chống treo cốt lõi (`apply_gpu_fix.bat`)
1. **Chế độ Driver thuần (Pure Driver Mode):** Dừng và vô hiệu hóa hoàn toàn các service phụ trợ gây xung đột lúc boot (`IntelGraphicsSoftwareService`, `igfxCUIService2.0.0.0`, `cplspcon`, `IntelCpHDCPSvc`, `ESRV_SVC_QUEENCREEK`, `SystemUsageReportSvc_QUEENCREEK`, `PRI-Driver`), gỡ tự khởi động phần mềm đồ họa Intel và xóa sạch `D3DSCache` / `ShaderCache` — chỉ giữ nhân driver `igdkmdn64.sys` hoạt động ổn định.
2. **Tắt lớp gây kẹt DMA/Hypervisor:** Tắt `HVCI` (`Enabled=0`), `VBS` (`EnableVirtualizationBasedSecurity=0`), và `Hypervisor` (`bcdedit /set hypervisorlaunchtype off`).
3. **Tắt các cơ chế gây treo trên Windows & Power:**
   - Tắt **MPO** (`OverlayTestMode=5`), tắt **HAGS** (`HwSchMode=1`), tắt **Fast Startup** (`HiberbootEnabled=0`), tắt **PCIe ASPM=0** và Edge `StartupBoost`/`BackgroundMode`.
   - **Giữ nguyên GPU Video Decode của Chrome/Edge** (tự gỡ policy `HardwareAccelerationModeEnabled=0` nếu trước đó từng bị chỉnh nhầm).
4. **Vá trực tiếp Registry GPU Intel Iris Xe:** Bật cờ tắt PSR1 + FBC (`FeatureTestControl |= 0x810`), đặt `PSR2Disable=1`, `Psr2DrrsEnable=0`, `Disable_OverlayDSQualityEnhancement=1`, `PowerDpstAggressivenessLevel=0`.

### Bước 3 trong bộ cài — Khóa Windows Update, Driver & Store (tùy chọn, khuyên dùng)
- Chạy `lock_updates.bat` để vô hiệu hóa `wuauserv`, `UsoSvc`, `DoSvc`, `WaaSMedicSvc`, `DriverSearching` và các Scheduled Tasks cập nhật tự động, đảm bảo Windows không tự cài đè driver lỗi sau này.

### Bước 4 (Bắt buộc ở tầng BIOS) — Tắt `Intel(R) VT-d Feature`
- Cuối quá trình cài đặt, trình cài đặt sẽ hiển thị bảng hướng dẫn trực quan để bạn vào BIOS tắt **`Intel(R) VT-d Feature` = `Disabled`**.

---

## 4. Hướng dẫn tải & sử dụng `mdfixi711th.exe`

### Tải về
- Tải file **`mdfixi711th.exe`** tại mục **[GitHub Releases (Bản mới nhất)](https://github.com/phamvandan1911/mdfixi711th/releases/latest)**.

### Các bước cài đặt
1. **Chạy với quyền Administrator:** Nhấp đúp vào `mdfixi711th.exe`, chọn **Yes** khi Windows hỏi quyền quản trị.
2. **Chọn ngôn ngữ:** Hộp thoại đầu tiên hỗ trợ **13 ngôn ngữ** (`Tiếng Việt`, `English`, `简体中文`, `繁體中文`, `日本語`, `한국어`, `Français`, `Deutsch`, `Español`, `Português`, `Русский`, `ไทย`, `Bahasa Indonesia`).
3. **Chọn thành phần cài đặt:** Giữ nguyên cả 3 mục mặc định (**Sửa lỗi cốt lõi + Driver Intel 32.0.101.7092 + Khóa Windows Update**). Nếu máy bạn đã cài sẵn bản `32.0.101.7092` rồi có thể bỏ tick mục Driver để cài chỉ trong vài giây.
4. **Chờ hoàn tất:** Màn hình có thể chớp nhẹ 1–2 lần trong lúc cài driver đồ họa. Khi xong, bộ cài sẽ mở trang **Hướng dẫn tắt VT-d trong BIOS**.
5. **Vào BIOS tắt `Intel(R) VT-d Feature`:**
   - Bấm **Next** → chọn **Khởi động lại máy ngay (Restart)**.
   - Ngay khi máy vừa bật nguồn hiện logo hãng, bấm liên tục phím vào BIOS:
     - **Lenovo ThinkPad:** `F1` (hoặc `Enter` rồi bấm `F1`)
     - **Dell / Asus / Acer:** `F2`
     - **HP:** `F10` (hoặc `Esc` rồi bấm `F10`)
     - **Máy bàn / Hãng khác:** `Del` hoặc `F2`
   - Tìm tới mục **`Security -> Virtualization`** (hoặc **`Advanced -> System Agent / CPU Configuration`**).
   - Chuyển **`Intel(R) VT-d Feature`** (hoặc **`VT-d`**) thành **`Disabled`**.
     > *(Lưu ý: Vẫn giữ **`Intel(R) Virtualization Technology (VT-x)`** = Enabled nếu bạn dùng máy ảo / giả lập.)*
   - Bấm **`F10`** → **Save & Exit** → **Yes** để lưu và vào lại Windows.

---

## 5. Cách khôi phục lại mặc định (Rollback)

Trong thư mục cài đặt (`C:\Program Files\mdfixi711th` hoặc Start Menu → **MD Fix Intel i7 11th Gen**), bộ cài đặt đã chép sẵn 2 file khôi phục:
- **`Enable-WindowsUpdate.bat`** *(Chuột phải -> Run as administrator)*: Bật lại Windows Update, Microsoft Store và Driver Search bình thường.
- **`Restore-Defaults.bat`** *(Chuột phải -> Run as administrator)*: Khôi phục lại `HVCI`, `VBS`, `Hypervisor`, `MPO`, `HAGS`, `Fast Startup`, `PCIe ASPM` và các service Intel về mặc định ban đầu rồi Restart máy.

---

## 6. Câu hỏi thường gặp (FAQ)

- **Tại sao file cài đặt nặng ~745 MB?**
  Vì bên trong đóng gói trọn bộ driver chính hãng `gfx_win_101.7092.exe` (~745 MB) của Intel để bạn cài offline sạch hoàn toàn mà không phụ thuộc vào Windows Update.
- **Tắt `VT-d` có ảnh hưởng dùng máy ảo / giả lập Android không?**
  Đa số phần mềm như VirtualBox, VMware hay giả lập Android chỉ cần **`VT-x`** (`Intel Virtualization Technology`), hoàn toàn chạy bình thường khi tắt **`VT-d`** (I/O MMU passthrough). Riêng Hyper-V / WSL2 sẽ tạm tắt do `Hypervisor`/`HVCI` bị vô hiệu hóa để tránh deadlock.
- **Nếu máy mình đang cài sẵn driver `32.0.101.7092` rồi thì chạy lại có sao không?**
  Hoàn toàn an toàn — bạn có thể bỏ tick mục cài lại driver (hoặc giữ nguyên cũng được), script `apply_gpu_fix.bat` vẫn sẽ tinh gọn dịch vụ và vá lại toàn bộ thông số chống treo chuẩn xác.

---

## 🏷️ Hashtag

`#mdfixi711th` `#IntelGen11` `#Intel11thGen` `#TigerLake` `#IntelIrisXe` `#IrisXe` `#i71165G7` `#i51135G7` `#igdkmdn64` `#igdkmdn64sys` `#SuaLoiTreoMay` `#LoiTreoMayIntel` `#FixFreeze` `#LaptopFreezeFix` `#BlackScreenFix` `#AntiDeadlock` `#Windows11` `#Windows10` `#TatVTd` `#DisableVTd` `#DisableHVCI` `#DisableMPO` `#DisablePSR` `#DisableHAGS` `#ThinkPad` `#ThinkPadL14` `#PhamVanThuong`
