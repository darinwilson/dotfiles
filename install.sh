#!/bin/zsh
#
# Links the shared dotfiles into the current user's home. Safe to re-run.
# Existing files are moved aside to <name>.bak.<timestamp>, never deleted.

set -euo pipefail

DOTFILES=${0:A:h}
STAMP=$(date +%Y%m%d%H%M%S)

link() {
  local src=$DOTFILES/$1 dest=$2
  if [[ -L $dest && $(readlink $dest) == $src ]]; then
    return
  fi
  if [[ -e $dest || -L $dest ]]; then
    mv $dest $dest.bak.$STAMP
    echo "moved aside: $dest -> $dest.bak.$STAMP"
  fi
  mkdir -p ${dest:h}
  ln -s $src $dest
  echo "linked: $dest -> $src"
}

link zsh/zshrc               ~/.zshrc
link tmux.conf               ~/.tmux.conf
link githelpers              ~/.githelpers
link nvim                    ~/.config/nvim
link rex                     ~/.config/rex
link claude/CLAUDE.md        ~/.claude/CLAUDE.md
link claude/status_command.sh ~/.claude/status_command.sh
link herdr/settings.json     ~/.config/herdr-app/settings.json
link herdr/keys.json         ~/.config/herdr-app/keys.json
link herdr/themes/oceanic-next-dmw.json ~/.config/herdr-app/themes/oceanic-next-dmw.json
link herdr/layouts/mine.json ~/.config/herdr-app/layouts/mine.json
link herdr/mods/my-tabs     ~/.config/herdr-app/mods/my-tabs

# ~/.gitconfig stays a real per-user file because `gh auth setup-git` writes to it
if [[ -L ~/.gitconfig ]]; then
  mv ~/.gitconfig ~/.gitconfig.bak.$STAMP
  echo "moved aside: ~/.gitconfig -> ~/.gitconfig.bak.$STAMP"
fi
if ! git config --global --get-all include.path 2>/dev/null | grep -qxF $DOTFILES/gitconfig; then
  git config --global --add include.path $DOTFILES/gitconfig
  echo "added include to ~/.gitconfig"
fi

touch ~/.zshrc.local
