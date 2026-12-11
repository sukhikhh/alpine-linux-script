#!/bin/sh

# Update and upgrade the system
apk update && apk upgrade

# Add a gentleman packages
apk add git curl wget zsh bash ncurses neovim htop tree openssh-client bat fzf ripgrep neofetch

# Install oh-my-zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Set zsh as the default shell
sed -i 's|/bin/ash|/bin/zsh|g' /etc/passwd

# Install plugins for oh-my-zsh
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions && git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting

# Add plugins to .zshrc
ZSHRC="$HOME/.zshrc"
if [ -f "$ZSHRC" ]; then
  sed -i 's|plugins=(git)|plugins=(git zsh-autosuggestions zsh-syntax-highlighting)|' "$ZSHRC"
fi

# Set up a custom theme for oh-my-zsh
ZSH_THEME="agnoster"
sed -i "s/ZSH_THEME=\"agnoster\"/ZSH_THEME=\"$ZSH_THEME\"/g" "$ZSHRC"
source "$ZSHRC"