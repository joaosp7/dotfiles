# Dotfiles (Linux / KDE Plasma + Ghostty)

Configurações de terminal e entrada de texto (acentos, aspas e cedilha) para Linux com KDE Plasma (Wayland) e Ghostty.

## O que está incluído

- [`.config/ghostty/config.ghostty`](.config/ghostty/config.ghostty)
  - Tamanho padrão da janela: `170x45`
  - Barra de abas sempre visível e integrada na barra de título (`window-decoration = client`, `gtk-titlebar-style = tabs`, `gtk-wide-tabs = false`)
  - Atalhos: `Ctrl+T` (nova aba) e `Ctrl+W` (fechar aba)
- [`.config/environment.d/im.conf`](.config/environment.d/im.conf)
  - Define `GTK_IM_MODULE=gtk-im-context-simple` globalmente na sessão `systemd --user` / KDE Plasma para que GTK 3 e GTK 4 leiam o `.XCompose` (cedilha e *dead keys* em todo o sistema)
- [`.config/systemd/user/app-com.mitchellh.ghostty.service.d/im.conf`](.config/systemd/user/app-com.mitchellh.ghostty.service.d/im.conf)
  - Define `GTK_IM_MODULE=simple` no serviço systemd do Ghostty para corrigir *dead keys* (acentos e aspas) no GTK 4 + Wayland
- [`.XCompose`](.XCompose)
  - Mapeia `'` + `c` → `ç` e `'` + `C` → `Ç` no layout `us (intl)` com locale `en_US.UTF-8`

## Instalação

```bash
chmod +x install.sh
./install.sh
```

O script faz backup de arquivos existentes antes de criar os symlinks e recarrega o `systemd --user`. Depois, reinicie o Ghostty:

```bash
systemctl --user restart app-com.mitchellh.ghostty.service
```
