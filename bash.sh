#!/bin/sh
set -e

# Update and upgrade the system
apk update && apk upgrade

# Add a gentleman packages
apk add git curl wget zsh bash ncurses neovim htop tree openssh-client bat fzf ripgrep neofetch

# Install oh-my-zsh (unattended so the script continues)
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# Set zsh as the default shell
sed -i 's|/bin/ash|/bin/zsh|g' /etc/passwd

# Install plugins for oh-my-zsh
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
mkdir -p "$ZSH_CUSTOM/plugins"

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
  git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
  git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

# Configure .zshrc
ZSHRC="$HOME/.zshrc"
ZSH_THEME="agnoster"

if [ -f "$ZSHRC" ]; then
  sed -i 's|^plugins=(git)|plugins=(git zsh-autosuggestions zsh-syntax-highlighting)|' "$ZSHRC"
  sed -i "s|^ZSH_THEME=.*|ZSH_THEME=\"$ZSH_THEME\"|" "$ZSHRC"
fi

# Enter zsh so zsh loads ~/.zshrc properly
exec zsh