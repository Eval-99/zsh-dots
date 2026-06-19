# Start Antidote
source $HOME/.config/zsh/.antidote/antidote.zsh
antidote load

# Autosuggest Accept
bindkey '^ ' autosuggest-accept

# History config
HISTFILE="${ZDOTDIR:-$HOME}/.zsh_history"
HISTSIZE=50000
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt sharehistory

# History substring search config
bindkey '^[k' history-substring-search-up
bindkey '^[j' history-substring-search-down
HISTORY_SUBSTRING_SEARCH_ENSURE_UNIQUE=1
export HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND='bg=#fb4934,fg=#1d2122,bold'
export HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_NOT_FOUND='bg=#a89984,fg=#1d2122,bold'

# fzf keybinds config
zstyle ':fzf-tab:*' fzf-bindings 'ctrl-f:toggle,ctrl-space:accept'
export FZF_DEFAULT_OPTS="--bind 'ctrl-space:accept' --no-expect"

# When deleting with <C-w>, delete file names at a time.
WORDCHARS=${WORDCHARS/\/}

# Env Vars
export EDITOR='nvim'
export MANPAGER='nvim +Man!'
export BAT_THEME="gruvbox-dark"
export PATH=$PATH:$HOME/.config/emacs/bin:$HOME/go/bin:$HOME/.turso

# Shortcuts
alias lf="yy"
alias c="clear"
alias cat="bat"
alias :q="exit"
alias vim="nvim"
alias ze="zellij"
alias ls="eza --icons"
alias emacs="emacs -nw"
alias code="cd $HOME/Code"
alias pdf="python $HOME/Code/Projects/pdf2jpg.py"
alias wallclear="$HOME/.config/hypr/scripts/wallclear"
alias send="kdeconnect-cli -n 'Pixel 10 Pro XL' --share"
alias vv='docker run --user=`id -u`:`id -u` -e CL_IMPLEMENTATION=sbcl --net=host --rm -it -v `pwd`:/mnt justin2004/slimv_box'

# Yazi config
function yy() {
        local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
        yazi "$@" --cwd-file="$tmp"
        echo -e -n "\x1b[1 q" # Fix the cursor and change it back to Wezterm blinking block.
        if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
                cd -- "$cwd"
        fi
        rm -f -- "$tmp"
}

# The next line updates PATH for the Google Cloud SDK.
if [ -f '$HOME/Build/google-cloud-sdk/path.zsh.inc' ]; then . '$HOME/Build/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '$HOME/Build/google-cloud-sdk/completion.zsh.inc' ]; then . '$HOME/Build/google-cloud-sdk/completion.zsh.inc'; fi

# Init
eval "$(zoxide init zsh --cmd cd)"
eval "$(starship init zsh)"
# eval "$(oh-my-posh init zsh)"
