#!/usr/bin/env bash
# setup.sh - symlink Arch_Noctalia-dotfiles into ~/.config
# Usage: ./setup.sh

set -euo pipefail

# Directory this script lives in (the cloned repo), regardless of where it's run from
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

# Folders in the repo -> linked to $CONFIG_DIR/<name>
# Add more folder names here if you add them to the repo later.
FOLDERS=(
  cava
  hypr
  kitty
)

mkdir -p "$CONFIG_DIR"

link_folder() {
  local name="$1"
  local src="$REPO_DIR/$name"
  local dest="$CONFIG_DIR/$name"

  if [[ ! -e "$src" ]]; then
    echo "[skip]   $name (not found in repo)"
    return
  fi

  # Already linked correctly
  if [[ -L "$dest" && "$(readlink -f "$dest")" == "$(readlink -f "$src")" ]]; then
    echo "[ok]     $dest already linked"
    return
  fi

  # Existing file/folder/symlink: back it up instead of deleting
  if [[ -e "$dest" || -L "$dest" ]]; then
    mkdir -p "$BACKUP_DIR"
    mv "$dest" "$BACKUP_DIR/"
    echo "[backup] $dest -> $BACKUP_DIR/"
  fi

  ln -s "$src" "$dest"
  echo "[link]   $dest -> $src"
}

echo "Repo:   $REPO_DIR"
echo "Target: $CONFIG_DIR"
echo

for folder in "${FOLDERS[@]}"; do
  link_folder "$folder"
done

echo
echo "Done. Existing configs (if any) were backed up to: $BACKUP_DIR"
echo "Restart Hyprland / kitty to apply the changes."
