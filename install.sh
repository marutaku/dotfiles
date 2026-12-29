#!/bin/sh
set -eu

DOTFILES_REPO_DIR="${DOTFILES_REPO_DIR:-$HOME/codes/github.com/marutaku/dotfiles}"

command -v brew >/dev/null || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
command -v mise >/dev/null || brew install mise

[ -d "$DOTFILES_REPO_DIR" ] || git clone https://github.com/marutaku/dotfiles.git "$DOTFILES_REPO_DIR"
cd "$DOTFILES_REPO_DIR"
mise trust
mise bootstrap
