# dotfiles

My config files for Bash, Vim and Git on Fedora KDE, kept in Git so I
can track changes and learn as I go. Mirrored on GitHub and Codeberg.

## Contents

| File | Description |
|------|-------------|
| `.bashrc` | Bash config, which loads the alias files below |
| `.vimrc` | Vim config for editing, indentation, search and appearance |
| `.gitignore` | Keeps Vim undo files and other local files out of the repo |
| `aliases/tibia.sh` | Shortcuts for the family OpenTibia (Canary) server |
| `aliases/bash-toolkit.sh` | Shortcuts for scripts in [bash-toolkit](https://github.com/fionnlinux/bash-toolkit) |

## Usage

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

Link the files into place:

```bash
ln -s ~/dotfiles/.bashrc ~/.bashrc
ln -s ~/dotfiles/.vimrc ~/.vimrc
```

Reload your shell:

```bash
source ~/.bashrc
```

## Environment

- **OS:** Fedora KDE
- **Shell:** Bash
- **Editor:** Vim

## Mirror

This repository is mirrored to [Codeberg](https://codeberg.org/fionnlinux/dotfiles).