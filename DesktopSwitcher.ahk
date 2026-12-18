#Requires AutoHotkey v2.0
#SingleInstance Force

; IT SPACE - Virtual Desktop Switcher
; Windows 10 x64 | Alt + 1-9
; Place the Windows 10 release of VirtualDesktopAccessor.dll
; beside this script, and run with AutoHotkey64.exe.

if A_PtrSize != 8 {
    MsgBox("Gunakan AutoHotkey64.exe (64-bit).", "Desktop Switcher")
    ExitApp()
}

dllPath := A_ScriptDir "\VirtualDesktopAccessor.dll"

if !FileExist(dllPath) {
    MsgBox("VirtualDesktopAccessor.dll tidak ditemukan di folder script.", "Desktop Switcher")
    ExitApp()
}

hDLL := DllCall("Kernel32\LoadLibraryW", "WStr", dllPath, "Ptr")
if !hDLL {
    MsgBox("DLL gagal dimuat. Periksa versi Windows 10 x64 dan dependensi Visual C++ Runtime. Error: " A_LastError, "Desktop Switcher")
    ExitApp()
}

goToDesktop := DllCall("Kernel32\GetProcAddress", "Ptr", hDLL, "AStr", "GoToDesktopNumber", "Ptr")
getDesktopCount := DllCall("Kernel32\GetProcAddress", "Ptr", hDLL, "AStr", "GetDesktopCount", "Ptr")

if !goToDesktop || !getDesktopCount {
    MsgBox("Fungsi DLL tidak ditemukan. Gunakan rilis Windows 10 yang sesuai.", "Desktop Switcher")
    ExitApp()
}

SwitchDesktop(number) {
    global goToDesktop, getDesktopCount
    count := DllCall(getDesktopCount, "Int")
    if (number >= 1 && number <= count)
        DllCall(goToDesktop, "Int", number - 1)
}

; Alt + angka pada baris atas keyboard.
!1::SwitchDesktop(1)
!2::SwitchDesktop(2)
!3::SwitchDesktop(3)
!4::SwitchDesktop(4)
!5::SwitchDesktop(5)
!6::SwitchDesktop(6)
!7::SwitchDesktop(7)
!8::SwitchDesktop(8)
!9::SwitchDesktop(9)

; Jika hotkey bentrok dengan aplikasi, ganti masing-masing ! menjadi ^!
; Contoh: ^!1::SwitchDesktop(1) untuk Ctrl + Alt + 1.
