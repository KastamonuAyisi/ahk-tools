# AHK Tools

Küçük, bağımsız Windows otomasyon araçları (AutoHotkey v2.0). Hepsi tek dosya, kurulum yok, çalıştırması kolay.

## Araçlar

### `alacritty-hotkey`
`Ctrl+Alt+T` ile **yönetici yetkili Alacritty terminalini** açar.

- Önce UAC'siz açmayı dener (önceden kurulmuş `AlacrittyAdmin` zamanlanmış göreviyle).
- Görev yoksa UAC onayıyla (`RunAs`) açar.
- Kurulum: `setup-admin-task.ps1` (Alacritty'nin `%LOCALAPPDATA%\Programs\Alacritty\alacritty.exe` yolunda olduğunu varsayar).

### `apps-key-media`
Menü/Applications tuşunu (AppsKey) **medya kontrolüne** çevirir:

| Kombinasyon | İşlev |
|---|---|
| Tek bas | Oynat / Duraklat |
| + Sol | Önceki parça |
| + Sağ | Sonraki parça |
| + Yukarı | Ses aç |
| + Aşağı | Ses kıs |
| + Enter | Sessize al |

## Kullanım

1. [AutoHotkey v2.0](https://www.autohotkey.com/) kur.
2. İstediğin `.ahk` dosyasını çalıştır (çift tık veya `autohotkey.exe dosya.ahk`).

## Lisans

MIT. Ücretsizdir. İstersen bağışla destek olabilirsin (aşağıda).
