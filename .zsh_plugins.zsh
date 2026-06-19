fpath+=( "$HOME/.cache/antidote/github.com/mattmc3/ez-compinit" )
source "$HOME/.cache/antidote/github.com/mattmc3/ez-compinit/ez-compinit.plugin.zsh"
fpath+=( "$HOME/.cache/antidote/github.com/zsh-users/zsh-completions/src" )
fpath+=( "$HOME/.cache/antidote/github.com/aloxaf/fzf-tab" )
source "$HOME/.cache/antidote/github.com/aloxaf/fzf-tab/fzf-tab.plugin.zsh"
fpath+=( "$HOME/.cache/antidote/github.com/belak/zsh-utils/completion/functions" )
builtin autoload -Uz $fpath[-1]/*(N.:t)
compstyle_zshzoo_setup
fpath+=( "$HOME/.cache/antidote/github.com/ohmyzsh/ohmyzsh/plugins/vi-mode" )
source "$HOME/.cache/antidote/github.com/ohmyzsh/ohmyzsh/plugins/vi-mode/vi-mode.plugin.zsh"
fpath+=( "$HOME/.cache/antidote/github.com/ohmyzsh/ohmyzsh/plugins/fzf" )
source "$HOME/.cache/antidote/github.com/ohmyzsh/ohmyzsh/plugins/fzf/fzf.plugin.zsh"
fpath+=( "$HOME/.cache/antidote/github.com/belak/zsh-utils/history" )
source "$HOME/.cache/antidote/github.com/belak/zsh-utils/history/history.plugin.zsh"
fpath+=( "$HOME/.cache/antidote/github.com/hlissner/zsh-autopair" )
source "$HOME/.cache/antidote/github.com/hlissner/zsh-autopair/zsh-autopair.plugin.zsh"
fpath+=( "$HOME/.cache/antidote/github.com/zsh-users/zsh-autosuggestions" )
source "$HOME/.cache/antidote/github.com/zsh-users/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"
fpath+=( "$HOME/.cache/antidote/github.com/zsh-users/zsh-syntax-highlighting" )
source "$HOME/.cache/antidote/github.com/zsh-users/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh"
fpath+=( "$HOME/.cache/antidote/github.com/zsh-users/zsh-history-substring-search" )
source "$HOME/.cache/antidote/github.com/zsh-users/zsh-history-substring-search/zsh-history-substring-search.plugin.zsh"
