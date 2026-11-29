# Arch Noctalia Dotfiles

My Arch Linux setup using Hyprland and Noctalia. The configs are kept in this repo and symlinked into `~/.config`, so any edit you make in `~/.config` is automatically tracked by git.

## What's included

| Folder  | Purpose                      | Linked to           |
| ------- | ---------------------------- | ------------------- |
| `hypr`  | Hyprland window manager      | `~/.config/hypr`    |
| `kitty` | Kitty terminal emulator      | `~/.config/kitty`   |
| `cava`  | Cava audio visualizer        | `~/.config/cava`    |

## Requirements

- Arch Linux (or an Arch-based distro)
- `git`
- An AUR helper such as `yay` or `paru` (needed for Noctalia)

## Installation

### 1. Install the packages

```bash
# Official repos
sudo pacman -S --needed git hyprland kitty cava

# AUR (Noctalia shell)
yay -S noctalia-shell
```

> If the Noctalia package name differs on your system, check the AUR or the Noctalia docs.

### 2. Clone the repo

```bash
git clone https://github.com/Kenrish/Arch_Noctalia-dotfiles.git ~/Arch_Noctalia-dotfiles
cd ~/Arch_Noctalia-dotfiles
```

Keep the repo in a permanent location. The symlinks point back to it, so moving or deleting the folder breaks them.

### 3. Run the setup script

```bash
chmod +x setup.sh
./setup.sh
```

The script will:

- Create a symlink in `~/.config` for each folder in the repo (`hypr`, `kitty`, `cava`)
- Back up any existing config to `~/.dotfiles_backup/<timestamp>/` instead of deleting it
- Skip anything that is already linked correctly

### 4. Apply the changes

Log out and start a Hyprland session, or reload with:

```bash
hyprctl reload
```

Restart kitty and cava to pick up their new configs.

## Verify the symlinks

```bash
ls -l ~/.config | grep Arch_Noctalia-dotfiles
```

Each entry should show an arrow pointing into the repo, for example:

```
hypr -> /home/<user>/Arch_Noctalia-dotfiles/hypr
```

## Adding more configs

1. Move the new config folder into the repo, for example `rofi/`
2. Add its name to the `FOLDERS=( ... )` list in `setup.sh`
3. Run `./setup.sh` again

## Restoring your old configs

Your previous configs are in `~/.dotfiles_backup/`. To undo a link:

```bash
rm ~/.config/hypr
mv ~/.dotfiles_backup/<timestamp>/hypr ~/.config/hypr
```

## Updating

```bash
cd ~/Arch_Noctalia-dotfiles
git pull
```

Because everything is symlinked, changes apply immediately. No need to rerun `setup.sh` unless new folders were added.

## Notes

- Don't commit large files (GitHub rejects anything over 100 MB). Keep app data like `discord/` out of the repo, or add it to `.gitignore`.
