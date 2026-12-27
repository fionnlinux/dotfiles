# dotfiles

My config files for a keyboard-first Niri desktop on Fedora, along with
Bash, Vim and Git. The desktop, terminal and editors use the colours from
[fionnlinux.com](https://fionnlinux.com): navy, teal and coral. Kept in Git
so I can track changes and learn as I go. Mirrored on GitHub and Codeberg.

![My Niri desktop: fionnlinux.com on the left and a terminal showing system info beside a pixel crown on the right, both in navy, teal and coral](images/desktop.png)

I wrote about switching to Niri in
[The Desktop That Scrolls Sideways](https://fionnlinux.com/posts/red-ramble-4-the-desktop-that-scrolls-sideways/).

## Contents

### Shell and editors

| File | Description |
|------|-------------|
| `.bashrc` | Bash config, which loads the alias files, Rust and Starship if they're there |
| `.vimrc` | Vim config for editing, indentation, search and appearance |
| `.gitignore` | Keeps secrets, backups and Vim's own files out of the repo |
| `aliases/tibia.sh` | Shortcuts for the family OpenTibia (Canary) server |
| `aliases/bash-toolkit.sh` | Shortcuts for scripts in [bash-toolkit](https://github.com/fionnlinux/bash-toolkit) |
| `starship/` | Prompt: folder, Git branch and status |
| `fastfetch/` | System info with my pixel crown |
| `vim/colors/` | My fionnlinux colour scheme for Vim |
| `vscodium/` | VSCodium settings and colours |

### Desktop

| Folder | Description |
|--------|-------------|
| `niri/` | Niri, the window manager: key bindings, borders and startup programs |
| `waybar/` | Top bar with workspaces, volume, network, battery and clock |
| `alacritty/` | Terminal |
| `fuzzel/` | App launcher |
| `mako/` | Notifications |
| `swaylock/` | Lock screen |
| `kde/` | Colour scheme for Dolphin and other KDE apps |
| `xdg-desktop-portal/` | Makes "Open file" windows work in Niri |
| `wallpapers/` | Pixel crown wallpapers |
| `images/` | The screenshot above |

## Usage

These are the steps I used on my own laptop. I haven't tried them on a
fresh install yet.

Clone the repo:

```bash
git clone https://github.com/fionnlinux/dotfiles.git ~/dotfiles
```

Back up any existing files first, since `ln -s` won't overwrite them
(skip any you don't have):

```bash
mv ~/.bashrc ~/.bashrc.bak
mv ~/.vimrc ~/.vimrc.bak
```

### Shell and Vim

```bash
mkdir -p ~/.config ~/.vim/colors
ln -s ~/dotfiles/.bashrc ~/.bashrc
ln -s ~/dotfiles/.vimrc ~/.vimrc
ln -s ~/dotfiles/vim/colors/fionnlinux.vim ~/.vim/colors/fionnlinux.vim
ln -s ~/dotfiles/starship/starship.toml ~/.config/starship.toml
ln -s ~/dotfiles/fastfetch ~/.config/fastfetch
```

Reload your shell:

```bash
source ~/.bashrc
```

### Desktop

Install the programs (Fedora):

```bash
sudo dnf install niri waybar fuzzel mako swaybg swaylock swayidle alacritty \
    brightnessctl playerctl pavucontrol wl-clipboard NetworkManager-tui \
    xwayland-satellite xdg-desktop-portal-gtk xdg-desktop-portal-gnome \
    fastfetch google-roboto-mono-fonts
```

Starship isn't in Fedora's own repos, so I install it with Cargo:

```bash
cargo install starship --locked
```

The workspace numbers use
[Press Start 2P](https://fonts.google.com/specimen/Press+Start+2P). Put the
font file in `~/.local/share/fonts` and run `fc-cache -f`.

Link the files into place:

```bash
mkdir -p ~/.config/{niri,alacritty,fuzzel,mako,swaylock,xdg-desktop-portal}
mkdir -p ~/.config/VSCodium/User
ln -s ~/dotfiles/niri/config.kdl ~/.config/niri/config.kdl
ln -s ~/dotfiles/alacritty/alacritty.toml ~/.config/alacritty/alacritty.toml
ln -s ~/dotfiles/fuzzel/fuzzel.ini ~/.config/fuzzel/fuzzel.ini
ln -s ~/dotfiles/mako/config ~/.config/mako/config
ln -s ~/dotfiles/swaylock/config ~/.config/swaylock/config
ln -s ~/dotfiles/xdg-desktop-portal/niri-portals.conf ~/.config/xdg-desktop-portal/niri-portals.conf
ln -s ~/dotfiles/vscodium/settings.json ~/.config/VSCodium/User/settings.json
ln -s ~/dotfiles/waybar ~/.config/waybar
```

Check the Niri config, then log out and choose Niri at the login screen:

```bash
niri validate
```

### KDE apps

With KDE Plasma installed, this switches on the colour scheme and an icon
set that shows up on dark backgrounds:

```bash
mkdir -p ~/.local/share/color-schemes
ln -s ~/dotfiles/kde/fionnlinux.colors ~/.local/share/color-schemes/fionnlinux.colors
plasma-apply-colorscheme fionnlinux
gsettings set org.gnome.desktop.interface icon-theme 'breeze-dark'
```

### Firefox

Install [Firefox Color](https://color.firefox.com), then open
[my theme](https://color.firefox.com/?theme=XQAAAAIPAQAAAAAAAABBKYhm849SCia2CaaEGccwS-xMDPr0sKyIMb-4JIMZnD16hs6S0z9xHrMQM8oZ6j6AamiFFjers2gFsuNxPhKPWjjYfGQjRM3yuSVmvHeHnQ4rJpG20YHPTNPUyWdHG7f6RAeJ5Ku66GTKz5JKYRUiW-BT1cKe-J2Y5JxQuxTHYtCcgsFyuvvP-wcpPwOgMAZP_q0vCju98md_k-t7on1LAP-ryDng).

## Colours

| Colour | Hex | Used for |
|--------|-----|----------|
| Navy | `#14222b` | Backgrounds |
| Dark navy | `#0c171e` | Bars and sidebars |
| Teal | `#5ec8d8` | Whatever's active or selected |
| Coral | `#fb923c` | The crown, cursor and warnings |
| Light grey | `#cbd5dc` | Text |

## Environment

- **OS:** Fedora, with KDE Plasma installed alongside
- **Desktop:** Niri
- **Terminal:** Alacritty
- **Shell:** Bash, with Starship
- **Editors:** VSCodium and Vim

## Mirror

This repository is mirrored to [Codeberg](https://codeberg.org/fionnlinux/dotfiles).
