#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_file() {
  local src="$1"
  local dst="$2"

  mkdir -p "$(dirname "$dst")"

  if [ -L "$dst" ] && [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ]; then
    echo "OK (já linkado): $dst"
    return
  fi

  if [ -e "$dst" ] || [ -L "$dst" ]; then
    local backup="${dst}.bak.$(date +%Y%m%d%H%M%S)"
    echo "Backup: $dst -> $backup"
    mv "$dst" "$backup"
  fi

  ln -s "$src" "$dst"
  echo "Linkado: $dst -> $src"
}

link_file "$DOTFILES_DIR/.config/ghostty/config.ghostty" "$HOME/.config/ghostty/config.ghostty"
link_file "$DOTFILES_DIR/.config/environment.d/im.conf" "$HOME/.config/environment.d/im.conf"
link_file "$DOTFILES_DIR/.config/fcitx5/profile" "$HOME/.config/fcitx5/profile"
link_file "$DOTFILES_DIR/.config/systemd/user/app-com.mitchellh.ghostty.service.d/im.conf" "$HOME/.config/systemd/user/app-com.mitchellh.ghostty.service.d/im.conf"
link_file "$DOTFILES_DIR/.XCompose" "$HOME/.XCompose"
link_file "$DOTFILES_DIR/.local/bin/stirling-pdf" "$HOME/.local/bin/stirling-pdf"
link_file "$DOTFILES_DIR/.local/share/applications/stirling-pdf.desktop" "$HOME/.local/share/applications/stirling-pdf.desktop"

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
fi

if command -v kbuildsycoca6 >/dev/null 2>&1; then
  kbuildsycoca6 --noincremental 2>/dev/null || true
fi

if command -v systemctl >/dev/null 2>&1; then
  systemctl --user unset-environment GTK_IM_MODULE 2>/dev/null || true
  systemctl --user set-environment XMODIFIERS=@im=fcitx
  systemctl --user daemon-reload
  echo "systemd --user recarregado. Ative 'Fcitx 5' em Configurações do Sistema -> Teclado -> Teclado Virtual e faça logoff/login."
fi
