# Arcka55 — DesktopSwitcher

**Portable Virtual Desktop Manager for Windows**

![Version](https://img.shields.io/badge/Version-v1.2.2-2563EB)
![Status](https://img.shields.io/badge/Status-Stable%20on%20tested%20PC-16A34A)
![AutoHotkey](https://img.shields.io/badge/AutoHotkey-v2%20x64-147D67)
![Testing](https://img.shields.io/badge/User%20Testing-40%2F40%20PASS-16A34A)
![Platform](https://img.shields.io/badge/Platform-Windows%2010%20x64-0078D4)

Arcka55 DesktopSwitcher adalah utility portable berbasis **AutoHotkey v2** dan **VirtualDesktopAccessor** untuk berpindah langsung antar-Virtual Desktop Windows melalui keyboard, memindahkan jendela aplikasi, mengelola desktop, serta menampilkan indikator desktop yang dapat dikustomisasi.

Versi terbaru mendukung **dual monitor**, nama desktop Unicode, ikon PNG berwarna, animasi yang tidak mengambil fokus, dan fitur *Return to Original Desktop*. Utility dirancang untuk penggunaan sehari-hari tanpa harus membuka Task View setiap kali berpindah desktop.

> **Stable baseline: v1.2.2 — Color Icon Patch.** Seluruh 40 skenario pengujian telah dinyatakan berhasil oleh pengguna pada konfigurasi Windows 10 Pro 1909 x64 dengan dua monitor dan sembilan virtual desktop, tanggal 18 Desember 2026. Status ini berlaku pada konfigurasi yang diuji, bukan jaminan kompatibilitas seluruh Windows Build.

## Daftar isi

- [Fitur utama](#1-fitur-utama)
- [Riwayat versi](#2-riwayat-versi)
- [Kompatibilitas](#3-kompatibilitas-dan-lingkungan-pengujian)
- [Struktur folder](#4-struktur-folder)
- [Persiapan dan dependensi](#5-persiapan-dan-dependensi)
- [Menjalankan DesktopSwitcher](#6-menjalankan-desktopswitcher)
- [Daftar shortcut](#7-daftar-shortcut)
- [Konfigurasi desktop dan ikon](#8-konfigurasi-desktop-dan-ikon)
- [Dual monitor](#9-dual-monitor)
- [Return to Original Desktop](#10-return-to-original-desktop)
- [Konfigurasi indikator](#11-konfigurasi-indikator)
- [Startup, pembaruan, dan rollback](#12-startup-pembaruan-dan-rollback)
- [Troubleshooting](#13-troubleshooting)
- [Mekanisme kerja dan batasan](#14-mekanisme-kerja-dan-batasan)
- [Hasil pengujian](#15-hasil-pengujian)
- [Repository dan roadmap](#16-repository-dan-roadmap)
- [Kredit dan lisensi](#17-kredit-dan-lisensi)

## 1. Fitur utama

### Virtual Desktop Management

- Berpindah langsung ke Desktop 1–9 melalui `Alt + angka`.
- Navigasi menuju desktop sebelumnya atau berikutnya.
- Memindahkan jendela aktif ke desktop lain, dengan atau tanpa mengikuti perpindahannya.
- Mengembalikan jendela aplikasi ke desktop asal yang tercatat.
- Pin atau lepas pin jendela agar dapat muncul di seluruh Virtual Desktop.
- Membuat desktop baru dan menutup desktop aktif dengan konfirmasi.
- Mengabaikan nomor desktop tujuan yang belum tersedia.

### Dual Monitor & Window Management

- Mendukung dua monitor fisik dengan mode Windows **Extend**.
- Memindahkan jendela ke monitor lain tanpa berpindah Virtual Desktop.
- Memindahkan sekaligus memaksimalkan jendela pada monitor tujuan.
- Menempatkan indikator di monitor aktif, seluruh monitor, atau monitor utama.
- Mendeteksi jumlah monitor secara dinamis.

### Custom Indicator & Workspace

- Nama desktop dapat diatur melalui `DesktopNames.ini`.
- Mendukung Unicode, UTF-8 dan UTF-16 LE dengan BOM.
- Ikon PNG berwarna dengan latar transparan, termasuk koleksi sembilan ikon custom.
- Indikator berukuran 520 × 164 unit GUI dengan font judul adaptif; ukuran fisik bergantung pada DPI Windows.
- Animasi fade in dan fade out yang tidak mengambil fokus aplikasi.
- Perubahan konfigurasi nama maupun mode monitor terbaca saat indikator berikutnya muncul tanpa reload.
- Shortcut untuk menampilkan indikator desktop aktif secara manual.

### Portable & Lightweight

- Berjalan di latar belakang menggunakan AutoHotkey v2 Portable 64-bit.
- Tidak memerlukan instalasi AutoHotkey ketika menggunakan executable portable.
- Tidak memerlukan hak Administrator untuk penggunaan normal.
- Tidak memerlukan perubahan registry secara manual.
- Dapat dijalankan otomatis pada saat pengguna login Windows.

## 2. Riwayat versi

Versi berikut merupakan tahapan pengembangan yang terdokumentasi. Nama tag dan lokasi arsip pada repository dapat mengikuti struktur masing-masing Stable Release.

| Versi | Nama/Fokus pengembangan | Perubahan utama |
|---|---|---|
| v1.0 | Basic Desktop Switcher | Berpindah langsung ke Desktop 1–9 menggunakan Alt + angka. |
| v1.1 | Desktop & Window Management | Pemindahan jendela, pemindahan sekaligus mengikuti, navigasi relatif, pin, manajemen desktop dan indikator. Baseline lama yang telah diuji pengguna. |
| v1.2 | Smart Desktop Manager | Riwayat desktop asal per jendela, Return to Original Desktop, serta konfigurasi nama desktop. |
| v1.2.1 | Dual Monitor Update | Perpindahan monitor fisik, pindah dan maksimalkan, serta tiga pilihan monitor indikator. |
| **v1.2.2** | **Unicode & UI Enhancement** | Pembacaan nama Unicode yang diperbaiki, penghapusan batas 26 karakter, indikator lebih lebar, dan font adaptif. |
| **v1.2.2 — Color Icon Patch** | **Stable baseline** | Ikon PNG berwarna, posisi ikon dan teks terpusat, fallback Unicode, dan koleksi ikon custom. Pengujian pengguna: 40/40 berhasil. |

**Catatan:** Color Icon Patch merupakan pembaruan visual minor yang tetap menggunakan versi `v1.2.2` dan nama file `DesktopSwitcher_v1.2.2.ahk`. Tidak perlu mengubah shortcut yang sudah mengarah ke versi tersebut.

Untuk penggunaan harian pada konfigurasi yang telah diuji, gunakan paket **v1.2.2 dengan Color Icon Patch dan custom icon set terbaru**. Versi lama disimpan sebagai cadangan dan tidak boleh dijalankan bersamaan.

## 3. Kompatibilitas dan lingkungan pengujian

| Komponen | Keterangan |
|---|---|
| Sistem operasi | Windows 10 Pro, versi 1909 |
| OS Build | 18363.1679 |
| Arsitektur | 64-bit (x64) |
| AutoHotkey | v2.0.34 Portable, 64-bit |
| VirtualDesktopAccessor | Rilis Windows 10 `2019-windows10` |
| Display | Dua monitor fisik, mode Extend |
| Virtual Desktop | Sembilan desktop utama |
| Metode perpindahan desktop | Pemanggilan fungsi DLL melalui `DllCall()` |
| Metode perpindahan monitor | Shortcut asli Windows Win + Shift + panah |
| Versi yang lulus uji pengguna | v1.2.2 — Color Icon Patch |
| Hasil pengujian | 40/40 (100%) berdasarkan laporan pengguna |
| Tanggal pengujian | 18 Desember 2026 |

**Penting:** VirtualDesktopAccessor menggunakan antarmuka internal Windows sehingga kompatibilitas dapat berubah antar-versi dan OS Build. Windows 11 dan OS Build lain belum tervalidasi dengan paket ini. Gunakan [rilis resmi VirtualDesktopAccessor](https://github.com/Ciantic/VirtualDesktopAccessor/releases) yang cocok dengan OS Build tujuan dan uji terlebih dahulu.

## 4. Struktur folder

Berikut contoh struktur **folder runtime** saat menggunakan v1.2.2. Struktur repository atau arsip Stable Release dapat berbeda.

```text
C:\Tools\DesktopSwitcher\
├── AutoHotkey64.exe
├── VirtualDesktopAccessor.dll
├── DesktopSwitcher_v1.2.2.ahk
├── DesktopNames.ini
├── MonitorSettings.ini
├── DesktopIcons/
│   ├── 01.png
│   ├── 02.png
│   ├── 03.png
│   ├── 04.png
│   ├── 05.png
│   ├── 06.png
│   ├── 07.png
│   ├── 08.png
│   └── 09.png
├── README.md
└── license.txt
```

Folder program yang sudah digunakan, misalnya `C:\Tools\DesktopSwitcher v1.2.1\`, boleh tetap dipakai meskipun script telah diperbarui ke v1.2.2. Tidak perlu mengganti nama folder.

| File/folder | Kegunaan | Kebutuhan |
|---|---|---|
| `AutoHotkey64.exe` | Interpreter AutoHotkey v2 Portable x64 | Wajib |
| `VirtualDesktopAccessor.dll` | Akses Windows Virtual Desktop | Wajib |
| `DesktopSwitcher_v1.2.2.ahk` | Script utama versi terbaru | Wajib |
| `DesktopNames.ini` | Nama desktop dan awalan emoji | Untuk nama dan ikon custom |
| `MonitorSettings.ini` | Mode lokasi indikator | Opsional; default Active |
| `DesktopIcons/` | Sembilan gambar PNG | Untuk ikon berwarna |
| `README.md` | Dokumentasi utama | Disarankan |
| Lisensi komponen | Pemberitahuan copyright dan lisensi asli | Simpan sesuai ketentuan lisensi |
| `AutoHotkey32.exe`, `AutoHotkey.chm`, `AutoHotkey_2.0.34.zip`, `Install.cmd`, `WindowSpy.ahk`, `UX/` | Komponen tambahan AutoHotkey | Tidak diperlukan untuk menjalankan script secara langsung |
| `DesktopSwitcher.ahk` atau `DesktopSwitcher_v1.1.ahk`, `DesktopSwitcher_v1.2.ahk`, `DesktopSwitcher_v1.2.1.ahk` | Script versi lama | Cadangan / arsip pengembangan |

Tiga komponen utama (executable, DLL dan script) harus berada di folder yang sama. Jika INI atau PNG tidak tersedia, script dapat memakai pengaturan atau label fallback; fungsi tampilan custom akan terbatas.

## 5. Persiapan dan dependensi

Jika paket lama telah berfungsi dan ketiga komponen utama tersedia, cukup salin script v1.2.2 bersama konfigurasi dan aset ikon terbaru. Tidak perlu mengganti DLL atau menginstal ulang AutoHotkey.

### A. Cek versi Windows

1. Tekan `Win + R`, ketik `winver`, lalu Enter.
2. Periksa versi dan OS Build.
3. Buka **Settings > System > About** untuk memastikan sistem operasi 64-bit.
4. Jika menggunakan dua monitor, tekan `Win + P` lalu pilih **Extend**.

### B. AutoHotkey v2 Portable

1. Unduh paket ZIP dari [AutoHotkey v2 — GitHub Releases](https://github.com/AutoHotkey/AutoHotkey/releases).
2. Konfigurasi yang diuji menggunakan [AutoHotkey v2.0.34](https://github.com/AutoHotkey/AutoHotkey/releases/tag/v2.0.34).
3. Ekstrak ke folder program dan pastikan `AutoHotkey64.exe` tersedia.
4. Tidak perlu menjalankan `Install.cmd` maupun memasang AutoHotkey versi installer.

### C. VirtualDesktopAccessor

1. Untuk Windows 10 yang telah diuji, gunakan [VirtualDesktopAccessor Windows 10 — 2019-windows10](https://github.com/Ciantic/VirtualDesktopAccessor/releases/tag/2019-windows10).
2. Unduh `VirtualDesktopAccessor.dll` dari bagian Assets.
3. Simpan DLL bersama executable dan script.
4. Unduh executable serta DLL dari sumber resmi. Jangan menggunakan DLL khusus Windows 11 pada Windows 10 tanpa konfirmasi kompatibilitas.

## 6. Menjalankan DesktopSwitcher

### A. Melalui Command Prompt

Hentikan script versi lama terlebih dahulu melalui system tray > klik kanan ikon AutoHotkey > **Exit**.

```cmd
cd /d "C:\Tools\DesktopSwitcher"
AutoHotkey64.exe DesktopSwitcher_v1.2.2.ahk
```

Jika berhasil, ikon AutoHotkey (huruf **H**) muncul di system tray. Tooltip versi Color Icon Patch menampilkan `Arcka55 DesktopSwitcher v1.2.2 (Color Icon Patch)`.

### B. Shortcut desktop — direkomendasikan

1. Klik kanan area kosong desktop > **New > Shortcut**.
2. Masukkan target berikut:

```text
"C:\Tools\DesktopSwitcher\AutoHotkey64.exe" "C:\Tools\DesktopSwitcher\DesktopSwitcher_v1.2.2.ahk"
```

3. Klik Next, isi nama `Arcka55 - DesktopSwitcher`, lalu Finish.
4. Klik kanan shortcut > **Properties > Shortcut**.
5. Isi **Start in** dengan `C:\Tools\DesktopSwitcher`.
6. Jalankan shortcut.

Sesuaikan kedua path dengan folder yang digunakan. Pertahankan tanda kutip, khususnya untuk folder yang mengandung spasi.

Contoh pada folder lama yang tetap digunakan:

```text
"C:\Tools\DesktopSwitcher v1.2.1\AutoHotkey64.exe" "C:\Tools\DesktopSwitcher v1.2.1\DesktopSwitcher_v1.2.2.ahk"
```

### C. File BAT — opsional

Buat `StartDesktopSwitcher.bat` dalam folder program:

```bat
@echo off
start "" "%~dp0AutoHotkey64.exe" "%~dp0DesktopSwitcher_v1.2.2.ahk"
exit /b
```

Metode ini menggunakan path relatif terhadap file BAT, sehingga folder portable dapat dipindahkan. Jalankan hanya satu versi DesktopSwitcher dalam sesi Windows.

## 7. Daftar shortcut

Gunakan angka pada **baris atas keyboard**, bukan Numpad. DesktopSwitcher menyediakan shortcut khusus Desktop 1–9; palingkan fokus ke jendela aplikasi yang ingin dipindahkan jika menggunakan shortcut pemindahan.

| Shortcut | Fungsi |
|---|---|
| `Alt + 1–9` | Berpindah langsung ke Virtual Desktop tujuan. |
| `Alt + Shift + 1–9` | Memindahkan jendela aktif tanpa mengikuti perpindahan. |
| `Ctrl + Alt + 1–9` | Memindahkan jendela aktif sekaligus mengikuti. |
| `Alt + Shift + 0` | Mengembalikan jendela aktif ke desktop asal tanpa mengikuti. |
| `Ctrl + Alt + 0` | Mengembalikan jendela aktif ke desktop asal sekaligus mengikuti. |
| `Ctrl + Alt + Left` | Virtual Desktop sebelumnya. |
| `Ctrl + Alt + Right` | Virtual Desktop berikutnya. |
| `Ctrl + Alt + O` | Tampilkan indikator desktop aktif. |
| `Ctrl + Alt + P` | Pin / lepas pin jendela aktif. |
| `Ctrl + Alt + N` | Buat Virtual Desktop baru. |
| `Ctrl + Alt + X` | Tutup Virtual Desktop aktif dengan konfirmasi. |
| `Ctrl + Alt + M` | Pindahkan jendela aktif ke monitor fisik lain. |
| `Alt + Shift + M` | Pindahkan jendela ke monitor lain dan maksimalkan. |

Shortcut `Alt + Left/Right` bersifat opsional dan nonaktif secara default agar fungsi Back/Forward pada browser tidak terganggu. Navigasi relatif tidak berputar dari desktop terakhir ke desktop pertama secara otomatis.

### Shortcut Windows yang tetap dapat digunakan

| Shortcut | Fungsi |
|---|---|
| `Win + Tab` | Buka Task View. |
| `Win + Ctrl + D` | Buat Virtual Desktop baru. |
| `Win + Ctrl + Left/Right` | Pindah Virtual Desktop sebelumnya/berikutnya. |
| `Win + Ctrl + F4` | Tutup Virtual Desktop aktif melalui Windows. |
| `Win + Shift + Left/Right` | Pindahkan jendela ke monitor fisik lain. |
| `Alt + Tab` | Berpindah antarjendela aplikasi. |

## 8. Konfigurasi desktop dan ikon

### Custom Desktop Names

Edit `DesktopNames.ini` dalam folder program menggunakan Notepad atau text editor. Contoh konfigurasi sembilan desktop yang telah diuji:

```ini
[DesktopNames]
1=🖥️ Control Center
2=🏥 SIMRS
3=🌐 Remote Access
4=🛢️ Database & Reporting
5=💬 Communication & AI
6=⚙️ SIMRS Core Development
7=🚀 RSBM Web Development
8=🍱 SIMAK-MBG Development
9=✨ General Workspace
```

- Gunakan encoding **UTF-8** (dengan/tanpa BOM) atau **UTF-16 LE dengan BOM**.
- Simpan perubahan. Label dibaca otomatis pada tampilan indikator berikutnya.
- Jika file atau nama tidak ditemukan, indikator menampilkan nama generik, misalnya `Desktop 3`.
- Label tersebut hanya untuk indikator DesktopSwitcher, bukan untuk mengubah nama asli pada Task View Windows.
- Nomor harus mengikuti urutan aktual Virtual Desktop Windows.

### Susunan workspace contoh

| Desktop | Nama | Contoh aktivitas/aplikasi |
|---|---|---|
| 01 | Control Center | CCTV, Notion, Spotify |
| 02 | SIMRS | Operasional SIMRS |
| 03 | Remote Access | AnyDesk, RustDesk, RDP, TeamViewer |
| 04 | Database & Reporting | SQL client, Jaspersoft |
| 05 | Communication & AI | WhatsApp Web, Telegram Web, ChatGPT |
| 06 | SIMRS Core Development | NetBeans, source code master SIMRS |
| 07 | RSBM Web Development | Pengembangan website melalui Antigravity |
| 08 | SIMAK-MBG Development | Pengembangan aplikasi SIMAK-MBG melalui Antigravity |
| 09 | General Workspace | Aktivitas pekerjaan maupun pribadi lainnya |

Susunan ini adalah contoh pengelompokan pengguna, **bukan fitur peluncuran atau penempatan aplikasi otomatis**.

### Custom Color Icons

Color Icon Patch mengenali awalan emoji berikut dan memuat PNG dari folder `DesktopIcons`.

| Awalan emoji | File | Konsep desain custom |
|---|---|---|
| 🖥️ | `01.png` | Monitor dashboard |
| 🏥 | `02.png` | Rumah sakit |
| 🌐 | `03.png` | Dua monitor dengan panah dua arah |
| 🛢️ | `04.png` | Database dan grafik laporan |
| 💬 | `05.png` | Bubble chat dengan simbol AI |
| ⚙️ | `06.png` | Gear, kode, dan simbol kesehatan |
| 🚀 | `07.png` | Browser, globe, dan kode |
| 🍱 | `08.png` | Nampan makanan dan tanda centang |
| ✨ | `09.png` | Grid aplikasi dan kategori beragam |

Ikon tersebut dipilih berdasarkan **awalan emoji**, bukan nomor desktop. Jika urutan desktop berubah, ikon tetap mengikuti awalan emoji yang digunakan. Pertahankan awalan emoji beserta spasi sebelum nama ketika ingin menggunakan mapping bawaan.

**Mengganti ikon:**

1. Siapkan PNG transparan berukuran 128 × 128 atau 256 × 256 pixel (rasio 1:1).
2. Simpan dengan nama file yang sesuai, misalnya `DesktopIcons\03.png`.
3. Timpa PNG lama, lalu tampilkan indikator kembali. Jika diperlukan, reload script.
4. Tidak perlu mengubah shortcut atau nama script.

Custom icon set Arcka55 menggunakan PNG RGBA 256 × 256 dengan warna navy, blue, cyan, teal, serta aksen warna. Ikon custom berbeda dari gambar emoji Windows. Jika gambar hilang, tidak cocok dengan awalan, atau gagal dimuat, script tetap menampilkan label Unicode biasa; emoji fallback dapat tampil monokrom.

Contoh tampilan indikator:

```text
              DESKTOP AKTIF
         [ikon] Database & Reporting
              DESKTOP 04 / 09
            1 2 3 [4] 5 6 7 8 9
                  Arcka55
```

## 9. Dual Monitor

### Pengaturan lokasi indikator

Edit file `MonitorSettings.ini`:

```ini
[Display]
IndicatorMonitor=Active
```

| Nilai | Perilaku |
|---|---|
| `Active` | Indikator tampil pada monitor jendela aktif ketika shortcut ditekan; posisi mouse digunakan sebagai fallback. |
| `All` | Indikator tampil pada semua monitor yang terdeteksi. |
| `Primary` | Indikator selalu tampil pada monitor utama Windows. |

Perubahan dibaca saat indikator berikutnya muncul, tanpa reload. Nilai tidak dikenal atau file yang tidak tersedia memakai mode `Active`.

### Memindahkan jendela antar-monitor

1. Pilih jendela aplikasi yang akan dipindahkan.
2. Tekan `Ctrl + Alt + M` untuk memindahkan jendela ke monitor lain.
3. Tekan `Alt + Shift + M` jika ingin memindahkan sekaligus memaksimalkannya.

Jendela tetap berada pada Virtual Desktop yang sama. Saat mode Active digunakan, indikator berpindah ke monitor tujuan setelah perpindahan terkonfirmasi.

Jika hanya terdapat satu monitor, script memberikan pemberitahuan dan tidak melakukan perpindahan. Nomor monitor yang ditampilkan adalah urutan yang dideteksi script dan belum tentu sama dengan label Identify pada Windows Display Settings.

## 10. Return to Original Desktop

Fitur ini mengingat desktop asal per jendela sejak jendela dipindahkan menggunakan shortcut DesktopSwitcher.

**Contoh:**

1. Buka Notepad di Desktop 1.
2. Tekan `Ctrl + Alt + 3` saat Notepad aktif. Notepad berpindah ke Desktop 3 dan pengguna ikut berpindah.
3. Bila dipindahkan lagi ke Desktop 5, Desktop 1 tetap menjadi asal untuk sesi perpindahan tersebut.
4. Aktifkan Notepad, lalu tekan `Alt + Shift + 0` untuk mengembalikannya ke Desktop 1 tanpa berpindah desktop.
5. Untuk ikut kembali ke desktop asal pada sesi perpindahan baru, gunakan `Ctrl + Alt + 0`.

### Batasan pencatatan

- Riwayat disimpan dalam RAM selama script aktif; reload, exit, logout, atau restart akan menghapusnya.
- Hanya perpindahan yang dicatat oleh shortcut DesktopSwitcher dengan lokasi asal yang berhasil dibaca yang dapat dikembalikan.
- Riwayat sesi dihapus ketika jendela berhasil kembali ke desktop asal. Entri jendela yang ditutup juga dibersihkan.
- Perubahan jumlah desktop yang terdeteksi akan mereset riwayat. Jika urutan diubah atau desktop dihapus/dibuat kembali tanpa perubahan jumlah yang terdeteksi, reload script sebelum memakai Return to Origin.
- Identitas desktop tersimpan sebagai posisi numerik, bukan UUID permanen.
- Lepaskan pin sebelum memindahkan jendela yang di-pin.
- Script memindahkan jendela aplikasi, bukan satu tab browser.

## 11. Konfigurasi indikator

Parameter berikut tersedia pada bagian awal script:

```ahk
ShowDesktopIndicator := true
EnableAltArrows := false
IndicatorDuration := 700
FadeInTime := 100
FadeOutTime := 120
```

| Parameter | Fungsi |
|---|---|
| `ShowDesktopIndicator` | Mengaktifkan indikator otomatis. |
| `EnableAltArrows` | Mengaktifkan navigasi dengan Alt + panah jika dibutuhkan. Default false. |
| `IndicatorDuration` | Total durasi indikator dalam milidetik, termasuk animasi. |
| `FadeInTime` | Durasi peningkatan tingkat opasitas dalam milidetik. |
| `FadeOutTime` | Durasi penurunan tingkat opasitas dalam milidetik. |

Buat cadangan sebelum mengedit script. Setelah mengubah parameter atau hotkey dalam AHK, lakukan **Reload Script** atau jalankan ulang shortcut. Shortcut manual `Ctrl + Alt + O` tetap dapat menampilkan indikator ketika tampilan otomatis dinonaktifkan.

### Mengubah shortcut

AutoHotkey v2 menggunakan simbol `!` (Alt), `^` (Ctrl), `+` (Shift), dan `#` (Windows).

Contoh default:

```ahk
!1::SwitchDesktop(1)
!2::SwitchDesktop(2)
!3::SwitchDesktop(3)
```

Jika terjadi benturan dengan aplikasi, pilih kombinasi yang tidak digunakan. **Jangan langsung mengganti ke Ctrl + Alt + angka**, karena kombinasi tersebut sudah digunakan oleh fitur pindah jendela sekaligus mengikuti pada v1.2.2.

## 12. Startup, pembaruan, dan rollback

### Menjalankan otomatis saat login

1. Setelah pengujian berhasil, buat shortcut yang mengarah ke v1.2.2.
2. Tekan `Win + R` dan ketik `shell:startup`.
3. Salin shortcut `Arcka55 - DesktopSwitcher` ke folder Startup.
4. Hapus shortcut DesktopSwitcher versi lama dari folder tersebut jika masih ada.
5. Logout/login atau restart komputer, lalu uji `Alt + 1` sampai `Alt + 9`.

Tidak perlu menggunakan Task Scheduler atau konfigurasi registry manual. Sesuaikan shortcut Startup jika lokasi folder program dipindahkan.

### Update versi

1. Hentikan instance DesktopSwitcher lama dari system tray melalui **Exit**.
2. Backup script, file INI dan folder ikon yang sedang berfungsi.
3. Salin script terbaru; salin konfigurasi atau ikon hanya jika ingin menggantinya.
4. Jika nama script berubah, sesuaikan target pada shortcut desktop dan Startup.
5. Jika hanya memasang Color Icon Patch v1.2.2 atau mengganti PNG, nama script tetap sama; shortcut tidak perlu diubah.
6. Uji fungsi dengan aplikasi non-sensitif seperti Notepad sebelum kembali menggunakan aplikasi kerja.

### Menghentikan, rollback, atau menghapus

- Klik kanan ikon H > **Suspend Hotkeys** untuk menonaktifkan shortcut sementara; pilih menu yang sama untuk mengaktifkannya kembali.
- Klik **Exit** untuk menghentikan script, atau **Reload Script** setelah perubahan AHK.
- Untuk rollback, hentikan versi terbaru, pulihkan script/INI/ikon yang dicadangkan, lalu jalankan versi lama dan sesuaikan shortcut Startup.
- Untuk menonaktifkan Startup, hapus shortcut DesktopSwitcher dari `shell:startup` dan hentikan instance yang berjalan.
- Setelah script dihentikan dan shortcut Startup dihapus, folder portable dapat dipindahkan atau dihapus.

## 13. Troubleshooting

| Kendala | Solusi |
|---|---|
| Script meminta AutoHotkey 64-bit | Jalankan langsung melalui `AutoHotkey64.exe`, bukan `AutoHotkey32.exe`. |
| Script dibuka oleh AutoHotkey v1.1 | Gunakan shortcut atau CMD yang menunjuk langsung ke executable AutoHotkey v2 Portable. |
| DLL tidak ditemukan | Pastikan nama `VirtualDesktopAccessor.dll` benar dan berada satu folder dengan AHK. |
| DLL gagal dimuat | Periksa x64, OS Build, rilis DLL dan runtime yang kompatibel; gunakan [Visual C++ Redistributable resmi Microsoft](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist). |
| Fungsi DLL tidak ditemukan | Periksa dukungan fungsi sesuai versi DLL, terutama GetDesktopCount, GetCurrentDesktopNumber dan GoToDesktopNumber. |
| Alt + angka tidak bereaksi | Periksa apakah script aktif, hotkey tidak di-suspend, desktop tersedia, dan tidak ada benturan shortcut. |
| Nama desktop tidak sesuai | Periksa urutan DesktopNames.ini, letak file dan encoding UTF-8 / UTF-16 LE BOM. |
| Emoji terbaca sebagai karakter acak | Gunakan v1.2.2 dengan pembacaan Unicode; simpan INI kembali dalam encoding yang didukung. |
| Emoji tidak berwarna | Pastikan script Color Icon Patch aktif, awalan emoji cocok, dan PNG yang tepat tersedia di DesktopIcons. |
| Nama desktop terlalu panjang | Gunakan nama yang ringkas; v1.2.2 menyesuaikan ukuran font tetapi nama yang sangat panjang tetap dibatasi lebar/tinggi panel. |
| Indikator pada monitor yang salah | Periksa mode Extend, nilai IndicatorMonitor, pengaturan display/DPI serta jendela aktif. |
| Jendela tidak dapat pindah monitor | Uji Win + Shift + Left/Right secara manual; periksa fullscreen eksklusif, hak akses dan batasan aplikasi. |
| Jendela tidak dapat dipindahkan ke desktop lain | Pastikan jendela bukan target yang di-pin dan desktop tujuan tersedia. |
| Return to Origin tidak bekerja | Riwayat harus berasal dari pemindahan melalui shortcut script; periksa apakah pernah reload atau mengubah jumlah/urutan desktop. |
| Script tidak berjalan setelah login | Periksa shortcut di shell:startup dan validitas path executable serta AHK. |
| Dua versi berjalan bersamaan | Hentikan setiap instance lama melalui system tray, lalu jalankan satu shortcut versi terbaru. |

Jika Windows Explorer atau aplikasi menjadi tidak stabil, hentikan script dan periksa kesesuaian OS Build dan DLL terlebih dahulu. Hindari mengganti DLL dari sumber yang tidak dikenal.

## 14. Mekanisme kerja dan batasan

```text
Keyboard Shortcut
        │
AutoHotkey v2 Portable
        │
DesktopSwitcher_v1.2.2.ahk
        ├── VirtualDesktopAccessor.dll
        │       └── Windows Virtual Desktop
        ├── Windows native shortcut
        │       └── Physical Monitor Management
        ├── DesktopNames.ini
        ├── MonitorSettings.ini
        └── DesktopIcons/*.png
                └── Desktop Indicator
```

Script mendeteksi kombinasi keyboard, membaca jumlah desktop menggunakan `GetDesktopCount` dan desktop aktif menggunakan `GetCurrentDesktopNumber`, lalu melakukan perpindahan melalui `GoToDesktopNumber`. DLL memakai indeks mulai dari nol; Desktop 7 berarti indeks 6. Pemindahan jendela menggunakan fungsi DLL yang didukung, dan lokasi desktop diperiksa setelah perpindahan.

Untuk monitor fisik, script memanfaatkan shortcut asli Windows Win + Shift + panah dan memeriksa perubahan monitor. Indikator memakai GUI AutoHotkey yang ringan, bukan animasi seluruh layar.

**Batasan dan keamanan informasi:**

- Kompatibilitas fungsi DLL bergantung pada versi Windows dan OS Build.
- Shortcut hanya menyediakan perpindahan langsung hingga desktop 9; desktop tambahan dapat dijangkau melalui navigasi relatif dan Task View.
- Aplikasi fullscreen eksklusif, Remote Desktop, jendela dengan tingkat hak akses berbeda dan mixed DPI dapat memiliki perilaku khusus.
- Pin berlaku pada jendela sehingga jendela dapat terlihat pada seluruh desktop. Hindari menyematkan jendela sensitif saat berbagi layar.
- Script tidak dirancang untuk membaca isi chat, data pasien atau database SIMRS. Riwayat desktop asal berisi identitas teknis jendela dan nomor desktop sementara, bukan isi aplikasi.
- Tidak ada pengujian otomatis CI yang diklaim pada versi ini; hasil uji Windows diperoleh dari pengguna.

## 15. Hasil pengujian

**User Acceptance Testing (UAT)** — 18 Desember 2026.

| Kategori | Lulus | Total | Status |
|---|---:|---:|---|
| Navigasi Virtual Desktop | 11 | 11 | PASS |
| Pemindahan aplikasi dan Return to Origin | 4 | 4 | PASS |
| Dual Monitor | 6 | 6 | PASS |
| Desktop Management | 4 | 4 | PASS |
| Indikator dan tampilan | 7 | 7 | PASS |
| Stabilitas dan penggunaan harian | 8 | 8 | PASS |
| **TOTAL** | **40** | **40** | **100% PASS** |

### Ringkasan checklist hasil uji

- [x] Alt + 1 hingga Alt + 9 dan navigasi relatif berfungsi.
- [x] Pemindahan jendela dengan/tanpa mengikuti berfungsi.
- [x] Return to Origin dengan/tanpa mengikuti berhasil diuji.
- [x] Perpindahan antar-monitor dua arah serta pindah dan maksimalkan berfungsi.
- [x] Mode indikator Active, All dan Primary berfungsi.
- [x] Pin/lepas pin, pembuatan desktop dan penghapusan desktop dengan konfirmasi berfungsi.
- [x] Indikator manual, ikon berwarna, label panjang dan nomor aktif tampil benar.
- [x] Animasi berjalan tanpa mengambil fokus dan nama pada INI diperbarui tanpa reload.
- [x] Aktivitas berulang, SIMRS, NetBeans dan Antigravity tidak mengalami kendala yang dilaporkan selama pengujian.
- [x] Back/Forward browser tetap berfungsi.
- [x] Dua monitor bekerja dalam skenario yang diuji.
- [x] Startup berjalan saat login dan hanya satu instance DesktopSwitcher berjalan.

Pengujian awal mencatat 38/40 skenario berhasil. Dua skenario Return to Origin kemudian diuji dan dikonfirmasi berhasil oleh pengguna. Status **Stable** ditetapkan untuk konfigurasi tersebut. Pengujian dengan jangka waktu lebih panjang, perangkat berbeda, atau OS Build lain tetap diperlukan sebelum menyatakan kompatibilitas menyeluruh.

## 16. Repository dan roadmap

### Pengelolaan repository

- Nama proyek: `Arcka55-DesktopSwitcher`.
- Pertahankan satu README utama di root repository sebagai panduan versi terbaru.
- Simpan script, konfigurasi contoh, aset PNG, dokumentasi, dan pemberitahuan lisensi yang diperlukan.
- Pertahankan arsip Stable Release lama untuk rollback.
- Disarankan mencadangkan konfigurasi runtime yang sudah berfungsi sebagai `Arcka55_DesktopSwitcher_v1.2.2_Stable.zip`.
- Jika menggunakan Git, gunakan commit yang jelas dan tag versi sesuai struktur rilis repository. Jangan menyertakan password, token, data pasien, atau konfigurasi rumah sakit yang bersifat sensitif.
- Untuk repository publik, pertimbangkan menyimpan source script dan petunjuk dependensi resmi tanpa membundel binary pihak ketiga, kecuali persyaratan redistribusinya telah dipenuhi.

### Roadmap — rencana, belum diimplementasikan

| Versi rencana | Fokus | Rencana fitur |
|---|---|---|
| v1.3 | Stability & Configuration | Error logging, pemeriksaan kompatibilitas, konfigurasi shortcut dan pengaturan indikator melalui file. |
| v1.4 | Smart Workspace | Penempatan aplikasi otomatis berdasarkan aturan, profil workspace dan posisi aplikasi per monitor. |
| v2.0 | Workspace Manager | GUI konfigurasi nama/ikon/shortcut, import-export konfigurasi, serta validasi kompatibilitas lintas versi Windows. |

Gunakan baseline v1.2.2 yang sudah lulus pengujian terlebih dahulu. Pengembangan lanjutan dilakukan pada salinan atau branch terpisah agar tidak mengganggu versi stabil.

## 17. Kredit dan lisensi

**Arcka55 DesktopSwitcher** merupakan script khusus Arcka55 yang memanfaatkan komponen pihak ketiga:

- **AutoHotkey v2** — [source code dan lisensi GPL-2.0](https://github.com/AutoHotkey/AutoHotkey).
- **VirtualDesktopAccessor** — [source code dan lisensi MIT](https://github.com/Ciantic/VirtualDesktopAccessor).
- **Google Noto Emoji** — sumber ikon pada paket Color Icon Patch awal: [Noto Emoji](https://github.com/googlefonts/noto-emoji). Pertahankan atribusi dan lisensi yang disertakan apabila menggunakan paket ikon tersebut.
- **Arcka55 Custom Icon Set** — sembilan ilustrasi ikon custom yang didesain untuk workspace DesktopSwitcher; PNG transparan dengan ukuran 256 × 256.

Lisensi masing-masing komponen tetap berlaku. Pertahankan pemberitahuan copyright, teks lisensi asli, dan persyaratan redistribusi binary. Lisensi script DesktopSwitcher sendiri mengikuti lisensi yang benar-benar ditetapkan oleh pemilik repository; lisensi dependensi tidak otomatis menjadi lisensi proyek ini.

---

**Arcka55 | DesktopSwitcher v1.2.2 — Stable baseline / Color Icon Patch**

Dokumentasi diperbarui berdasarkan konfigurasi dan pengujian pengguna pada **18 Desember 2026**.
