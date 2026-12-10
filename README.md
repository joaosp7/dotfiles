# Dotfiles (Linux / KDE Plasma + Ghostty)

Configurações de terminal e entrada de texto (acentos, aspas e cedilha) para Linux com KDE Plasma (Wayland) e Ghostty.

## O que está incluído

- [`.config/ghostty/config.ghostty`](.config/ghostty/config.ghostty)
  - Tamanho padrão da janela: `170x45`
  - Barra de abas sempre visível e integrada na barra de título (`window-decoration = client`, `gtk-titlebar-style = tabs`, `gtk-wide-tabs = false`)
  - Atalhos: `Ctrl+T` (nova aba) e `Ctrl+W` (fechar aba)
- [`.config/environment.d/im.conf`](.config/environment.d/im.conf)
  - Define `XMODIFIERS=@im=fcitx` para apps XWayland (no KDE Plasma 6 Wayland, o KWin gerencia o Fcitx 5 nativamente via Teclado Virtual)
- [`.config/fcitx5/profile`](.config/fcitx5/profile)
  - Configura o Fcitx 5 com layout `us-intl` para aplicar o `.XCompose` em apps Wayland, Chromium/Brave e Electron (com `--enable-wayland-ime --wayland-text-input-version=3`)
- [`.config/systemd/user/app-com.mitchellh.ghostty.service.d/im.conf`](.config/systemd/user/app-com.mitchellh.ghostty.service.d/im.conf)
  - Define `GTK_IM_MODULE=simple` no serviço systemd do Ghostty para corrigir *dead keys* (acentos e aspas) no GTK 4 + Wayland
- [`.XCompose`](.XCompose)
  - Mapeia `'` + `c` → `ç` e `'` + `C` → `Ç` no layout `us (intl)` com locale `en_US.UTF-8`
- [`.local/bin/stirling-pdf`](.local/bin/stirling-pdf) e [`.local/share/applications/stirling-pdf.desktop`](.local/share/applications/stirling-pdf.desktop)
  - Wrapper e atalho `.desktop` para o AppImage do Stirling PDF com `LD_PRELOAD` da `libwayland-client.so` do sistema, corrigindo tela cinza/vazia (`EGL_BAD_PARAMETER`) no WebKitGTK + Wayland

## Instalação

```bash
chmod +x install.sh
./install.sh
```

O script faz backup de arquivos existentes antes de criar os symlinks e recarrega o `systemd --user`. Depois, reinicie o Ghostty:

```bash
systemctl --user restart app-com.mitchellh.ghostty.service
```
