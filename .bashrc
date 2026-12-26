# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

# Load tibia server aliases
if [ -f ~/dotfiles/aliases/tibia.sh ]; then
    source ~/dotfiles/aliases/tibia.sh
fi

# Load bash-toolkit aliases
if [ -f ~/dotfiles/aliases/bash-toolkit.sh ]; then
    source ~/dotfiles/aliases/bash-toolkit.sh
fi
export PATH=~/.npm-global/bin:$PATH
export GTK_BACKDROP=1

# Load Rust
if [ -f "$HOME/.cargo/env" ]; then
    source "$HOME/.cargo/env"
fi

# Load Starship prompt
if command -v starship > /dev/null 2>&1; then
    eval "$(starship init bash)"
fi