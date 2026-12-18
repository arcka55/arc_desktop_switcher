# Arcka55 — DesktopSwitcher

Utility portable untuk berpindah langsung antar-Virtual Desktop Windows menggunakan shortcut keyboard, tanpa harus membuka Task View (Win + Tab).

## 1. Fitur

- Berpindah langsung ke Desktop 1–9 menggunakan Alt + angka.
- Berjalan di latar belakang menggunakan AutoHotkey v2 Portable.
- Tidak memerlukan instalasi AutoHotkey jika dijalankan melalui executable portable.
- Tidak memerlukan hak Administrator untuk penggunaan normal.
- Dapat dijalankan otomatis saat pengguna login Windows.
- Tidak mengubah registry secara manual.
- Script mengabaikan nomor desktop yang belum tersedia.

## 2. Kompatibilitas dan lingkungan pengujian

| Komponen | Keterangan |
|---|---|
| Sistem operasi yang telah diuji pengguna | Windows 10 Pro, versi 1909, OS Build 18363.1679, 64-bit |
| AutoHotkey | v2.0.34 Portable (64-bit) |
| VirtualDesktopAccessor | Rilis Windows 10: `2019-windows10` |
| Metode | Pemanggilan fungsi DLL melalui `DllCall()` |

**Status:** berhasil digunakan pada konfigurasi Windows 10 di atas, berdasarkan pengujian pengguna. Versi Windows dan OS Build lain belum diuji untuk paket ini.

