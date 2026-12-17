fish_config theme choose default

# Use vim binding. We need to restore Ctl-R for command history
fish_vi_key_bindings

function fish_user_key_bindings
    bind -M insert \cr history-pager
    bind -M default \cr history-pager

    # History search (from previous fix)
    bind -M insert \cp up-or-search
    bind -M insert \cn down-or-search
    bind -M default \cp up-or-search
    bind -M default \cn down-or-search

    # Accept autosuggestion with Ctrl + Space
    bind -M insert ctrl-space accept-autosuggestion
end


# Binding for command bible.
function cbb
    set -l chosen_cmd (~/.config/cbb/cbb)

    # If a command was selected, inject it into the command line buffer
    if test -n "$chosen_cmd"
        commandline -r "$chosen_cmd"
        commandline -f repaint
    end
end


# Set path
set PATH $PATH $HOME/Opt/bin/
set PATH $PATH $HOME/Opt/Discord/
set PATH $PATH $HOME/Opt/cross/bin/
set PATH $PATH $HOME/.local/bin/
set PATH $PATH $HOME/.cargo/bin/
set PATH $PATH $HOME/.cabal/bin/
set PATH $PATH $HOME/.ghcup/bin/
set PATH $PATH $HOME/.config/scripts/
set PATH $PATH $HOME/.config/rofi/scripts/

set -gx FZF_DEFAULT_OPTS "--height 50% --layout=reverse --border"

function nixq
    echo '=== roots'
    nix-store --query --roots $argv[1]
    echo '=== referrers'
    nix-store --query --referrers $argv[1]
end

# alias
alias vim="nvim"
alias g="git"
alias r="ranger"
alias ls="eza --header --git"
# the agent runs as a user service (services.ssh-agent, SSH_AUTH_SOCK is set):
# just add the key. (These used to be "...$(ssh-agent -s)..." in double
# quotes, which fish expands when the alias is defined: two new agents for
# every shell started, never stopped.)
alias ssrsa='ssh-add -k ~/.ssh/id_rsa'
alias ssid25519='ssh-add -k ~/.ssh/id_ed25519'
alias qq="exit"
alias t="tmux"
alias hf="find $HOME | fzf --header='Search from $HOME'"
alias ff="find . | fzf --header='Search from .'"
alias nixpic="nix path-info --recursive --size --all | awk '{ print \$2, \$1 }' | sort -nr | numfmt --field=1 --to=iec | less"

direnv hook fish | source
