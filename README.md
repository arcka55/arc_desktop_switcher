# Arcka55 — DesktopSwitcher

**Portable Virtual Desktop Manager for Windows**

![Version](https://img.shields.io/badge/Version-v1.2.3-2563EB)
![Status](https://img.shields.io/badge/Status-Stable%20on%20tested%20PC-16A34A)
![AutoHotkey](https://img.shields.io/badge/AutoHotkey-v2%20x64-147D67)
![Testing](https://img.shields.io/badge/User%20Testing-PASS%20on%20tested%20PC-16A34A)
![Platform](https://img.shields.io/badge/Platform-Windows%2010%20x64-0078D4)

Arcka55 DesktopSwitcher adalah utility portable berbasis **AutoHotkey v2** dan **VirtualDesktopAccessor** untuk berpindah langsung antar-Virtual Desktop Windows melalui keyboard, memindahkan jendela aplikasi, mengelola desktop, serta menampilkan indikator desktop yang dapat dikustomisasi.

Versi terbaru memperkenalkan **Focus Navigation**, yaitu perpindahan langsung melalui DLL dengan pengelolaan fokus sebelum dan sesudah berpindah desktop. Pendekatan ini memperbaiki masalah kedipan taskbar berlebihan yang ditemukan pada versi sebelumnya, tanpa mematikan notifikasi aplikasi. Fitur dual monitor, nama desktop Unicode, ikon PNG berwarna, indikator tanpa pengambilalihan fokus, dan *Return to Original Desktop* tetap dipertahankan.

> **Latest stable: v1.2.3 — Focus Navigation Edition (19 Desember 2026).** Pengguna melaporkan perpindahan langsung berjalan lancar, tanpa kedipan taskbar yang sebelumnya muncul, dan seluruh fitur yang digunakannya berfungsi dengan baik. Status stable berlaku untuk PC pengguna: Windows 10 Pro 1909 x64, dua monitor, sembilan virtual desktop. Ini bukan jaminan bebas kedipan notifikasi asli atau kompatibilitas semua Windows Build. UAT numerik 40/40 adalah catatan v1.2.2, bukan hitungan baru v1.2.3.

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

- Berpindah langsung ke Desktop 1–9 melalui `Alt + angka`, dimulai ketika tombol angka ditekan tanpa menunggu Alt dilepas.
- Focus Navigation: mengalihkan fokus ke taskbar sebelum satu pemanggilan DLL langsung dan mengembalikan fokus ke jendela terdepan yang layak pada desktop tujuan.
- Tidak ada simulasi panah berulang, kalibrasi manual, atau pembersihan kedipan taskbar secara paksa.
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

| Versi | Nama/Fokus | Perubahan utama |
|---|---|---|
| v1.0 | Basic Desktop Switcher | Alt + angka untuk berpindah langsung ke Desktop 1–9. |
| v1.1 | Desktop & Window Management | Move window, move & follow, navigasi relatif, pin, manajemen desktop dan indikator. |
| v1.2 | Smart Desktop Manager | Riwayat desktop asal per jendela, Return to Original Desktop, nama desktop. |
| v1.2.1 | Dual Monitor Update | Pindah monitor fisik, pindah & maksimalkan, tiga mode lokasi indikator. |
| v1.2.2 | Unicode & UI Enhancement | Dukungan Unicode, label panjang, font adaptif dan ikon PNG berwarna (Color Icon Patch). |
| v1.2.3 Experimental | Native Navigation & Flash Cleanup | Percobaan mode Native/Direct dan pembersihan kedipan terbatas; pendekatan cleanup tidak digunakan pada rilis final. |
| v1.2.3 RC1 | Native SendEvent | Perpindahan melalui langkah Win + Ctrl + panah dengan jeda 300 ms. |
| v1.2.3 RC2 | Navigation Speed Optimization | Interval dapat diturunkan dari 300 ms hingga 100 ms. |
| v1.2.3 RC3 | Native Burst | Interval 0 ms untuk langkah beruntun; tetap bukan perpindahan langsung. |
| v1.2.3 RC4 | Instant Keydown | Percobaan langsung saat angka ditekan dengan Alt masih ditahan; kedipan kembali muncul. |
| **v1.2.3** | **Focus Navigation — Stable pada PC yang diuji** | Kembali ke satu panggilan DLL langsung dengan handoff fokus taskbar dan pemulihan fokus jendela tujuan. Pengguna mengonfirmasi navigasi lancar tanpa kedipan yang sebelumnya mengganggu. |

RC1–RC4 merupakan versi eksperimental historis, bukan dependensi versi stable. v1.2.3 final menggunakan kode fitur v1.2.2 Color Icon Patch sebagai dasar, bukan mesin SendEvent RC3/RC4. Pengembangan setelah versi ini sebaiknya dilakukan pada cabang atau salinan terpisah.

## 3. Kompatibilitas dan lingkungan pengujian

| Komponen | Keterangan |
|---|---|
| Sistem operasi | Windows 10 Pro, versi 1909 |
| OS Build | 18363.1679 |
| Arsitektur | 64-bit (x64) |
| AutoHotkey | v2.0.34 Portable, 64-bit |
| VirtualDesktopAccessor | DLL Windows 10 x64 dari paket referensi yang ditemukan pengguna (lihat bagian 5) |
| Display | Dua monitor fisik, mode Extend |
| Virtual Desktop | Sembilan desktop utama |
| Metode navigasi | Focus handoff + direct DLL switch melalui DllCall() |
| Metode perpindahan monitor | Shortcut asli Windows Win + Shift + panah |
| Stable terbaru pada PC yang diuji | v1.2.3 — Focus Navigation |
| Pengujian terakhir | 19 Desember 2026; pengguna melaporkan lancar, tanpa kedipan berlebihan, dan seluruh fitur yang digunakannya berjalan baik |

**Penting:** VirtualDesktopAccessor menggunakan antarmuka internal Windows sehingga kompatibilitas dapat berubah antar-versi dan OS Build. Windows 11 dan OS Build lain belum tervalidasi dengan paket ini. Gunakan [rilis resmi VirtualDesktopAccessor](https://github.com/Ciantic/VirtualDesktopAccessor/releases) yang cocok dengan OS Build tujuan dan uji secara terpisah.

Proyek sumber solusi fokus menggunakan AutoHotkey v1.1. Implementasi Arcka55 ini sudah diadaptasi ke AutoHotkey v2; tidak perlu memasang atau menjalankan v1.1 bersama-sama.

## 4. Struktur folder

Contoh folder runtime minimal yang direkomendasikan untuk v1.2.3:

```text
C:\Tools\DesktopSwitcher\
├── AutoHotkey64.exe
├── DesktopSwitcher_v1.2.3.ahk
├── VirtualDesktopAccessor.dll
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
├── license.txt
├── LICENSE_FocusNavigation.txt
└── README.md
```

Dokumentasi di folder runtime boleh bernama `README_v1.2.3.md`; gunakan `README.md` untuk root repository. Lokasi folder bebas, tetapi target shortcut harus mengikuti lokasi aktual.

| File/folder | Kegunaan | Kebutuhan |
|---|---|---|
| `AutoHotkey64.exe` | Interpreter AutoHotkey v2 Portable x64 | Wajib |
| `DesktopSwitcher_v1.2.3.ahk` | Script utama | Wajib |
| `VirtualDesktopAccessor.dll` | Akses Windows Virtual Desktop | Wajib |
| `DesktopNames.ini` | Nama desktop dan awalan emoji | Untuk nama/ikon custom |
| `MonitorSettings.ini` | Mode monitor indikator | Opsional; default Active |
| `DesktopIcons/` | Sembilan ikon PNG | Untuk ikon berwarna |
| `license.txt` | Lisensi bawaan AutoHotkey | Simpan sesuai ketentuan lisensi |
| `LICENSE_FocusNavigation.txt` | Lisensi MIT dan kredit strategi fokus | Simpan sesuai ketentuan lisensi |
| `README.md` | Dokumentasi utama | Disarankan |

Executable, script dan DLL harus berada di folder yang sama. Apabila INI atau PNG tidak tersedia, script dapat memakai pengaturan atau label fallback.

### Merapikan folder setelah upgrade

- `AutoHotkey32.exe`, `AutoHotkey.chm`, `AutoHotkey_2.0.34.zip`, `Install.cmd`, `WindowSpy.ahk` dan `UX/` tidak diperlukan untuk menjalankan script ini secara langsung melalui executable portable. Simpan sebagai cadangan bila masih diperlukan.
- `NavigationSettings.ini`, `SwitchSettings.ini`, `TaskbarCleanup.log` dan README RC/FlashCleanup tidak lagi dipakai oleh v1.2.3 final. Pindahkan ke arsip versi lama.
- Jangan hapus script versi lama atau file uji pribadi tanpa cadangan. Hentikan seluruh instance versi lama sebelum menjalankan versi terbaru.

## 5. Persiapan dan dependensi

Jika paket v1.2.2/RC3 sudah berfungsi, buat salinan folder portable terlebih dahulu. Salin script v1.2.3, DLL yang telah diuji bersama strategi fokus baru, dan lisensi tambahan dari paket Focus Navigation. Konfigurasi nama, monitor, ikon, serta AutoHotkey64.exe v2 dapat dipertahankan.

### A. Cek versi Windows

1. Tekan Win + R, ketik `winver`, lalu Enter.
2. Periksa versi dan OS Build.
3. Buka Settings > System > About untuk memastikan sistem operasi 64-bit.
4. Jika menggunakan dua monitor, tekan Win + P lalu pilih Extend.

### B. AutoHotkey v2 Portable

1. Unduh paket ZIP dari [AutoHotkey v2 — GitHub Releases](https://github.com/AutoHotkey/AutoHotkey/releases).
2. Konfigurasi yang diuji menggunakan [AutoHotkey v2.0.34](https://github.com/AutoHotkey/AutoHotkey/releases/tag/v2.0.34).
3. Ekstrak dan pastikan `AutoHotkey64.exe` versi v2 tersedia.
4. Tidak perlu menjalankan Install.cmd atau memasang AutoHotkey versi installer.

### C. VirtualDesktopAccessor

Paket Focus Navigation menggunakan salinan DLL 64-bit dari arsip referensi yang ditemukan pengguna, `arc_desktop_switcher.rar`. DLL tersebut telah dipakai dalam pengujian v1.2.3 final pada PC pengguna dan diperiksa secara statis menyediakan fungsi yang dibutuhkan.

```text
SHA-256 VirtualDesktopAccessor.dll
145431bc2090281838de31824bc829dd35688b13488f4850f4bc5f25f5e599da
```

Hash digunakan untuk membandingkan identitas file, bukan sebagai verifikasi keamanan atau jaminan kompatibilitas. Paket v1.2.2 sebelumnya menggunakan rilis Windows 10 [2019-windows10](https://github.com/Ciantic/VirtualDesktopAccessor/releases/tag/2019-windows10); kesamaan biner kedua paket tidak diklaim.

Apabila menyiapkan paket dari awal, gunakan distribusi resmi yang sesuai OS Build, pertahankan lisensinya, dan lakukan pengujian sebelum digunakan. Jangan menganggap DLL khusus Windows 11 kompatibel dengan Windows 10. Jangan jalankan executable atau DLL dari sumber yang tidak dipercaya.

## 6. Menjalankan DesktopSwitcher

### A. Melalui Command Prompt

Hentikan script versi lama terlebih dahulu melalui system tray > klik kanan ikon AutoHotkey > **Exit**.

```cmd
cd /d "C:\Tools\DesktopSwitcher"
AutoHotkey64.exe DesktopSwitcher_v1.2.3.ahk
```

Jika berhasil, ikon AutoHotkey (huruf **H**) muncul di system tray. Tooltip menampilkan `Arcka55 DesktopSwitcher v1.2.3 | Focus Navigation`.

### B. Shortcut desktop — direkomendasikan

1. Klik kanan area kosong desktop > **New > Shortcut**.
2. Masukkan target berikut:

```text
"C:\Tools\DesktopSwitcher\AutoHotkey64.exe" "C:\Tools\DesktopSwitcher\DesktopSwitcher_v1.2.3.ahk"
```

3. Klik Next, isi nama `Arcka55 - DesktopSwitcher`, lalu Finish.
4. Klik kanan shortcut > **Properties > Shortcut**.
5. Isi **Start in** dengan `C:\Tools\DesktopSwitcher`.
6. Jalankan shortcut.

Sesuaikan kedua path dengan folder yang digunakan. Pertahankan tanda kutip, khususnya untuk folder yang mengandung spasi.

Contoh pada folder khusus versi terbaru:

```text
"C:\Tools\DesktopSwitcher v1.2.3\AutoHotkey64.exe" "C:\Tools\DesktopSwitcher v1.2.3\DesktopSwitcher_v1.2.3.ahk"
```

### C. File BAT — opsional

Buat `StartDesktopSwitcher.bat` dalam folder program:

```bat
@echo off
start "" "%~dp0AutoHotkey64.exe" "%~dp0DesktopSwitcher_v1.2.3.ahk"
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

Jika terjadi benturan dengan aplikasi, pilih kombinasi yang tidak digunakan. **Jangan langsung mengganti ke Ctrl + Alt + angka**, karena kombinasi tersebut sudah digunakan oleh fitur pindah jendela sekaligus mengikuti pada v1.2.3.

## 12. Startup, pembaruan, dan rollback

### Menjalankan otomatis saat login

1. Setelah pengujian berhasil, buat shortcut yang mengarah ke v1.2.3.
2. Tekan `Win + R` dan ketik `shell:startup`.
3. Salin shortcut `Arcka55 - DesktopSwitcher` ke folder Startup.
4. Hapus shortcut DesktopSwitcher versi lama dari folder tersebut jika masih ada.
5. Logout/login atau restart komputer, lalu uji `Alt + 1` sampai `Alt + 9`.

Tidak perlu menggunakan Task Scheduler atau konfigurasi registry manual. Sesuaikan shortcut Startup jika lokasi folder program dipindahkan.

### Update versi

1. Hentikan instance DesktopSwitcher lama dari system tray melalui **Exit**.
2. Cadangkan seluruh folder yang sedang berfungsi, termasuk DLL, script, executable, file INI, ikon, dan lisensi.
3. Buat folder salinan untuk versi baru; ekstrak paket Focus Navigation. Pertahankan nama desktop dan ikon custom yang sudah dibuat.
4. Sesuaikan target shortcut desktop dan Startup ke `DesktopSwitcher_v1.2.3.ahk` menggunakan AutoHotkey64.exe v2.
5. Jika hanya mengganti nama desktop atau PNG, nama script tetap sama; shortcut tidak perlu diubah.
6. Uji fungsi dengan aplikasi non-sensitif seperti Notepad sebelum kembali menggunakan aplikasi kerja. Pastikan tidak ada script v1.1 atau RC lain berjalan bersamaan.

### Menghentikan, rollback, atau menghapus

- Klik kanan ikon H > **Suspend Hotkeys** untuk menonaktifkan shortcut sementara; pilih menu yang sama untuk mengaktifkannya kembali.
- Klik **Exit** untuk menghentikan script, atau **Reload Script** setelah perubahan AHK.
- Untuk rollback, hentikan versi terbaru, jalankan script dari folder v1.2.2 atau RC3 yang dicadangkan utuh (termasuk DLL yang cocok), lalu sesuaikan shortcut Startup.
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
| Alt + angka tidak bereaksi | Periksa apakah script aktif, hotkey tidak di-suspend, desktop tersedia, tidak ada benturan shortcut, dan fokus taskbar tidak ditolak Windows. |
| Windows menolak fokus taskbar | Perpindahan sengaja dibatalkan agar script tidak memakai metode direct lama tanpa pengelolaan fokus. Tunggu Windows stabil, coba lagi, atau gunakan versi cadangan. |
| Desktop berpindah tetapi jendela tujuan tidak fokus | Windows dapat menolak pengambilalihan fokus; klik jendela yang ingin digunakan. Script tidak memaksa aktivasi berulang. |
| Kedipan taskbar muncul kembali | Bedakan notifikasi normal dengan kedipan massal saat berpindah. Catat aplikasi dan kondisi; jangan mematikan notifikasi penting, terutama SIMRS. |
| Nama desktop tidak sesuai | Periksa urutan DesktopNames.ini, letak file dan encoding UTF-8 / UTF-16 LE BOM. |
| Emoji terbaca sebagai karakter acak | Gunakan v1.2.3 dengan pembacaan Unicode; simpan INI kembali dalam encoding yang didukung. |
| Emoji tidak berwarna | Pastikan v1.2.3 aktif, awalan emoji cocok, dan PNG yang tepat tersedia di DesktopIcons. |
| Nama desktop terlalu panjang | Gunakan nama yang ringkas; v1.2.3 menyesuaikan ukuran font tetapi nama yang sangat panjang tetap dibatasi lebar/tinggi panel. |
| Indikator pada monitor yang salah | Periksa mode Extend, nilai IndicatorMonitor, pengaturan display/DPI serta jendela aktif. |
| Jendela tidak dapat pindah monitor | Uji Win + Shift + Left/Right secara manual; periksa fullscreen eksklusif, hak akses dan batasan aplikasi. |
| Jendela tidak dapat dipindahkan ke desktop lain | Pastikan jendela bukan target yang di-pin dan desktop tujuan tersedia. |
| Return to Origin tidak bekerja | Riwayat harus berasal dari pemindahan melalui shortcut script; periksa apakah pernah reload atau mengubah jumlah/urutan desktop. |
| Script tidak berjalan setelah login | Periksa shortcut di shell:startup dan validitas path executable serta AHK. |
| Dua versi berjalan bersamaan | Hentikan setiap instance lama melalui system tray, lalu jalankan satu shortcut versi terbaru. |

Jika Windows Explorer atau aplikasi menjadi tidak stabil, hentikan script dan periksa kesesuaian OS Build dan DLL terlebih dahulu. Hindari mengganti DLL dari sumber yang tidak dikenal.

## 14. Mekanisme kerja dan batasan

### Focus Navigation Engine

```mermaid
flowchart TD
    A["Alt + angka"] --> B["Validasi desktop & simpan monitor asal"]
    B --> C["Alihkan fokus ke taskbar Windows"]
    C --> D{"Fokus diterima?"}
    D -->|Ya| E["GoToDesktopNumber: satu panggilan DLL"]
    D -->|Tidak| F["Batalkan & tampilkan pesan"]
    E --> G{"Desktop tujuan terkonfirmasi?"}
    G -->|Ya| H["Pertahankan/aktifkan jendela tujuan yang layak"]
    G -->|Tidak| I["Tampilkan pesan gagal"]
    H --> J["Tampilkan indikator tanpa mengambil fokus"]
```

Script membaca jumlah dan posisi desktop menggunakan `GetDesktopCount` dan `GetCurrentDesktopNumber`. Pada perpindahan langsung, `FindWindowW` mencari taskbar utama (`Shell_TrayWnd`), kemudian `SetForegroundWindow` mengalihkan fokus. `GoToDesktopNumber` dipanggil satu kali; indeks DLL mulai dari nol (misalnya Desktop 7 = indeks 6). Setelah desktop tujuan terkonfirmasi, script memakai `IsWindowOnDesktopNumber` atau pembacaan posisi jendela untuk memilih aplikasi terdepan yang valid, terlihat, bukan minimized, pinned, shell atau overlay. Mode pindah & ikuti memprioritaskan handle jendela yang baru dipindahkan dan identitasnya.

Implementasi ini mengikuti strategi fokus yang ditemukan pengguna pada proyek Windows Desktop Switcher, diadaptasi ke AutoHotkey v2. Dokumentasi Windows menjelaskan bahwa [SetForegroundWindow](https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-setforegroundwindow) dapat ditolak oleh sistem; penolakan pengambilalihan fokus dapat memicu kedipan taskbar. Pada konfigurasi yang diuji, strategi baru berhasil menurut laporan pengguna. Tidak ada klaim bahwa semua penyebab kedipan Windows telah dihilangkan.

### Perbedaan mesin navigasi

| Metode | Perpindahan | Pengelolaan fokus | Status |
|---|---|---|---|
| v1.2.2 | DLL langsung | Tidak ada handoff taskbar/target pada navigasi biasa | Baseline lama; kemudian ditemukan kedipan |
| RC1–RC3 | Panah Windows secara berurutan (SendEvent) | Menunggu pelepasan modifier | Eksperimental, berjalan tetapi tidak benar-benar langsung |
| RC4 | SendEvent saat keydown | Alt tidak harus dilepas | Eksperimental; kedipan kembali |
| **v1.2.3** | **DLL langsung (satu panggilan)** | **Taskbar → desktop tujuan → fokus aplikasi** | **Stable pada PC yang diuji** |

Tidak ada Taskbar Flash Cleanup, perubahan registry, kalibrasi F8, fallback otomatis ke DLL Direct lama tanpa focus handoff, atau delay antar-desktop. Perpindahan dimulai saat kombinasi Alt + angka ditekan; waktu aktual bergantung pada Windows. Jeda 45 ms setelah perpindahan digunakan sebelum indikator tampil.

### Arsitektur lainnya

Script memindahkan jendela menggunakan fungsi DLL yang didukung dan memeriksa hasilnya. Untuk monitor fisik, script memanfaatkan shortcut asli Windows Win + Shift + panah serta memeriksa perubahan monitor. Indikator menggunakan GUI ringan yang tidak mengambil fokus.

### Batasan dan keamanan informasi

- Jika Windows menolak handoff ke taskbar, script membatalkan navigasi. Fokus target bersifat best effort; tidak ada pemaksaan berulang.
- Desktop kosong tetap valid. Jendela minimized tidak dibuka paksa sebagai target fokus; jendela pinned bukan target fokus spesifik suatu desktop.
- Klik dan pastikan aplikasi yang dimaksud benar-benar mendapat fokus sebelum mengetik, khususnya saat menggunakan SIMRS.
- Kedipan notifikasi aplikasi yang sah tetap diperbolehkan.
- Kompatibilitas DLL bergantung pada OS Build. Aplikasi fullscreen eksklusif, Remote Desktop, jendela dengan hak akses berbeda, serta mixed DPI dapat memiliki perilaku khusus.
- Shortcut langsung terbatas Desktop 1–9; desktop tambahan dapat dijangkau melalui navigasi relatif atau Task View.
- Pin berlaku pada jendela, sehingga jendela dapat terlihat pada seluruh desktop. Hindari menyematkan jendela sensitif ketika berbagi layar.
- Script tidak dirancang membaca isi chat, data pasien atau database SIMRS. Riwayat desktop asal hanya menyimpan identitas teknis jendela dan nomor desktop sementara.
- Tidak ada benchmark kecepatan runtime, pengujian CI, atau sertifikasi lintas-OS yang diklaim.

## 15. Hasil pengujian

### v1.2.3 — Focus Navigation (19 Desember 2026)

Pengguna telah menjalankan paket v1.2.3 terbaru pada PC yang sama dan melaporkan: aman, lancar, tidak ada kedipan, seluruhnya berjalan dengan baik. Berdasarkan laporan itu, v1.2.3 ditetapkan sebagai versi stable untuk konfigurasi yang diuji.

| Aspek | Hasil |
|---|---|
| Perpindahan langsung | Dilaporkan lancar |
| Kedipan taskbar yang sebelumnya mengganggu | Tidak ditemukan pada pengujian terbaru yang dilaporkan |
| Penggunaan fitur yang diuji pengguna | Dilaporkan aman dan berjalan baik |
| Validasi statis kode | Semua 39 definisi hotkey v1.2.2 dipertahankan; DLL x64 dan fungsi ekspor diperiksa |
| Pengujian Windows dan dua monitor | Berdasarkan penggunaan pada PC pengguna; bukan eksekusi Windows otomatis di lingkungan pengembangan |

Catatan pengujian v1.2.3 merupakan konfirmasi penggunaan keseluruhan, bukan laporan checklist numerik baru. Status ini dibatasi pada lingkungan dan skenario yang telah dicoba. Lakukan pengujian lebih lanjut untuk OS Build lain, perangkat berbeda, dan sesi penggunaan panjang.

### Riwayat UAT v1.2.2 — 18 Desember 2026 (historis)

| Kategori | Lulus | Total |
|---|---:|---:|
| Navigasi Virtual Desktop | 11 | 11 |
| Pemindahan aplikasi dan Return to Origin | 4 | 4 |
| Dual Monitor | 6 | 6 |
| Desktop Management | 4 | 4 |
| Indikator dan tampilan | 7 | 7 |
| Stabilitas dan penggunaan harian | 8 | 8 |
| **Total v1.2.2** | **40** | **40** |

Pengujian awal v1.2.2 mencatat 38/40 skenario, lalu dua skenario Return to Origin dikonfirmasi. Kedipan saat perpindahan setelah berinteraksi dengan aplikasi ditemukan dalam penggunaan lanjutan; hal itulah yang memicu seri RC dan pengembangan Focus Navigation. Skor 40/40 tersebut tidak dipindahkan menjadi skor baru v1.2.3.

### Checklist regresi yang disarankan untuk perangkat lain

- [ ] Alt + 1–9, perpindahan dekat/jauh, tahan Alt tanpa menunggu dilepas.
- [ ] Tidak terjadi kedipan massal setelah berinteraksi dengan aplikasi; notifikasi asli tetap normal.
- [ ] Fokus jendela tujuan benar, desktop kosong dan jendela minimized ditangani dengan aman.
- [ ] Pemindahan jendela dengan/tanpa mengikuti dan Return to Origin.
- [ ] Pindah monitor dua arah; maksimalisasi; indikator Active, All, Primary.
- [ ] Pin/unpin, buat/tutup desktop uji dengan konfirmasi.
- [ ] Ikon berwarna, label panjang, indikator manual dan fade tanpa mengambil fokus.
- [ ] Browser Back/Forward, startup login dan satu instance.
- [ ] Navigasi manual bawaan Windows tetap berjalan.

Uji awal dengan aplikasi nonkritis; jangan gunakan data pasien atau transaksi pelayanan aktif untuk uji pemindahan jendela.

## 16. Repository dan roadmap

### Pengelolaan repository

- Nama proyek: `Arcka55-DesktopSwitcher`.
- Gunakan README ini sebagai dokumentasi utama di root repository.
- Rilis yang direkomendasikan: tag `v1.2.3`, judul **v1.2.3 — Focus Navigation Edition** (buat tag/release pada repository setelah siap; dokumen ini tidak menyatakan tag telah dipublikasikan).
- Pertahankan v1.2.2 serta RC1–RC4 sebagai arsip/pengembangan historis. Jangan jalankan bersamaan.
- Simpan script, contoh konfigurasi, ikon PNG, dokumentasi dan pemberitahuan lisensi yang diperlukan. Cadangkan folder runtime yang telah diuji, misalnya `Arcka55_DesktopSwitcher_v1.2.3_Stable.zip`.
- Jangan menyertakan password, token, data pasien, konfigurasi sensitif rumah sakit, ataupun log yang memuat informasi sensitif.
- Untuk repository publik, periksa ketentuan redistribusi dependensi sebelum membundel binary. Alternatif: sertakan source script, lisensi dan petunjuk sumber resmi.

### Roadmap (belum diimplementasikan)

| Versi rencana | Fokus | Rencana |
|---|---|---|
| v1.3 | Stability & Configuration | Error logging, pemeriksaan kompatibilitas, shortcut/indikator melalui konfigurasi, last-opened desktop dan dukungan Numpad opsional. |
| v1.4 | Smart Workspace | Penempatan aplikasi otomatis berdasarkan aturan, profil workspace dan posisi aplikasi per monitor. |
| v2.0 | Workspace Manager | GUI konfigurasi nama/ikon/shortcut, import-export konfigurasi dan validasi lintas versi Windows. |

Prioritaskan kestabilan v1.2.3 pada lingkungan yang sudah diuji. Jangan mengubah mesin navigasi stable tanpa regresi pada salinan/cabang pengembangan.

## 17. Kredit dan lisensi

**Arcka55 DesktopSwitcher** adalah script khusus Arcka55 yang memanfaatkan proyek open-source:

- **[pmb6tz/windows-desktop-switcher](https://github.com/pmb6tz/windows-desktop-switcher)** — referensi strategi pengelolaan fokus yang ditemukan oleh pengguna dan diadaptasi ke AutoHotkey v2. Lisensi MIT dipertahankan dalam `LICENSE_FocusNavigation.txt`. Kredit kepada Paul Bozzay, Elijas Dapšauskas, Sergio Dias, dan Jari Pennanen; serta [sdias/win-10-virtual-desktop-enhancer](https://github.com/sdias/win-10-virtual-desktop-enhancer) sebagai referensi yang diakui dalam proyek asal.
- **[Ciantic/VirtualDesktopAccessor](https://github.com/Ciantic/VirtualDesktopAccessor)** — library akses virtual desktop, lisensi MIT.
- **[AutoHotkey v2](https://github.com/AutoHotkey/AutoHotkey)** — interpreter, lisensi GPL-2.0.
- **[Google Noto Emoji](https://github.com/googlefonts/noto-emoji)** — sumber ikon pada paket Color Icon Patch awal; pertahankan atribusi dan lisensinya jika digunakan.
- **Arcka55 Custom Icon Set** — sembilan PNG transparan untuk workspace DesktopSwitcher.

Pertahankan seluruh pemberitahuan copyright, teks lisensi asli, dan syarat redistribusi masing-masing komponen. Untuk distribusi executable AutoHotkey atau binary pihak ketiga, pastikan persyaratan lisensi (termasuk penyediaan source terkait sesuai ketentuan GPL) terpenuhi. Lisensi script Arcka55 sendiri mengikuti lisensi yang benar-benar ditetapkan pemilik repository; tetap hormati lisensi kode MIT yang diadaptasi.

---

**Arcka55 | DesktopSwitcher v1.2.3 — Stable / Focus Navigation Edition**

Dokumentasi diperbarui **19 Desember 2026**, berdasarkan konfigurasi dan pengujian pengguna. Stable berlaku pada lingkungan yang diuji.
