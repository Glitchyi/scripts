#!/usr/bin/env sh
set -eu

info() {
  printf '%s\n' "==> $*"
}

warn() {
  printf '%s\n' "warning: $*" >&2
}

need_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    warn "missing required command: $1"
    return 1
  fi
}

backup_file() {
  file=$1
  if [ -f "$file" ]; then
    cp "$file" "$file.backup.$(date +%Y%m%d%H%M%S)"
  fi
}

set_zsh_theme() {
  zshrc=${ZDOTDIR:-$HOME}/.zshrc
  theme='ZSH_THEME="powerlevel10k/powerlevel10k"'

  touch "$zshrc"
  backup_file "$zshrc"

  if grep -q '^ZSH_THEME=' "$zshrc"; then
    sed -i.bak 's|^ZSH_THEME=.*|ZSH_THEME="powerlevel10k/powerlevel10k"|' "$zshrc"
    rm -f "$zshrc.bak"
  else
    printf '\n%s\n' "$theme" >>"$zshrc"
  fi
}

install_oh_my_zsh() {
  if [ -d "$HOME/.oh-my-zsh" ]; then
    info "Oh My Zsh already installed"
    return
  fi

  need_cmd curl
  need_cmd sh

  info "Installing Oh My Zsh"
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
}

install_powerlevel10k() {
  target="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"

  if [ -d "$target" ]; then
    info "Powerlevel10k already installed"
    return
  fi

  need_cmd git

  info "Installing Powerlevel10k"
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$target"
}

main() {
  install_oh_my_zsh
  install_powerlevel10k
  set_zsh_theme
  info "Done. Restart your shell or run: exec zsh"
}

main "$@"
