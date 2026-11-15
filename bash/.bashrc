# Omarchy environment (OMARCHY_PATH + PATH), needed even for non-interactive shells
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# If not running interactively, don't do anything else (leave this above the rc source)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source "$OMARCHY_PATH/default/bash/rc"

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'

export PATH="$HOME/.emacs.d/bin:$PATH"

alias vi=nvim
alias v=nvim
alias lg="lazygit"
alias ld="lazydocker"
alias e="doom emacs -nw"

alias rc="vi ~/.bashrc"
alias sc="source ~/.bashrc"

alias ll="ls -al"
alias weather="curl wttr.in updates"
alias sd="omarchy shutdown"
alias re="reboot"

# TMUX
alias tt="tmux"
alias ta="tmux attach"
alias tls="tmux list-session"

function y() {
    local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
    command yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
    command rm -f -- "$tmp"
}
