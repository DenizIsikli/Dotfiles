# Setup

## APT

- git
- curl
- wget
- gpg
- zip
- unzip
- htop
- tree
- build-essential
- ripgrep
- fd-find
- tmux
- lazygit
- nodejs
- npm
- python3
- python3-pip
- python3-venv
- wl-clipboard
- fonts-noto-color-emoji
- flatpak
- gnome-software-plugin-flatpak
- gnome-tweaks
- gnome-shell-extensions
- gnome-shell-extension-manager

```bash
sudo apt update && sudo apt install -y git curl wget gpg zip unzip htop tree build-essential ripgrep fd-find tmux lazygit nodejs npm python3 python3-pip python3-venv wl-clipboard fonts-noto-color-emoji flatpak gnome-software-plugin-flatpak gnome-tweaks gnome-shell-extensions gnome-shell-extension-manager
```

## NVIDIA driver

Add `contrib non-free` after `main` on every line in `/etc/apt/sources.list`, then:

```bash
sudo apt update && sudo apt install -y linux-headers-amd64 nvidia-kernel-dkms nvidia-driver firmware-misc-nonfree
sudo systemctl enable nvidia-suspend nvidia-resume nvidia-hibernate
```

Reboot after installing.

## External repos

- WezTerm — apt.fury.io/wez
- Firefox — packages.mozilla.org

## Manual

- Neovim (latest) — github.com/neovim/neovim/releases → `/opt/nvim-linux-x86_64`
- tree-sitter-cli — `sudo npm install -g tree-sitter-cli`
- FiraMono Nerd Font — `~/.local/share/fonts`
- Symbols Nerd Font — `~/.local/share/fonts`
- TPM — `git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm`

## Flatpak

- Flathub — `https://dl.flathub.org/repo/flathub.flatpakrepo`

## GNOME

- Extensions (via Extension Manager) — User Themes, Dash to Dock, Tiling Assistant
- Settings → Appearance → Dark
- Settings → Power → Automatic Suspend off
- Tweaks → Appearance → Shell → Mono

## Symlinks

- `~/.config/nvim` → `~/Code/Dotfiles/nvim`
- `~/.config/wezterm` → `~/Code/Dotfiles/wezterm`
- `~/.tmux.conf` → `~/Code/Dotfiles/tmux/tmux.conf`
- `~/.themes/Mono` → `~/Code/Dotfiles/debian/Mono`
- `~/.config/gtk-4.0/gtk.css` → `~/Code/Dotfiles/debian/Mono/gtk-4.0/gtk.css`

```bash
mkdir -p ~/.config ~/.themes ~/.config/gtk-4.0
ln -s ~/Code/Dotfiles/nvim ~/.config/nvim
ln -s ~/Code/Dotfiles/wezterm ~/.config/wezterm
ln -s ~/Code/Dotfiles/tmux/tmux.conf ~/.tmux.conf
ln -s ~/Code/Dotfiles/debian/Mono ~/.themes/Mono
ln -s ~/Code/Dotfiles/debian/Mono/gtk-4.0/gtk.css ~/.config/gtk-4.0/gtk.css
```

## Post-install

```bash
# Neovim on PATH
echo 'export PATH="$PATH:/opt/nvim-linux-x86_64/bin"' >> ~/.bashrc

# WezTerm (nightly) as default terminal
sudo apt install -y wezterm-nightly
sudo update-alternatives --install /usr/bin/x-terminal-emulator x-terminal-emulator /usr/bin/wezterm 50
sudo update-alternatives --set x-terminal-emulator /usr/bin/wezterm

# Shell theme (gsettings can't find the User Themes schema)
dconf write /org/gnome/shell/extensions/user-theme/name "'Mono'"

# Git
git config --global user.name "Deniz Isikli"
git config --global user.email "denizisikli7@gmail.com"
bash ~/Code/Dotfiles/git/config-manager/deployLinuxGit.sh
```

- Settings → Keyboard → Custom Shortcuts → `wezterm` on Ctrl+Alt+T
- Append the snippet from `bashrc/README.md` to `~/.bashrc`
- Log out and back in after installing GNOME extensions
