; MD Fix Intel i7 11th Gen (Iris Xe) - Anti-Deadlock & Driver Installer
; Author: Pham Van Thuong | Phone: +84925604604 | Telegram: @pvthuongdng

#define MyAppName "MD Fix Intel i7 11th Gen (Iris Xe)"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Pham Van Thuong"
#define MyAppPhone "+84925604604"
#define MyAppTelegram "Tele: @pvthuongdng"

[Setup]
AppId={{9A3E4C1B-7F28-4B1E-9C4D-11A7092E5F01}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppSupportPhone={#MyAppPhone}
AppContact={#MyAppTelegram}
VersionInfoVersion=1.0.0.0
VersionInfoCompany={#MyAppPublisher}
VersionInfoDescription=Intel 11th Gen Iris Xe Anti-Deadlock Fix & Driver 32.0.101.7092 Installer
DefaultDirName={autopf}\mdfixi711th
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
OutputDir=dist
OutputBaseFilename=mdfixi711th
Compression=lzma2/fast
SolidCompression=no
DiskSpanning=no
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
ShowLanguageDialog=yes
LanguageDetectionMethod=uilanguage
WizardStyle=modern
AlwaysRestart=no
RestartIfNeededByRun=yes

[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"
Name: "vi"; MessagesFile: "lang\Vietnamese.isl"
Name: "zh_CN"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"
Name: "zh_TW"; MessagesFile: "compiler:Languages\ChineseTraditional.isl"
Name: "ja"; MessagesFile: "compiler:Languages\Japanese.isl"
Name: "ko"; MessagesFile: "compiler:Languages\Korean.isl"
Name: "fr"; MessagesFile: "compiler:Languages\French.isl"
Name: "de"; MessagesFile: "compiler:Languages\German.isl"
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"
Name: "pt"; MessagesFile: "compiler:Languages\Portuguese.isl"
Name: "ru"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "th"; MessagesFile: "compiler:Languages\Thai.isl"
Name: "id"; MessagesFile: "lang\Indonesian.isl"

[Components]
Name: "core"; Description: "{cm:CompCore}"; Types: full custom compact; Flags: fixed
Name: "driver"; Description: "{cm:CompDriver}"; Types: full
Name: "lockwu"; Description: "{cm:CompLockWU}"; Types: full

[Files]
Source: "scripts\apply_gpu_fix.bat"; DestDir: "{app}"; Components: core; Flags: ignoreversion
Source: "scripts\lock_updates.bat"; DestDir: "{app}"; Components: lockwu; Flags: ignoreversion
Source: "scripts\Enable-WindowsUpdate.bat"; DestDir: "{app}"; Components: core; Flags: ignoreversion
Source: "scripts\Restore-Defaults.bat"; DestDir: "{app}"; Components: core; Flags: ignoreversion
Source: "README.md"; DestDir: "{app}"; Components: core; Flags: ignoreversion
Source: "payload\gfx_win_101.7092.exe"; DestDir: "{tmp}"; Components: driver; Flags: deleteafterinstall

[Icons]
Name: "{group}\Apply Anti-Deadlock Fix"; Filename: "{app}\apply_gpu_fix.bat"
Name: "{group}\Enable Windows Update (Restore)"; Filename: "{app}\Enable-WindowsUpdate.bat"
Name: "{group}\Restore HVCI & GPU Defaults"; Filename: "{app}\Restore-Defaults.bat"

[Run]
Filename: "{tmp}\gfx_win_101.7092.exe"; Parameters: "-s --overwrite"; Components: driver; StatusMsg: "{cm:StatusDriver}"; Flags: waituntilterminated
Filename: "{app}\apply_gpu_fix.bat"; Parameters: "/silent"; Components: core; StatusMsg: "{cm:StatusFix}"; Flags: runhidden waituntilterminated
Filename: "{app}\lock_updates.bat"; Parameters: "/silent"; Components: lockwu; StatusMsg: "{cm:StatusLock}"; Flags: runhidden waituntilterminated

[CustomMessages]
; --- ENGLISH ---
en.WelcomeDesc=This wizard installs the Intel 11th Gen (Iris Xe) Anti-Deadlock Fix and official Intel Driver 32.0.101.7092.%n%nAuthor & Support:%n  Pham Van Thuong%n  Phone: +84925604604%n  Tele: @pvthuongdng%n%nClick Next to continue.
en.CompCore=Core Anti-Deadlock Fix (HVCI/VBS/MPO/HAGS/ASPM/PSR/Pure Driver Mode)
en.CompDriver=Official Intel Iris Xe Graphics Driver 32.0.101.7092 (~745 MB)
en.CompLockWU=Lock Windows Update, Driver Auto-Update & Store Updates (Recommended)
en.StatusDriver=Installing Intel Iris Xe Graphics Driver 32.0.101.7092 (please wait, screen may flicker)...
en.StatusFix=Applying Core Anti-Deadlock System & GPU Registry Patch...
en.StatusLock=Locking Windows Update & Driver Auto-Updates...
en.BiosPageTitle=Required Final Step: Disable Intel VT-d in BIOS
en.BiosPageSub=Please follow these instructions after restarting your PC to eliminate DMA/IOMMU GPU deadlocks completely.
en.BiosGuideText=IMPORTANT - BIOS VT-d CONFIGURATION GUIDE%n==================================================%n1. Restart your computer.%n2. Immediately press the BIOS key repeatedly at startup:%n   - Lenovo ThinkPad: F1 (or Enter then F1)%n   - Dell / Asus / Acer: F2%n   - HP: F10 (or Esc then F10)%n   - Desktop / Other: Del or F2%n3. Inside BIOS, navigate to:%n   Security -> Virtualization  (or Advanced -> CPU / System Agent Configuration)%n4. Find "Intel(R) VT-d Feature" (or "VT-d") and set it to [Disabled].%n   (You may keep "Intel(R) Virtualization Technology / VT-x" Enabled for VMs/emulators.)%n5. Press F10 -> Save & Exit -> Yes.%n%nRollback Scripts Saved In Install Folder:%n- Enable-WindowsUpdate.bat%n- Restore-Defaults.bat%n%nSupport: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
en.FinishBiosNote=%n%nIMPORTANT: After restarting, enter BIOS (F1/F2/F10/Del) and set Intel(R) VT-d Feature = Disabled, then Save & Exit!

; --- VIETNAMESE ---
vi.WelcomeDesc=Trình cài đặt gói sửa lỗi treo đứng Intel Gen 11 (Iris Xe) và Driver Intel 32.0.101.7092.%n%nThông tin tác giả & hỗ trợ:%n  Pham Van Thuong%n  SĐT / Zalo: +84925604604%n  Tele: @pvthuongdng%n%nNhấn Tiếp tục (Next) để bắt đầu.
vi.CompCore=Sửa lỗi treo máy cốt lõi (HVCI/VBS/MPO/HAGS/ASPM/PSR/Driver thuần)
vi.CompDriver=Cài đặt Driver Intel Iris Xe chính hãng 32.0.101.7092 (~745 MB)
vi.CompLockWU=Khóa cập nhật Windows Update, Driver & Store tự động (Khuyên dùng)
vi.StatusDriver=Đang cài đặt Driver Intel Iris Xe 32.0.101.7092 (màn hình có thể chớp nhẹ, vui lòng chờ)...
vi.StatusFix=Đang áp dụng cấu hình chống treo GPU & Registry Intel Iris Xe...
vi.StatusLock=Đang khóa tự động cập nhật Windows Update & Driver...
vi.BiosPageTitle=Bước bắt buộc cuối cùng: Tắt Intel VT-d trong BIOS
vi.BiosPageSub=Hãy làm theo hướng dẫn dưới đây khi khởi động lại máy để triệt tiêu hoàn toàn lỗi treo GPU.
vi.BiosGuideText=HƯỚNG DẪN TẮT VT-d TRONG BIOS (BẮT BUỘC)%n==================================================%n1. Khởi động lại máy tính (Restart).%n2. Ngay khi màn hình vừa bật logo hãng, bấm liên tục phím vào BIOS:%n   - Lenovo ThinkPad: F1 (hoặc Enter rồi bấm F1)%n   - Dell / Asus / Acer: F2%n   - HP: F10 (hoặc Esc rồi F10)%n   - Máy bàn / Hãng khác: Del hoặc F2%n3. Trong BIOS, tìm tới mục:%n   Security -> Virtualization  (hoặc Advanced -> System Agent / CPU Configuration)%n4. Tìm dòng "Intel(R) VT-d Feature" (hoặc "VT-d") và chuyển thành [Disabled].%n   (Vẫn có thể giữ nguyên Intel VT-x Enabled nếu cần dùng máy ảo/giả lập.)%n5. Bấm F10 -> Save & Exit -> Yes để lưu và khởi động lại.%n%nFile khôi phục mặc định đã lưu sẵn trong thư mục cài đặt:%n- Enable-WindowsUpdate.bat (Mở lại Windows Update)%n- Restore-Defaults.bat (Khôi phục mặc định hệ thống)%n%nHỗ trợ: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
vi.FinishBiosNote=%n%nLƯU Ý QUAN TRỌNG: Khi khởi động lại, hãy vào BIOS (F1/F2/F10/Del), tắt Intel(R) VT-d Feature = Disabled rồi nhấn F10 lưu lại!

; --- CHINESE SIMPLIFIED ---
zh_CN.WelcomeDesc=本向导将安装 Intel 第11代 (Iris Xe) 防死机修复补丁及官方显卡驱动 32.0.101.7092。%n%n作者与技术支持:%n  Pham Van Thuong%n  电话: +84925604604%n  Tele: @pvthuongdng%n%n点击“下一步”继续。
zh_CN.CompCore=核心防死机修复 (禁用 HVCI/VBS/MPO/HAGS/ASPM/PSR 及精简后台服务)
zh_CN.CompDriver=官方 Intel Iris Xe 显卡驱动 32.0.101.7092 (~745 MB)
zh_CN.CompLockWU=锁定 Windows Update、驱动及商店自动更新 (推荐)
zh_CN.StatusDriver=正在安装 Intel Iris Xe 驱动 32.0.101.7092 (屏幕可能闪烁，请稍候)...
zh_CN.StatusFix=正在应用核心防死机系统与显卡注册表修复...
zh_CN.StatusLock=正在锁定 Windows 与驱动自动更新...
zh_CN.BiosPageTitle=最后关键步骤：在 BIOS 中关闭 Intel VT-d
zh_CN.BiosPageSub=重启后请按以下步骤操作，以彻底解决核显死机问题。
zh_CN.BiosGuideText=BIOS 关闭 VT-d 操作指南%n==================================================%n1. 重启电脑。%n2. 开机出现品牌 Logo 时连续按以下快捷键进入 BIOS:%n   - Lenovo ThinkPad: F1%n   - Dell / Asus / Acer: F2%n   - HP: F10%n   - 台式机 / 其他: Del 或 F2%n3. 在 BIOS 中找到：%n   Security -> Virtualization (或 Advanced -> CPU Configuration)%n4. 将 "Intel(R) VT-d Feature" (或 "VT-d") 设置为 [Disabled]。%n5. 按 F10 保存并退出 (Save & Exit)。%n%n还原脚本位于安装目录: Enable-WindowsUpdate.bat / Restore-Defaults.bat%n支持: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
zh_CN.FinishBiosNote=%n%n重要提示：重启后请进入 BIOS (F1/F2/F10/Del) 将 Intel(R) VT-d Feature 设为 Disabled 并按 F10 保存退出！

; --- CHINESE TRADITIONAL ---
zh_TW.WelcomeDesc=本精靈將安裝 Intel 第11代 (Iris Xe) 防當機修復與官方驅動程式 32.0.101.7092。%n%n作者與技術支援:%n  Pham Van Thuong%n  電話: +84925604604%n  Tele: @pvthuongdng%n%n按「下一步」繼續。
zh_TW.CompCore=核心防當機修復 (HVCI/VBS/MPO/HAGS/ASPM/PSR/純驅動模式)
zh_TW.CompDriver=官方 Intel Iris Xe 顯示卡驅動 32.0.101.7092 (~745 MB)
zh_TW.CompLockWU=鎖定 Windows Update、驅動與商店自動更新 (建議)
zh_TW.StatusDriver=正在安裝 Intel Iris Xe 驅動 32.0.101.7092 (螢幕可能會閃爍，請稍候)...
zh_TW.StatusFix=正在套用核心防當機與 GPU 登錄檔修復...
zh_TW.StatusLock=正在鎖定 Windows 與驅動自動更新...
zh_TW.BiosPageTitle=最後必要步驟：在 BIOS 中停用 Intel VT-d
zh_TW.BiosPageSub=重新開機後請依照以下步驟操作，以徹底解決畫面凍結問題。
zh_TW.BiosGuideText=BIOS 停用 VT-d 操作指南%n==================================================%n1. 重新啟動電腦。%n2. 開機時連續按下 BIOS 快速鍵:%n   - Lenovo ThinkPad: F1 | Dell / Asus / Acer: F2 | HP: F10 | Del%n3. 前往 Security -> Virtualization (或 Advanced -> CPU Configuration)。%n4. 將 "Intel(R) VT-d Feature" 設為 [Disabled]。%n5. 按 F10 儲存並離開 (Save & Exit)。%n%n支援: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
zh_TW.FinishBiosNote=%n%n重要提示：重開機時請進入 BIOS 將 Intel(R) VT-d Feature 設為 Disabled 並儲存！

; --- JAPANESE ---
ja.WelcomeDesc=Intel 第11世代 (Iris Xe) フリーズ対策パッチおよび公式ドライバ 32.0.101.7092 をインストールします。%n%n作成者・サポート:%n  Pham Van Thuong%n  電話: +84925604604%n  Tele: @pvthuongdng%n%n「次へ」をクリックして続行してください。
ja.CompCore=フリーズ対策コア修正 (HVCI/VBS/MPO/HAGS/ASPM/PSR無効化)
ja.CompDriver=Intel Iris Xe 公式グラフィックスドライバ 32.0.101.7092 (~745 MB)
ja.CompLockWU=Windows Update / ドライバ / ストア自動更新をロック (推奨)
ja.StatusDriver=Intel Iris Xe ドライバ 32.0.101.7092 をインストール中...
ja.StatusFix=フリーズ対策システムとGPUレジストリを適用中...
ja.StatusLock=Windows Update 自動更新をロック中...
ja.BiosPageTitle=最終必須手順：BIOS で Intel VT-d を無効化
ja.BiosPageSub=再起動後、以下の手順で BIOS 設定を変更してください。
ja.BiosGuideText=BIOS で Intel VT-d を無効化する手順%n==================================================%n1. PCを再起動します。%n2. 起動ロゴ表示中に BIOS キーを連打します (ThinkPad: F1 / Dell・Asus・Acer: F2 / HP: F10 / Del)。%n3. Security -> Virtualization (または Advanced -> CPU設定) を開きます。%n4. "Intel(R) VT-d Feature" を [Disabled] に設定します。%n5. F10 を押して保存し終了します (Save & Exit)。%n%nサポート: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
ja.FinishBiosNote=%n%n重要：再起動後、BIOS (F1/F2/F10/Del) で Intel(R) VT-d Feature を Disabled に設定して保存してください！

; --- KOREAN ---
ko.WelcomeDesc=Intel 11세대 (Iris Xe) 프리징 방지 패치 및 공식 드라이버 32.0.101.7092를 설치합니다.%n%n제작자 및 지원:%n  Pham Van Thuong%n  전화: +84925604604%n  Tele: @pvthuongdng%n%n계속하려면 다음을 클릭하세요.
ko.CompCore=핵심 프리징 방지 수정 (HVCI/VBS/MPO/HAGS/ASPM/PSR 비활성화)
ko.CompDriver=공식 Intel Iris Xe 그래픽 드라이버 32.0.101.7092 (~745 MB)
ko.CompLockWU=Windows Update, 드라이버 및 스토어 자동 업데이트 잠금 (권장)
ko.StatusDriver=Intel Iris Xe 드라이버 32.0.101.7092 설치 중...
ko.StatusFix=핵심 프리징 방지 시스템 및 GPU 레지스트리 적용 중...
ko.StatusLock=Windows Update 자동 업데이트 잠금 중...
ko.BiosPageTitle=필수 마지막 단계: BIOS에서 Intel VT-d 비활성화
ko.BiosPageSub=PC를 다시 시작한 후 아래 지침에 따라 BIOS에서 VT-d를 끄세요.
ko.BiosGuideText=BIOS VT-d 비활성화 안내%n==================================================%n1. PC를 다시 시작합니다.%n2. 부팅 로고 화면에서 BIOS 키를 반복해서 누릅니다 (ThinkPad: F1 / Dell·Asus·Acer: F2 / HP: F10 / Del).%n3. Security -> Virtualization (또는 Advanced) 메뉴로 이동합니다.%n4. "Intel(R) VT-d Feature" 항목을 [Disabled]로 변경합니다.%n5. F10 키를 눌러 저장하고 종료합니다.%n%n지원: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
ko.FinishBiosNote=%n%n중요: 재부팅 후 BIOS(F1/F2/F10/Del)에서 Intel(R) VT-d Feature를 Disabled로 설정하고 저장하세요!

; --- FRENCH ---
fr.WelcomeDesc=Cet assistant installe le correctif anti-blocage Intel 11e Gen (Iris Xe) et le pilote officiel 32.0.101.7092.%n%nAuteur & Support :%n  Pham Van Thuong%n  Tél : +84925604604%n  Tele: @pvthuongdng%n%nCliquez sur Suivant pour continuer.
fr.CompCore=Correctif anti-blocage principal (HVCI/VBS/MPO/HAGS/ASPM/PSR)
fr.CompDriver=Pilote officiel Intel Iris Xe 32.0.101.7092 (~745 Mo)
fr.CompLockWU=Bloquer les mises à jour Windows, Pilotes et Store (Recommandé)
fr.StatusDriver=Installation du pilote Intel Iris Xe 32.0.101.7092...
fr.StatusFix=Application du correctif système et registre GPU...
fr.StatusLock=Verrouillage de Windows Update...
fr.BiosPageTitle=Étape finale requise : Désactiver Intel VT-d dans le BIOS
fr.BiosPageSub=Suivez ces instructions au redémarrage pour éliminer définitivement les blocages GPU.
fr.BiosGuideText=GUIDE BIOS - DÉSACTIVER VT-d%n==================================================%n1. Redémarrez votre PC.%n2. Appuyez sur la touche BIOS au démarrage (ThinkPad: F1 | Dell/Asus/Acer: F2 | HP: F10 | Del).%n3. Allez dans Security -> Virtualization (ou Advanced).%n4. Réglez "Intel(R) VT-d Feature" sur [Disabled].%n5. Appuyez sur F10 pour enregistrer et quitter.%n%nSupport : Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
fr.FinishBiosNote=%n%nIMPORTANT : Au redémarrage, entrez dans le BIOS et désactivez Intel(R) VT-d Feature, puis enregistrez (F10) !

; --- GERMAN ---
de.WelcomeDesc=Dieser Assistent installiert den Intel Gen 11 (Iris Xe) Anti-Freeze-Fix und den offiziellen Treiber 32.0.101.7092.%n%nAutor & Support:%n  Pham Van Thuong%n  Tel: +84925604604%n  Tele: @pvthuongdng%n%nKlicken Sie auf Weiter, um fortzufahren.
de.CompCore=Kern-Anti-Freeze-Fix (HVCI/VBS/MPO/HAGS/ASPM/PSR)
de.CompDriver=Offizieller Intel Iris Xe Grafiktreiber 32.0.101.7092 (~745 MB)
de.CompLockWU=Windows Update, Treiber- & Store-Updates sperren (Empfohlen)
de.StatusDriver=Installiere Intel Iris Xe Treiber 32.0.101.7092...
de.StatusFix=Wende Anti-Freeze-System- & GPU-Patch an...
de.StatusLock=Sperre Windows Update...
de.BiosPageTitle=Erforderlicher letzter Schritt: Intel VT-d im BIOS deaktivieren
de.BiosPageSub=Bitte führen Sie diese Schritte nach dem Neustart durch, um GPU-Freezes zu beheben.
de.BiosGuideText=BIOS-ANLEITUNG: VT-d DEAKTIVIEREN%n==================================================%n1. Starten Sie den PC neu.%n2. Drücken Sie beim Start die BIOS-Taste (ThinkPad: F1 | Dell/Asus/Acer: F2 | HP: F10 | Del).%n3. Gehen Sie zu Security -> Virtualization (oder Advanced).%n4. Setzen Sie "Intel(R) VT-d Feature" auf [Disabled].%n5. Drücken Sie F10 zum Speichern & Beenden.%n%nSupport: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
de.FinishBiosNote=%n%nWICHTIG: Nach dem Neustart BIOS öffnen und Intel(R) VT-d Feature auf Disabled setzen (F10 speichern)!

; --- SPANISH ---
es.WelcomeDesc=Este asistente instala la corrección anti-bloqueo Intel 11ª Gen (Iris Xe) y el controlador oficial 32.0.101.7092.%n%nAutor y Soporte:%n  Pham Van Thuong%n  Tel: +84925604604%n  Tele: @pvthuongdng%n%nHaga clic en Siguiente para continuar.
es.CompCore=Corrección principal anti-bloqueo (HVCI/VBS/MPO/HAGS/ASPM/PSR)
es.CompDriver=Controlador oficial Intel Iris Xe 32.0.101.7092 (~745 MB)
es.CompLockWU=Bloquear Windows Update, controladores y Store (Recomendado)
es.StatusDriver=Instalando controlador Intel Iris Xe 32.0.101.7092...
es.StatusFix=Aplicando corrección del sistema y registro GPU...
es.StatusLock=Bloqueando actualizaciones automáticas de Windows...
es.BiosPageTitle=Paso final obligatorio: Desactivar Intel VT-d en la BIOS
es.BiosPageSub=Siga estas instrucciones al reiniciar para evitar congelamientos de pantalla.
es.BiosGuideText=GUÍA BIOS - DESACTIVAR VT-d%n==================================================%n1. Reinicie su PC.%n2. Presione la tecla de BIOS al iniciar (ThinkPad: F1 | Dell/Asus/Acer: F2 | HP: F10 | Del).%n3. Vaya a Security -> Virtualization (o Advanced).%n4. Cambie "Intel(R) VT-d Feature" a [Disabled].%n5. Presione F10 para guardar y salir.%n%nSoporte: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
es.FinishBiosNote=%n%nIMPORTANTE: Al reiniciar, entre a la BIOS y desactive Intel(R) VT-d Feature, luego guarde con F10!

; --- PORTUGUESE ---
pt.WelcomeDesc=Este assistente instala a correção anti-travamento Intel 11ª Geração (Iris Xe) e o driver oficial 32.0.101.7092.%n%nAutor e Suporte:%n  Pham Van Thuong%n  Tel: +84925604604%n  Tele: @pvthuongdng%n%nClique em Avançar para continuar.
pt.CompCore=Correção principal anti-travamento (HVCI/VBS/MPO/HAGS/ASPM/PSR)
pt.CompDriver=Driver oficial Intel Iris Xe 32.0.101.7092 (~745 MB)
pt.CompLockWU=Bloquear Windows Update, drivers e Store (Recomendado)
pt.StatusDriver=Instalando driver Intel Iris Xe 32.0.101.7092...
pt.StatusFix=Aplicando correção do sistema e registro da GPU...
pt.StatusLock=Bloqueando atualizações automáticas do Windows...
pt.BiosPageTitle=Passo final obrigatório: Desativar Intel VT-d na BIOS
pt.BiosPageSub=Siga estas instruções após reiniciar para eliminar travamentos da GPU.
pt.BiosGuideText=GUIA BIOS - DESATIVAR VT-d%n==================================================%n1. Reinicie o computador.%n2. Pressione a tecla da BIOS ao ligar (ThinkPad: F1 | Dell/Asus/Acer: F2 | HP: F10 | Del).%n3. Acesse Security -> Virtualization (ou Advanced).%n4. Defina "Intel(R) VT-d Feature" como [Disabled].%n5. Pressione F10 para salvar e sair.%n%nSuporte: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
pt.FinishBiosNote=%n%nIMPORTANTE: Ao reiniciar, entre na BIOS e defina Intel(R) VT-d Feature = Disabled (F10 para salvar)!

; --- RUSSIAN ---
ru.WelcomeDesc=Мастер установит фикс зависаний Intel 11-го поколения (Iris Xe) и официальный драйвер 32.0.101.7092.%n%nАвтор и поддержка:%n  Pham Van Thuong%n  Тел: +84925604604%n  Tele: @pvthuongdng%n%nНажмите «Далее» для продолжения.
ru.CompCore=Основной анти-фриз фикс (HVCI/VBS/MPO/HAGS/ASPM/PSR)
ru.CompDriver=Официальный драйвер Intel Iris Xe 32.0.101.7092 (~745 МБ)
ru.CompLockWU=Отключить автообновление Windows, драйверов и Store (Рекомендуется)
ru.StatusDriver=Установка драйвера Intel Iris Xe 32.0.101.7092...
ru.StatusFix=Применение системных исправлений и патча реестра GPU...
ru.StatusLock=Блокировка автообновлений Windows Update...
ru.BiosPageTitle=Обязательный финальный шаг: Отключите Intel VT-d в BIOS
ru.BiosPageSub=После перезагрузки выполните следующие шаги для полного устранения зависаний.
ru.BiosGuideText=ИНСТРУКЦИЯ ПО ОТКЛЮЧЕНИЮ VT-d В BIOS%n==================================================%n1. Перезагрузите компьютер.%n2. На логотипе нажимайте клавишу входа в BIOS (ThinkPad: F1 | Dell/Asus/Acer: F2 | HP: F10 | Del).%n3. Перейдите в Security -> Virtualization (или Advanced).%n4. Установите "Intel(R) VT-d Feature" в значение [Disabled].%n5. Нажмите F10 для сохранения и выхода.%n%nПоддержка: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
ru.FinishBiosNote=%n%nВАЖНО: После перезагрузки войдите в BIOS (F1/F2/F10/Del), отключите Intel(R) VT-d Feature и сохраните (F10)!

; --- THAI ---
th.WelcomeDesc=ตัวติดตั้งชุดแก้ไขปัญหาเครื่องค้าง Intel Gen 11 (Iris Xe) และไดรเวอร์ทางการ 32.0.101.7092%n%nผู้จัดทำและติดต่อ:%n  Pham Van Thuong%n  โทร: +84925604604%n  Tele: @pvthuongdng%n%nคลิก ถัดไป เพื่อดำเนินการต่อ
th.CompCore=แก้ไขระบบป้องกันเครื่องค้างหลัก (HVCI/VBS/MPO/HAGS/ASPM/PSR)
th.CompDriver=ไดรเวอร์ Intel Iris Xe ทางการ 32.0.101.7092 (~745 MB)
th.CompLockWU=ล็อกการอัปเดต Windows Update, ไดรเวอร์ และ Store อัตโนมัติ (แนะนำ)
th.StatusDriver=กำลังติดตั้งไดรเวอร์ Intel Iris Xe 32.0.101.7092...
th.StatusFix=กำลังปรับแต่งระบบและรีจิสทรี GPU เพื่อป้องกันอาการค้าง...
th.StatusLock=กำลังปิดการอัปเดตอัตโนมัติของ Windows...
th.BiosPageTitle=ขั้นตอนสุดท้ายที่จำเป็น: ปิด Intel VT-d ใน BIOS
th.BiosPageSub=โปรดทำตามขั้นตอนด้านล่างเมื่อรีสตาร์ทเครื่องเพื่อแก้ไขอาการค้างอย่างถาวร
th.BiosGuideText=คู่มือการปิด VT-d ใน BIOS%n==================================================%n1. รีสตาร์ทคอมพิวเตอร์%n2. กดปุ่มเข้า BIOS ทันทีขณะเปิดเครื่อง (ThinkPad: F1 | Dell/Asus/Acer: F2 | HP: F10 | Del)%n3. ไปที่ Security -> Virtualization (หรือ Advanced)%n4. เปลี่ยนค่า "Intel(R) VT-d Feature" เป็น [Disabled]%n5. กด F10 เพื่อบันทึกและออก (Save & Exit)%n%nติดต่อ: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
th.FinishBiosNote=%n%nสำคัญ: หลังรีสตาร์ท ให้เข้า BIOS (F1/F2/F10/Del) เพื่อปิด Intel(R) VT-d Feature = Disabled แล้วกด F10 บันทึก!

; --- INDONESIAN ---
id.WelcomeDesc=Wizard ini menginstal perbaikan anti-hang Intel Gen 11 (Iris Xe) dan Driver resmi Intel 32.0.101.7092.%n%nPembuat & Dukungan:%n  Pham Van Thuong%n  Telp: +84925604604%n  Tele: @pvthuongdng%n%nKlik Lanjut untuk melanjutkan.
id.CompCore=Perbaikan Inti Anti-Hang (HVCI/VBS/MPO/HAGS/ASPM/PSR/Pure Driver)
id.CompDriver=Driver Resmi Intel Iris Xe 32.0.101.7092 (~745 MB)
id.CompLockWU=Kunci Pembaruan Otomatis Windows Update, Driver & Store (Disarankan)
id.StatusDriver=Menginstal Driver Intel Iris Xe 32.0.101.7092...
id.StatusFix=Menerapkan perbaikan sistem & registri GPU anti-hang...
id.StatusLock=Mengunci pembaruan otomatis Windows...
id.BiosPageTitle=Langkah Terakhir Wajib: Nonaktifkan Intel VT-d di BIOS
id.BiosPageSub=Ikuti langkah berikut saat restart agar masalah GPU hang teratasi sepenuhnya.
id.BiosGuideText=PANDUAN MENONAKTIFKAN VT-d DI BIOS%n==================================================%n1. Restart komputer Anda.%n2. Tekan tombol BIOS berulang kali saat logo muncul (ThinkPad: F1 | Dell/Asus/Acer: F2 | HP: F10 | Del).%n3. Buka menu Security -> Virtualization (atau Advanced).%n4. Ubah "Intel(R) VT-d Feature" menjadi [Disabled].%n5. Tekan F10 untuk Simpan & Keluar.%n%nDukungan: Pham Van Thuong | +84925604604 | Tele: @pvthuongdng
id.FinishBiosNote=%n%nPENTING: Saat restart, masuk ke BIOS dan ubah Intel(R) VT-d Feature = Disabled, lalu tekan F10!

[Code]
var
  BiosGuidePage: TOutputMsgMemoWizardPage;
  ContactFooter: TNewStaticText;
  FinishNoteAdded: Boolean;

procedure InitializeWizard();
begin
  FinishNoteAdded := False;

  { Show localized welcome message with author contact info }
  WizardForm.WelcomeLabel2.Caption := CustomMessage('WelcomeDesc');

  { Persistent contact footer at bottom-left of every wizard page }
  ContactFooter := TNewStaticText.Create(WizardForm);
  ContactFooter.Parent := WizardForm;
  ContactFooter.Caption := 'Pham Van Thuong  |  +84925604604  |  Tele: @pvthuongdng';
  ContactFooter.Left := ScaleX(16);
  ContactFooter.Top := WizardForm.NextButton.Top + ScaleY(4);
  ContactFooter.Font.Color := clGrayText;

  { Dedicated BIOS VT-d configuration guide shown immediately after installation }
  BiosGuidePage := CreateOutputMsgMemoPage(
    wpInstalling,
    CustomMessage('BiosPageTitle'),
    CustomMessage('BiosPageSub'),
    'Intel(R) VT-d Feature -> [Disabled]  (BIOS)',
    ''
  );
  BiosGuidePage.RichEditViewer.Text := CustomMessage('BiosGuideText');
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  if (CurPageID = wpFinished) and (not FinishNoteAdded) then
  begin
    FinishNoteAdded := True;
    WizardForm.FinishedLabel.Caption :=
      WizardForm.FinishedLabel.Caption + CustomMessage('FinishBiosNote');
  end;
end;

function NeedRestart(): Boolean;
begin
  Result := True;
end;
