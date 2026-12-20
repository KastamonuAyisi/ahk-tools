#Requires AutoHotkey v2.0
#SingleInstance Force

; Ctrl+Alt+T -> Yonetici (admin) yetkili Alacritty terminal acar.
; Once "AlacrittyAdmin" zamanlanmis gorevi ile UAC'siz acmayi dener.
; Gorev calismazsa eski yontemle (UAC onayi ile) acar.

global LOGFILE := A_ScriptDir "\hotkey.log"
global ALACRITTY := EnvGet("LOCALAPPDATA") "\Programs\Alacritty\alacritty.exe"
global CWD := EnvGet("USERPROFILE")

KbLog(msg) {
    try FileAppend(FormatTime(, "yyyy-MM-dd HH:mm:ss") " | " msg "`n", LOGFILE, "UTF-8")
}

^!t:: {
    KbLog("HOTKEY pressed")
    ; 1) Zamanlanmis gorev uzerinden UAC'siz baslat
    try {
        code := RunWait('schtasks.exe /run /tn "AlacrittyAdmin"', , "Hide")
        KbLog("schtasks exit=" code)
        if (code = 0)
            return
    } catch as e {
        KbLog("schtasks ERROR: " e.Message)
    }
    ; 2) Yedek yol: dogrudan RunAs (UAC sorar)
    if !FileExist(ALACRITTY) {
        KbLog("ERROR: exe not found: " ALACRITTY)
        MsgBox "Alacritty bulunamadi:`n" ALACRITTY, "Alacritty Hotkey", "Iconx"
        return
    }
    try {
        Run '*RunAs "' ALACRITTY '" --working-directory "' CWD '"'
        KbLog("fallback Run *RunAs launched OK")
    } catch as e {
        KbLog("ERROR: " e.Message)
    }
}
