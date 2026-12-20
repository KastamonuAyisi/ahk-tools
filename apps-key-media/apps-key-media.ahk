#Requires AutoHotkey v2.0
#SingleInstance Force

; Torima TK01 - sag taraftaki Menu/Applications tusu (AppsKey) medya kontrolleri
; Tek bas        : Oynat / Duraklat
; Basili + Sol   : Onceki parca
; Basili + Sag   : Sonraki parca
; Basili + Yukari: Ses ac
; Basili + Asagi : Ses kis
; Basili + Enter : Sessize al

AppsKey::Send "{Media_Play_Pause}"

AppsKey & Left::Send "{Media_Prev}"
AppsKey & Right::Send "{Media_Next}"
AppsKey & Up::Send "{Volume_Up}"
AppsKey & Down::Send "{Volume_Down}"
AppsKey & Enter::Send "{Volume_Mute}"