Untuk Windows 11, gunakan rilis VirtualDesktopAccessor yang sesuai dengan OS Build tujuan. Jangan mengasumsikan DLL Windows 10 dapat digunakan langsung pada Windows 11. Periksa [rilis resmi VirtualDesktopAccessor](https://github.com/Ciantic/VirtualDesktopAccessor/releases) dan lakukan pengujian terlebih dahulu.

## 3. Struktur folder

Lokasi contoh:

```text
C:\Tools\DesktopSwitcher\
├── UX/
├── AutoHotkey.chm
├── AutoHotkey_2.0.34.zip
├── AutoHotkey32.exe
├── AutoHotkey64.exe
├── DesktopSwitcher.ahk
├── Install.cmd
├── license.txt
├── VirtualDesktopAccessor.dll
└── WindowSpy.ahk
```

Struktur di atas mengikuti isi folder yang digunakan saat ini. Setelah README ini ditambahkan, terdapat satu file dokumentasi tambahan.

| File/folder | Kegunaan | Diperlukan untuk DesktopSwitcher? |
|---|---|---|
| `AutoHotkey64.exe` | Interpreter AutoHotkey v2 64-bit | Ya |
| `DesktopSwitcher.ahk` | Script utama Arcka55 | Ya |
| `VirtualDesktopAccessor.dll` | Library untuk mengakses Virtual Desktop | Ya |
| `license.txt` | Lisensi bawaan AutoHotkey | Simpan sebagai dokumentasi lisensi |
| `AutoHotkey_2.0.34.zip` | Arsip ZIP dari AutoHotkey | Opsional sebagai cadangan |
| `AutoHotkey32.exe` | Interpreter 32-bit | Tidak, script ini memerlukan 64-bit |
| `AutoHotkey.chm` | Dokumentasi bantuan AutoHotkey | Opsional |
| `Install.cmd` | Komponen instalasi AutoHotkey | Tidak perlu dijalankan untuk mode portable |
| `WindowSpy.ahk` | Utilitas identifikasi jendela | Opsional |
| `UX/` | Komponen pendukung antarmuka dan pengelolaan AutoHotkey | Tidak perlu digunakan untuk menjalankan script ini secara langsung |

Tiga file yang diperlukan untuk menjalankan script secara langsung harus berada dalam satu folder:

```text
DesktopSwitcher/
├── AutoHotkey64.exe
├── DesktopSwitcher.ahk
└── VirtualDesktopAccessor.dll
```

Simpan juga dokumentasi dan lisensi asli masing-masing komponen.

## 4. Persiapan

Jika folder sudah lengkap seperti struktur di atas, langsung lanjut ke bagian 5.

### A. Cek versi dan arsitektur Windows

1. Tekan `Win + R`.
2. Ketik `winver`, lalu tekan Enter.
3. Periksa versi Windows dan OS Build.
4. Buka **Settings > System > About** dan pastikan **System type** menunjukkan sistem operasi 64-bit.

### B. Siapkan AutoHotkey v2 Portable

1. Buka [AutoHotkey v2 — GitHub Releases](https://github.com/AutoHotkey/AutoHotkey/releases).
2. Pilih paket ZIP AutoHotkey v2. Konfigurasi ini menggunakan versi [v2.0.34](https://github.com/AutoHotkey/AutoHotkey/releases/tag/v2.0.34).
3. Ekstrak ZIP ke folder `C:\Tools\DesktopSwitcher`.
4. Pastikan `AutoHotkey64.exe` tersedia.

Tidak perlu menjalankan `Install.cmd` atau memasang AutoHotkey versi installer.

### C. Siapkan VirtualDesktopAccessor

1. Buka [VirtualDesktopAccessor — Windows 10](https://github.com/Ciantic/VirtualDesktopAccessor/releases/tag/2019-windows10).
2. Unduh `VirtualDesktopAccessor.dll` dari bagian Assets.
3. Simpan DLL di folder yang sama dengan file script.
4. Pastikan `DesktopSwitcher.ahk` juga telah tersedia di folder tersebut.

> Unduh executable dan DLL hanya dari sumber tepercaya. Jangan menggunakan DLL Windows 11 pada konfigurasi Windows 10 ini.

## 5. Menjalankan DesktopSwitcher

### Metode A — CMD (pengujian pertama)

Buka Command Prompt, lalu jalankan dua perintah berikut:

```cmd
cd /d C:\Tools\DesktopSwitcher
AutoHotkey64.exe DesktopSwitcher.ahk
```

Jika berjalan normal, ikon AutoHotkey biasanya muncul pada system tray di kanan bawah taskbar. Jika ikon tidak langsung terlihat, buka daftar ikon tersembunyi.

CMD hanya diperlukan untuk metode ini. Setelah script diuji, gunakan shortcut agar tidak harus membuka CMD setiap kali.

### Metode B — Shortcut desktop (direkomendasikan)

1. Klik kanan area kosong di desktop Windows.
2. Pilih **New > Shortcut**.
3. Pada kolom lokasi, masukkan:

```text
"C:\Tools\DesktopSwitcher\AutoHotkey64.exe" "C:\Tools\DesktopSwitcher\DesktopSwitcher.ahk"
```

4. Klik **Next**.
5. Isi nama shortcut: `Arcka55 - DesktopSwitcher`.
6. Klik **Finish**.
7. Klik dua kali shortcut tersebut untuk menjalankan script.

Jika lokasi folder berbeda, sesuaikan kedua path di atas. Pertahankan tanda kutip untuk mengantisipasi nama folder yang mengandung spasi.

### Metode C — File BAT (opsional)

Buat file bernama `StartDesktopSwitcher.bat` di folder DesktopSwitcher dengan isi:

```bat
@echo off
start "" "%~dp0AutoHotkey64.exe" "%~dp0DesktopSwitcher.ahk"
exit
```

Klik dua kali file BAT untuk menjalankan script. Metode ini menggunakan lokasi relatif terhadap file BAT, sehingga paket dapat dipindahkan sebagai satu folder.

## 6. Daftar shortcut

### Shortcut DesktopSwitcher

Gunakan Alt bersamaan dengan angka pada baris atas keyboard.

| Shortcut | Fungsi |
|---|---|
| Alt + 1 | Berpindah ke Desktop 1 |
| Alt + 2 | Berpindah ke Desktop 2 |
| Alt + 3 | Berpindah ke Desktop 3 |
| Alt + 4 | Berpindah ke Desktop 4 |
| Alt + 5 | Berpindah ke Desktop 5 |
| Alt + 6 | Berpindah ke Desktop 6 |
| Alt + 7 | Berpindah ke Desktop 7 |
| Alt + 8 | Berpindah ke Desktop 8 |
| Alt + 9 | Berpindah ke Desktop 9 |

Contoh: dari Desktop 9, tekan **Alt + 2** untuk langsung menuju Desktop 2.

Desktop harus sudah dibuat melalui Task View. Script ini tidak membuat desktop baru ketika nomor tujuan belum tersedia. Penomoran mengikuti urutan Virtual Desktop Windows saat ini.

### Shortcut bawaan Windows yang tetap dapat digunakan

| Shortcut | Fungsi |
|---|---|
| Win + Tab | Membuka Task View |
| Win + Ctrl + D | Membuat Virtual Desktop baru |
| Win + Ctrl + Left | Berpindah ke desktop sebelumnya |
| Win + Ctrl + Right | Berpindah ke desktop berikutnya |
| Win + Ctrl + F4 | Menutup Virtual Desktop aktif |
| Alt + Tab | Berpindah antarjendela aplikasi |

## 7. Menjalankan otomatis saat login Windows

Setelah script berhasil diuji:

1. Buat shortcut seperti pada Metode B.
2. Tekan `Win + R`.
3. Ketik:

```text
shell:startup
```

4. Tekan Enter.
5. Salin shortcut **Arcka55 - DesktopSwitcher** ke folder Startup yang terbuka.
6. Logout lalu login kembali, atau restart komputer.
7. Uji `Alt + 1` sampai `Alt + 9`.

Script akan dijalankan pada sesi pengguna Windows. Tidak perlu membuka CMD ataupun menjalankan Task Scheduler.

> Jika folder DesktopSwitcher dipindahkan, perbarui path pada shortcut Startup agar tetap mengarah ke executable dan script yang benar.

## 8. Menghentikan atau menonaktifkan DesktopSwitcher

**Menghentikan sementara:**

1. Cari ikon AutoHotkey di system tray.
2. Klik kanan ikon.
3. Pilih **Suspend Hotkeys** jika hanya ingin menonaktifkan shortcut sementara, atau **Exit** untuk menghentikan script.
4. Jalankan ulang shortcut DesktopSwitcher jika ingin mengaktifkannya kembali.

**Menonaktifkan Startup:**

1. Buka `shell:startup` melalui Win + R.
2. Hapus shortcut Arcka55 - DesktopSwitcher dari folder Startup.
3. Hentikan script yang masih berjalan melalui menu **Exit**.

**Menghapus paket portable:** setelah script dihentikan dan shortcut Startup dihapus, folder DesktopSwitcher dapat dipindahkan atau dihapus. Instalasi AutoHotkey v1.1 yang tidak lagi digunakan dapat di-uninstall secara terpisah.

## 9. Mengubah kombinasi shortcut (opsional)

Jika Alt + angka bertabrakan dengan shortcut aplikasi lain, edit `DesktopSwitcher.ahk` menggunakan Notepad atau text editor.

Contoh konfigurasi bawaan:

```ahk
!1::SwitchDesktop(1)
!2::SwitchDesktop(2)
!3::SwitchDesktop(3)
```

Jika ingin menggunakan Ctrl + Alt + angka, ubah menjadi:

```ahk
^!1::SwitchDesktop(1)
^!2::SwitchDesktop(2)
^!3::SwitchDesktop(3)
```

Lakukan perubahan yang sama untuk angka 4–9.

| Simbol AutoHotkey | Tombol |
|---|---|
| `!` | Alt |
| `^` | Ctrl |
| `+` | Shift |
| `#` | Windows |

Simpan perubahan, kemudian pilih **Reload Script** pada ikon AutoHotkey atau jalankan ulang shortcut. Buat cadangan script sebelum mengeditnya.

## 10. Troubleshooting

| Kendala | Solusi |
|---|---|
| Script meminta AutoHotkey 64-bit | Jalankan melalui `AutoHotkey64.exe`, bukan `AutoHotkey32.exe`. |
| DLL tidak ditemukan | Pastikan nama file `VirtualDesktopAccessor.dll` benar dan berada satu folder dengan script. |
| DLL gagal dimuat | Periksa arsitektur 64-bit, rilis DLL yang sesuai, dan dependensi Visual C++ Runtime. Gunakan [runtime resmi Microsoft](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist) yang kompatibel dengan Windows yang dipakai. |
| Fungsi DLL tidak ditemukan | Pastikan DLL menyediakan `GoToDesktopNumber` dan `GetDesktopCount`; gunakan versi yang sesuai dengan OS Build. |
| Alt + angka tidak bereaksi | Pastikan script masih aktif, desktop tujuan sudah ada, hotkey tidak disuspend, dan tidak bentrok dengan aplikasi lain. |
| File AHK dibuka oleh v1.1 | Gunakan shortcut atau perintah yang menunjuk langsung ke `AutoHotkey64.exe` versi v2 Portable. |
| Script tidak berjalan setelah login | Periksa shortcut di `shell:startup` dan pastikan path masih valid. |
| Tombol Alt + angka mengganggu NetBeans/aplikasi lain | Ganti kombinasi menjadi Ctrl + Alt + angka seperti bagian 9. |

Apabila terjadi error atau Windows Explorer menjadi tidak stabil, hentikan script, kemudian periksa kesesuaian DLL dan OS Build. Jangan langsung mengganti DLL menggunakan file dari sumber yang tidak dikenal.

## 11. Mekanisme kerja

```text
Alt + 7
   |
AutoHotkey v2 Portable
   |
DesktopSwitcher.ahk
   |
VirtualDesktopAccessor.dll
   |
Virtual Desktop Windows 7
```

Script mendeteksi kombinasi keyboard, membaca jumlah desktop dengan `GetDesktopCount`, kemudian meminta perpindahan menggunakan `GoToDesktopNumber`. DLL menggunakan indeks mulai dari 0, sehingga Desktop 7 dipanggil dengan indeks 6.

Pendekatan ini tidak mengirim shortcut panah berkali-kali. DesktopSwitcher menggunakan antarmuka internal Windows melalui library, sehingga perubahan OS Build dapat memengaruhi kompatibilitas.

## 12. Backup dan repository GitHub

Disarankan menggunakan repository private untuk menyimpan versi pengembangan:

- Nama repository: `Arcka55-DesktopSwitcher`
- Visibilitas: **Private**
- Branch utama: `main`

Simpan README dan source code script. Untuk paket ZIP lokal, cadangkan folder yang berfungsi dengan baik. Jika repository akan dibuat public, disarankan menyertakan script dan dokumentasi saja serta memberikan tautan ke dependensi resmi. Jangan menyertakan password, token, konfigurasi rumah sakit, atau data sensitif.

## 13. Kredit dan lisensi komponen

DesktopSwitcher adalah script khusus Arcka55 yang menggunakan proyek pihak ketiga berikut:

- **AutoHotkey** — [source code dan lisensi GPL-2.0](https://github.com/AutoHotkey/AutoHotkey).
- **VirtualDesktopAccessor** — [source code dan lisensi MIT](https://github.com/Ciantic/VirtualDesktopAccessor).

Lisensi masing-masing komponen tetap berlaku. Pertahankan pemberitahuan copyright dan teks lisensi asli. Jika mendistribusikan binary kepada pihak lain, periksa dan penuhi ketentuan redistribusi masing-masing proyek, termasuk persyaratan penyediaan source code terkait bagi komponen GPL. Lisensi yang mungkin dipilih untuk script DesktopSwitcher tidak otomatis mengubah lisensi AutoHotkey atau VirtualDesktopAccessor.

---

**Arcka55 | DesktopSwitcher**

Dokumentasi konfigurasi Windows 10 yang telah diuji pengguna — 18 Desember 2026.
